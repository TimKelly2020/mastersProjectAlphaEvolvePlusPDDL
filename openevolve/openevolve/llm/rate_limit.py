"""Process-wide input-token-per-minute throttle for OpenAI-compatible clients.

Enabled by setting LLM_INPUT_TPM (e.g. 14000 for a 16000 tokens/minute quota).
The budget is shared by every client in the process (the planning loop and
OpenEvolve), and it is charged on every HTTP attempt, including SDK retries.
"""

import logging
import os
import threading
import time
from collections import deque
from typing import Optional

import httpx

logger = logging.getLogger(__name__)

WINDOW_SECONDS = 60.0
# Prompts are mostly code and PDDL, which tokenise at roughly 3 characters/token.
CHARS_PER_TOKEN = 3.0


class TokenRateLimiter:
    def __init__(self, tokens_per_minute: int) -> None:
        self.budget = tokens_per_minute
        self._events = deque()  # (monotonic timestamp, tokens)
        self._lock = threading.Lock()

    def _used(self, now: float) -> int:
        while self._events and now - self._events[0][0] >= WINDOW_SECONDS:
            self._events.popleft()
        return sum(tokens for _, tokens in self._events)

    def acquire(self, tokens: int) -> None:
        """Block until `tokens` fit in the sliding window, then reserve them."""
        # A single oversized request can never fit; let it through on an empty window.
        tokens = min(tokens, self.budget)
        while True:
            with self._lock:
                now = time.monotonic()
                if self._used(now) + tokens <= self.budget:
                    self._events.append((now, tokens))
                    return
                # Wait until enough of the oldest reservations expire.
                freed, wait = self._used(now), WINDOW_SECONDS
                for ts, used in self._events:
                    freed -= used
                    if freed + tokens <= self.budget:
                        wait = ts + WINDOW_SECONDS - now
                        break
            time.sleep(max(wait, 0.5) + 0.25)


_limiter: Optional[TokenRateLimiter] = None
_limiter_lock = threading.Lock()


def get_limiter() -> Optional[TokenRateLimiter]:
    global _limiter
    value = os.environ.get("LLM_INPUT_TPM")
    if not value or int(value) <= 0:
        return None
    with _limiter_lock:
        if _limiter is None:
            _limiter = TokenRateLimiter(int(value))
        return _limiter


def _throttle_hook(request: httpx.Request) -> None:
    limiter = get_limiter()
    if limiter is not None:
        tokens = int(len(request.content) / CHARS_PER_TOKEN) + 1
        start = time.monotonic()
        limiter.acquire(tokens)
        request.extensions["rate_limit_sent_at"] = time.monotonic()
        logger.warning(
            "LLM request ~%d input tokens sent after %.0fs in the rate limiter",
            tokens, time.monotonic() - start,
        )


def _response_hook(response: httpx.Response) -> None:
    sent = response.request.extensions.get("rate_limit_sent_at")
    if sent is not None:
        logger.warning("LLM response HTTP %d after %.0fs", response.status_code, time.monotonic() - sent)


def make_http_client(timeout) -> Optional[httpx.Client]:
    """Return an httpx client that enforces LLM_INPUT_TPM, or None when disabled."""
    if get_limiter() is None:
        return None
    return httpx.Client(timeout=timeout, event_hooks={"request": [_throttle_hook], "response": [_response_hook]})
