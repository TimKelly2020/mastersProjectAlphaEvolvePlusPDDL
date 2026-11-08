# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

import os
import json

import httpx
import openai
import openai._constants as openai_constants
import openai._base_client as openai_base_client
from openai import OpenAI
from dataclasses import dataclass
from typing import Optional
import uuid
import logging
from concurrent.futures import ThreadPoolExecutor
from copy import deepcopy
import backoff
import random
import re
import time
import threading
from openevolve.llm.rate_limit import make_http_client


class ProviderQuotaExhausted(RuntimeError):
    """The provider kept returning HTTP 429 after all backoff attempts."""


def _retry_delay_seconds(error: Exception, attempt: int) -> float:
    """Honour Retry-After / Gemini retryDelay; else exponential backoff with jitter."""
    headers = getattr(getattr(error, 'response', None), 'headers', None)
    delay = None
    if headers is not None and headers.get('retry-after'):
        try:
            delay = float(headers.get('retry-after'))
        except ValueError:
            delay = None
    if delay is None:
        match = re.search(r'retry(?:Delay"?:?\s*"?|\s+in\s+)(\d+(?:\.\d+)?)\s*s', str(error), re.I)
        if match:
            delay = float(match.group(1))
    if delay is None:
        delay = min(120.0, 5.0 * (2 ** attempt))
    return delay + random.uniform(0.0, 2.0)


def configure_request_timeout_from_env() -> None:
    """Allow local OpenAI-compatible servers more time before requests time out."""
    timeout_seconds = os.environ.get("OPENAI_TIMEOUT_SECONDS")
    if timeout_seconds is not None:
        try:
            value = float(timeout_seconds)
        except ValueError as exc:
            raise ValueError(f"OPENAI_TIMEOUT_SECONDS must be a float, got {timeout_seconds!r}") from exc

        openai_constants.DEFAULT_TIMEOUT = httpx.Timeout(connect=5.0, read=value, write=value, pool=value)
        openai_base_client.DEFAULT_TIMEOUT = openai_constants.DEFAULT_TIMEOUT  # type: ignore[attr-defined]

    max_retries = os.environ.get("OPENAI_MAX_RETRIES")
    if max_retries is not None:
        try:
            value = int(max_retries)
        except ValueError as exc:
            raise ValueError(f"OPENAI_MAX_RETRIES must be an int, got {max_retries!r}") from exc

        openai_constants.DEFAULT_MAX_RETRIES = value
        openai_base_client.DEFAULT_MAX_RETRIES = value  # type: ignore[attr-defined]


configure_request_timeout_from_env()


@dataclass
class GPTConfig:
    api_key: str
    model_name: str = 'gpt-3.5-turbo-1106'
    max_tokens: int = 10000
    frequency_penalty: float = 0.0
    presence_penalty: float = 0.0
    timeout: int = 180
    base_url: str = ''


class GPTClient:
    OPENAI_MODELS = [
        'gpt-3.5-turbo-1106',
        'gpt-3.5-turbo-0125',
        'gpt-4-1106-preview',
        'gpt-4-0125-preview',
        'gpt-4-turbo-2024-04-09',
        'gpt-4.1-mini-2025-04-14',
        'gpt-5-mini-2025-08-07',
        'gpt-5.4-mini',
    ]

    def _get_effective_base_url(self, config_base_url: Optional[str] = None) -> Optional[str]:
        raw_base_url = (
            config_base_url
            or os.environ.get("OPENAI_BASE_URL")
            or os.environ.get("OPENAI_API_BASE")
        )
        if raw_base_url:
            return raw_base_url.strip() or None
        if self.config.model_name in self.DEEPSEEK_MODELS:
            return "https://api.deepseek.com"
        return None
    GEMINI_MODELS = [
        'gemini-pro',
        'gemini-1.5-pro',
        'gemini-1.5-flash',
        'gemini-2.5-flash-preview-09-2025',
        'gemini-3-flash-preview'
    ]
    DEEPSEEK_MODELS = [
        'deepseek-v4-pro',
    ]
    # Served by local OpenAI-compatible servers (LM Studio); they ignore n>1 and logprobs.
    LOCAL_MODELS = [
        'google/gemma-4-e4b',
        'gemma-4-12b-qat',
        'gemma-4-26b-a4b-qat',
    ]
    OPENAI_COMPATIBLE_MODELS = OPENAI_MODELS + DEEPSEEK_MODELS + LOCAL_MODELS
    PRICE_PER_M = {
        'gpt-3.5-turbo-1106': 1.0,
        'gpt-3.5-turbo-0125': 0.5,
        'gpt-4-1106-preview': 10,
        'gpt-4-0125-preview': 10,
        'gpt-4-turbo-2024-04-09': 10,
        'gemini-pro': 0,
        'gemini-1.5-pro': 0,
        'gemini-1.5-flash': 0,
        'gemini-2.5-flash-preview-09-2025': 0,
        'gemini-3-flash-preview': 0,
        'gpt-5-mini-2025-08-07': 2,
        'gpt-4.1-mini-2025-04-14': 1.6,
        'google/gemma-4-e4b': 0,
        'gemma-4-12b-qat': 0,
        'gemma-4-26b-a4b-qat': 0,
        'deepseek-v4-pro': 2.27,
    }
    MAX_CALLS = 400
    LOGPROBS_UNSUPPORTED_MODELS = {
        'gpt-5-mini-2025-08-07',
    }
    TEMPERATURE_ONE_ONLY_MODELS = {
        'gpt-5-mini-2025-08-07',
    }

    def __init__(self, config: GPTConfig) -> None:
        self.config = config
        base_url = self._get_effective_base_url(config.base_url)
        api_key = config.api_key or os.environ.get("OPENAI_API_KEY")
        if config.model_name in self.OPENAI_COMPATIBLE_MODELS or base_url:
            timeout_value = float(os.environ.get("OPENAI_TIMEOUT_SECONDS", str(config.timeout)))
            max_retries = int(os.environ.get("OPENAI_MAX_RETRIES", "0" if base_url else str(openai_constants.DEFAULT_MAX_RETRIES)))
            self.client = OpenAI(
                api_key=api_key,
                base_url=base_url or None,
                timeout=timeout_value,
                max_retries=max_retries,
                http_client=make_http_client(timeout_value),
            )
        else:
            raise ValueError(f"Unsupported model name: {config.model_name}")
        self.used_prompt_tokens = 0
        self.used_completion_tokens = 0
        self.gpt_calls = 0
        self.conv_cache = {}
        self.api_request_count = 0
        self.api_request_wall_seconds = 0.0
        self.api_retry_sleep_seconds = 0.0
        self._timing_lock = threading.Lock()

    def complete_one_chat(self, conv_id, user_input, temp=0.0):
        conv_ids, gpt_outputs, aux = self.complete_n_chats(conv_id, user_input, n_completions=1, temp=temp)
        return conv_ids[0], gpt_outputs[0], aux

    def complete_n_chats(self, conv_id, user_input, n_completions: int, temp: float):
        if self.gpt_calls >= self.MAX_CALLS:
            raise ValueError(f"Exceeded the maximum number of GPT calls: {self.MAX_CALLS}")
        self.add_chat_messages(conv_id, [{'role': 'user', 'content': user_input}])
        cur_chat = self.conv_cache[conv_id]
        conv_ids, chats = self._copy_chat(conv_id, n_completions)
        response_messages, (used_input_tokens, used_output_tokens), aux = self._complete_client_chat(
            messages=cur_chat, temperature=temp, n=n_completions, max_tokens=self.config.max_tokens
        )
        self.used_prompt_tokens += used_input_tokens
        self.used_completion_tokens += used_output_tokens
        self.gpt_calls += 1
        gpt_outputs = []
        for i in range(n_completions):
            msg_content = response_messages[i]
            gpt_outputs.append(msg_content)
            self.add_chat_messages(
                conv_ids[i], [{'role': 'assistant', 'content': msg_content}]
            )
        return conv_ids, gpt_outputs, aux

    def _complete_client_chat(self, messages, temperature, n, max_tokens):
        aux = {}
        base_url = self._get_effective_base_url(self.config.base_url)
        is_openai_compatible = self.config.model_name in self.OPENAI_COMPATIBLE_MODELS or bool(base_url)
        if is_openai_compatible:
            supports_logprobs = self.config.model_name in self.OPENAI_COMPATIBLE_MODELS and self._supports_logprobs(self.config.model_name)
            request_temperature = self._normalize_temperature(self.config.model_name, temperature)
            # Custom endpoints (e.g. LM Studio, Ollama) typically ignore n>1 and return one choice.
            if n != 1 and (
                self.config.model_name in self.DEEPSEEK_MODELS
                or self.config.model_name in self.LOCAL_MODELS
                or self.config.model_name not in self.OPENAI_COMPATIBLE_MODELS
            ):
                logging.warning(
                    "Model %s only supports n=1; issuing %s concurrent single-completion requests.",
                    self.config.model_name,
                    n,
                )
                single_kwargs = {
                    'model': self.config.model_name,
                    'messages': messages,
                    'temperature': request_temperature,
                    'n': 1,
                }
                if self.config.model_name not in self.DEEPSEEK_MODELS:
                    single_kwargs['max_tokens'] = max_tokens

                # The requests are independent; servers that batch concurrent
                # requests (LM Studio, hosted APIs) serve them in roughly the
                # wall time of one.
                # LLM_MAX_PARALLEL=1 serialises them for quota-limited providers.
                with ThreadPoolExecutor(max_workers=max(1, min(n, int(os.environ.get('LLM_MAX_PARALLEL', n))))) as pool:
                    completion_results = list(pool.map(
                        lambda _: self.openai_completion_with_backoff(**single_kwargs), range(n)
                    ))

                logprob_means: list[Optional[float]] = [None] * n
                response_messages = []
                used_input_tokens = 0
                used_output_tokens = 0
                for i, completion in enumerate(completion_results):
                    logprob_obj = completion.choices[0].logprobs if supports_logprobs else None
                    logprob_list = logprob_obj.content if logprob_obj is not None else None
                    if logprob_list:
                        logprob_vals = [lp.logprob for lp in logprob_list]
                        logprob_means[i] = sum(logprob_vals) / len(logprob_vals)
                    response_messages.append(completion.choices[0].message.content)
                    used_input_tokens += completion.usage.prompt_tokens
                    used_output_tokens += completion.usage.completion_tokens
                aux['logprob_means'] = logprob_means
                return response_messages, (used_input_tokens, used_output_tokens), aux

            completion_kwargs = {
                'model': self.config.model_name,
                'messages': messages,
                'temperature': request_temperature,
                'n': n,
            }
            if self.config.model_name in self.OPENAI_MODELS:
                completion_kwargs['max_completion_tokens'] = max_tokens
            else:
                completion_kwargs['max_tokens'] = max_tokens
            if supports_logprobs:
                completion_kwargs['logprobs'] = True

            try:
                completions = self.openai_completion_with_backoff(**completion_kwargs)
            except openai.BadRequestError as e:
                error_text = str(e).lower()
                if supports_logprobs and 'logprobs' in error_text:
                    logging.warning(
                        "Model %s does not support logprobs; retrying without logprobs.",
                        self.config.model_name,
                    )
                    supports_logprobs = False
                    completion_kwargs.pop('logprobs', None)
                    completions = self.openai_completion_with_backoff(**completion_kwargs)
                elif self._is_temperature_constraint_error(e) and completion_kwargs.get('temperature') != 1:
                    logging.warning(
                        "Model %s only supports temperature=1; retrying with temperature=1.",
                        self.config.model_name,
                    )
                    completion_kwargs['temperature'] = 1
                    completions = self.openai_completion_with_backoff(**completion_kwargs)
                elif 'max_completion_tokens' in completion_kwargs and 'max_completion_tokens' in error_text:
                    logging.warning(
                        "Model %s does not support max_completion_tokens; retrying with max_tokens.",
                        self.config.model_name,
                    )
                    completion_kwargs.pop('max_completion_tokens', None)
                    completion_kwargs['max_tokens'] = max_tokens
                    completions = self.openai_completion_with_backoff(**completion_kwargs)
                else:
                    raise

            logprob_means: list[Optional[float]] = [None] * n
            if supports_logprobs:
                for i in range(n):
                    logprob_obj = completions.choices[i].logprobs
                    logprob_list = logprob_obj.content if logprob_obj is not None else None
                    if logprob_list:
                        logprob_vals = [lp.logprob for lp in logprob_list]
                        logprob_means[i] = sum(logprob_vals) / len(logprob_vals)
            aux['logprob_means'] = logprob_means
            response_messages = [completions.choices[i].message.content for i in range(n)]
            used_input_tokens = completions.usage.prompt_tokens
            used_output_tokens = completions.usage.completion_tokens
        else:
            raise ValueError(f"Unsupported model name: {self.config.model_name}")
        return response_messages, (used_input_tokens, used_output_tokens), aux

    def _supports_logprobs(self, model_name: str) -> bool:
        return model_name not in self.LOGPROBS_UNSUPPORTED_MODELS

    def _normalize_temperature(self, model_name: str, temperature: float) -> float:
        if model_name in self.TEMPERATURE_ONE_ONLY_MODELS:
            if temperature != 1:
                logging.warning(
                    "Model %s only supports temperature=1; overriding requested temperature=%s.",
                    model_name,
                    temperature,
                )
            return 1
        return temperature

    @staticmethod
    def _is_temperature_constraint_error(error: Exception) -> bool:
        error_text = str(error).lower()
        return 'temperature' in error_text and ('only supports' in error_text or 'must be 1' in error_text)

    def make_new_chat(self, system_message):
        conv_id = str(uuid.uuid4())
        chat = [
            {'role': 'system', 'content': system_message},
        ]
        self.conv_cache[conv_id] = chat
        return conv_id, chat

    def add_chat_messages(self, conv_id, messages):
        self.conv_cache[conv_id].extend(messages)

    def get_chat_messages(self, conv_id):
        return self.conv_cache[conv_id]

    def _copy_chat(self, conv_id, n_times):
        conv_ids = [str(uuid.uuid4()) for _ in range(n_times)]
        chats = []
        for new_conv_id in conv_ids:
            self.conv_cache[new_conv_id] = deepcopy(self.conv_cache[conv_id])
            chats.append(self.conv_cache[new_conv_id])
        return conv_ids, chats

    def save_chats(self, save_dir):
        os.makedirs(save_dir, exist_ok=True)
        for conv_id, chat in self.conv_cache.items():
            f_name = os.path.join(save_dir, f"chat_{conv_id}.json")
            logging.info(f"Saving the chat history with GPT model to {f_name}")
            with open(f_name, 'w') as f:
                json.dump(chat, f)

    def is_openai_model(self):
        base_url = self._get_effective_base_url(self.config.base_url)
        return self.config.model_name in self.OPENAI_COMPATIBLE_MODELS or bool(base_url)

    @property
    def used_tokens(self):
        cost = self.get_cost()
        cost_str = f"${cost:.3f}" if cost is not None else "unavailable"
        return f"{self.used_prompt_tokens} prompt tokens, {self.used_completion_tokens} completion tokens, " \
               f"costing {cost_str}"

    def get_cost(self):
        """Estimated dollar cost, or None when the model has no pricing entry."""
        base_price = self.PRICE_PER_M.get(self.config.model_name)
        if base_price is None:
            if not getattr(self, '_cost_warned', False):
                logging.warning("No pricing entry for model %s; cost is unavailable.", self.config.model_name)
                self._cost_warned = True
            return None
        output_factor = 3 if self.config.model_name in self.OPENAI_MODELS else 5
        return base_price * (self.used_prompt_tokens + output_factor * self.used_completion_tokens) / 1e6


    def openai_completion_with_backoff(self, **kwargs):
        """Retry HTTP 429s with Retry-After-aware backoff, then give up explicitly."""
        max_attempts = int(os.environ.get("LLM_MAX_429_RETRIES", "6"))
        started = time.perf_counter()
        retry_sleep = 0.0
        outcome = "success"
        try:
            for attempt in range(max_attempts + 1):
                try:
                    return self._completion_once(**kwargs)
                except openai.RateLimitError as e:
                    if attempt >= max_attempts:
                        raise ProviderQuotaExhausted(
                            f"Provider returned HTTP 429 on {max_attempts + 1} consecutive attempts: {e}"
                        ) from e
                    delay = _retry_delay_seconds(e, attempt)
                    retry_sleep += delay
                    logging.warning("HTTP 429 from provider; retry %s/%s in %.0fs", attempt + 1, max_attempts, delay)
                    time.sleep(delay)
        except Exception:
            outcome = "failed"
            raise
        finally:
            elapsed = time.perf_counter() - started
            with self._timing_lock:
                self.api_request_count += 1
                self.api_request_wall_seconds += elapsed
                self.api_retry_sleep_seconds += retry_sleep
            logging.info(
                "[timing] llm_request model=%s seconds=%.3f retry_sleep_seconds=%.3f outcome=%s",
                self.config.model_name, elapsed, retry_sleep, outcome,
            )

    def timing_summary(self):
        with self._timing_lock:
            return {
                'request_count': self.api_request_count,
                'request_wall_seconds': self.api_request_wall_seconds,
                'retry_sleep_seconds': self.api_retry_sleep_seconds,
            }

    def _completion_once(self, **kwargs):
        # Google closes idle non-streaming connections after ~3 minutes, which
        # kills long generations; a streamed response stays open.
        if 'generativelanguage.googleapis.com' in str(self.client.base_url) and kwargs.get('n', 1) == 1:
            return self._streamed_completion(**kwargs)
        return self.client.chat.completions.create(**kwargs)

    def _streamed_completion(self, **kwargs):
        """Stream one completion and rebuild the fields the callers read."""
        from types import SimpleNamespace
        parts = []
        usage = None
        stream = self.client.chat.completions.create(
            **kwargs, stream=True, stream_options={'include_usage': True}
        )
        for chunk in stream:
            if getattr(chunk, 'usage', None):
                usage = chunk.usage
            if chunk.choices and chunk.choices[0].delta and chunk.choices[0].delta.content:
                parts.append(chunk.choices[0].delta.content)
        content = ''.join(parts)
        if usage is None:
            # Fall back to a rough estimate if the server omits usage on streams.
            prompt_chars = sum(len(str(m.get('content', ''))) for m in kwargs['messages'])
            usage = SimpleNamespace(prompt_tokens=prompt_chars // 3, completion_tokens=len(content) // 3)
        choice = SimpleNamespace(message=SimpleNamespace(content=content), logprobs=None)
        return SimpleNamespace(choices=[choice], usage=usage)
