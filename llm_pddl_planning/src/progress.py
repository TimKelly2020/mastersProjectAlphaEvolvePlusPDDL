# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

"""Lightweight single-line progress display for experiment runs.

A process-wide singleton tracks where the run is (domain, search procedure,
candidate, turn, phase, best rating, trace suite size) and renders it as one
status line:

- on a TTY the line is re-rendered in place (at most once per second);
- when output is piped (e.g. under reproduce.sh) a plain line is emitted at
  most once every 30 seconds, so logs stay greppable;
- 'quiet' disables rendering.

Meaningful events (turn outcomes, new best scores, run completion) are emitted
as permanent lines via ``event()`` and also written to the run log at INFO.

Rendering is opt-in: nothing is shown until ``configure()`` is called
(main.py does this at run start), so tests and library use stay silent.
"""

import logging
import sys
import threading
import time

_RENDER_INTERVAL_TTY_S = 1.0
_RENDER_INTERVAL_PIPE_S = 30.0


class RunProgress:
    def __init__(self):
        self._lock = threading.Lock()
        self._fields: dict = {}
        self._start = time.time()
        self._mode = None  # None -> disabled until configure() is called
        self._last_render = 0.0
        self._line_len = 0

    def configure(self, mode: str = "auto"):
        """mode: 'auto' (TTY detection), 'line' (force in-place), 'quiet'."""
        with self._lock:
            self._mode = mode
            self._start = time.time()

    def _is_tty(self):
        return self._mode == "line" or (self._mode == "auto" and sys.stderr.isatty())

    def _enabled(self):
        return self._mode is not None and self._mode != "quiet"

    def update(self, **fields):
        """Update status fields; a None value clears the field."""
        if self._mode is None:
            return
        with self._lock:
            for k, v in fields.items():
                if v is None:
                    self._fields.pop(k, None)
                else:
                    self._fields[k] = v
        self._maybe_render()

    def event(self, msg: str):
        """Permanent line for a meaningful event; also goes to the run log."""
        logging.info(msg)
        if not self._enabled():
            return
        with self._lock:
            self._clear_line_locked()
            sys.stderr.write(msg + "\n")
            sys.stderr.flush()
            self._last_render = 0.0
        self._maybe_render(force=True)

    def _format(self):
        f = self._fields
        parts = []
        if f.get("domain"):
            head = f"[{f['domain']}"
            head += f"|{f['proc']}]" if f.get("proc") else "]"
            parts.append(head)
        if f.get("candidate"):
            parts.append(f"cand {f['candidate']}")
        if f.get("turn"):
            parts.append(f"turn {f['turn']}")
        if f.get("phase"):
            parts.append(str(f["phase"]))
        if f.get("best") is not None:
            parts.append(f"best {f['best']}")
        if f.get("traces"):
            parts.append(f"traces {f['traces']}")
        elapsed = time.time() - self._start
        parts.append(f"{int(elapsed // 60):02d}:{int(elapsed % 60):02d}")
        return " · ".join(parts)

    def _clear_line_locked(self):
        if self._line_len:
            sys.stderr.write("\r" + " " * self._line_len + "\r")
            self._line_len = 0

    def _maybe_render(self, force: bool = False):
        if not self._enabled():
            return
        tty = self._is_tty()
        interval = _RENDER_INTERVAL_TTY_S if tty else _RENDER_INTERVAL_PIPE_S
        now = time.time()
        with self._lock:
            if not force and now - self._last_render < interval:
                return
            self._last_render = now
            line = self._format()
            if tty:
                self._clear_line_locked()
                sys.stderr.write(line)
                self._line_len = len(line)
            else:
                sys.stderr.write(line + "\n")
            sys.stderr.flush()


PROGRESS = RunProgress()


def configure(mode: str = "auto"):
    PROGRESS.configure(mode)


def update(**fields):
    PROGRESS.update(**fields)


def event(msg: str):
    PROGRESS.event(msg)
