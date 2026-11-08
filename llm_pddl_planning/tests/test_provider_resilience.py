import logging
import os
import sys
import unittest
from unittest import mock

import httpx
import openai

sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'src'))
import gpt_client as gc  # noqa: E402


def _rate_limit_error(message="quota", headers=None):
    request = httpx.Request("POST", "https://example.test/v1/chat/completions")
    response = httpx.Response(429, request=request, headers=headers or {})
    return openai.RateLimitError(message, response=response, body=None)


def _client(model="unpriced-model"):
    return gc.GPTClient(gc.GPTConfig(model_name=model, api_key="k", base_url="https://example.test/v1"))


class ProviderResilienceTest(unittest.TestCase):
    def test_retry_after_header_is_honoured(self):
        delay = gc._retry_delay_seconds(_rate_limit_error(headers={"retry-after": "7"}), attempt=0)
        self.assertTrue(7 <= delay <= 9.1)

    def test_gemini_retry_delay_in_body_is_honoured(self):
        err = _rate_limit_error('Please retry in 23.5s. "retryDelay": "23s"')
        self.assertTrue(23 <= gc._retry_delay_seconds(err, attempt=0) <= 26)

    def test_recovers_after_transient_429(self):
        client = _client()
        calls = [_rate_limit_error(headers={"retry-after": "0"}), "ok"]

        def fake(**_):
            result = calls.pop(0)
            if isinstance(result, Exception):
                raise result
            return result

        with mock.patch.object(client, "_completion_once", side_effect=fake), mock.patch.object(gc.time, "sleep"):
            self.assertEqual(client.openai_completion_with_backoff(model="m"), "ok")

    def test_persistent_429_raises_quota_exhausted(self):
        client = _client()
        with mock.patch.dict(os.environ, {"LLM_MAX_429_RETRIES": "2"}), \
                mock.patch.object(client, "_completion_once", side_effect=_rate_limit_error()) as once, \
                mock.patch.object(gc.time, "sleep"):
            with self.assertRaises(gc.ProviderQuotaExhausted):
                client.openai_completion_with_backoff(model="m")
        self.assertEqual(once.call_count, 3)

    def test_unpriced_model_cost_is_none_and_warns_once(self):
        client = _client()
        with self.assertLogs(level=logging.WARNING) as logs:
            self.assertIsNone(client.get_cost())
            self.assertIsNone(client.get_cost())
        self.assertEqual(len(logs.records), 1)
        self.assertIn("unavailable", client.used_tokens)


if __name__ == "__main__":
    unittest.main()
