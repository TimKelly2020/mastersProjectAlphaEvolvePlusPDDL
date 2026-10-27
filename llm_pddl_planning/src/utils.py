# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

import logging
import os
import uuid
import multiprocessing


def postprocess(x):
    return x.strip()


def get_random_temp_file_name(suffix='txt'):
    return os.path.join('/tmp', f"{str(uuid.uuid4())[:8]}.{suffix}")


def read_and_remove_file(f_name):
    with open(f_name, 'r') as f:
        x = f.read()
    os.remove(f_name)
    return x


def as_file(x, suffix='txt'):
    f_name = get_random_temp_file_name(suffix=suffix)
    with open(f_name, 'w') as f:
        f.write(x)
    return f_name

import re


def careful_extract(output: str, lang='pddl') -> str:
    try:
        return extract_code(output, lang=lang)
    except Exception:
        try:
            return extract_code(wrap_code(output, lang=lang), lang=lang)
        except Exception:
            return extract_raw_code(output, lang=lang)


def wrap_code(code, lang):
    return f"```{lang}\n" + code + "\n```"


def extract_raw_code(text, lang):
    match = re.search(r"\(define", text, re.IGNORECASE)
    if match:
        return text[match.start():].strip()
    match = re.search(r"define", text, re.IGNORECASE)
    if match:
        return text[match.start():].strip()
    raise ValueError(f"Could not extract raw {lang} code from text:\n{text}")


def extract_code(text, lang):
    """
    Extract code from a text that is wrapped in a code block. All code blocks are extracted and concatenated.
    """
    code_start = f"```{lang}"
    code_end = "```"
    if code_start in text:
        code_blocks = []
        for code_block in text.split(code_start)[1:]:
            code_blocks.append(code_block.split(code_end)[0].strip())
        return "\n".join(code_blocks)
    if "```" in text:
        code_blocks = []
        for code_block in text.split("```")[1:]:
            code_content = code_block.split(code_end)[0].strip()
            if code_content:
                code_blocks.append(code_content)
        if code_blocks:
            return "\n".join(code_blocks)
    return extract_raw_code(text, lang=lang)


class _WorkerError:
    def __init__(self, tb: str):
        self.tb = tb


def _exec_func(q, f, mem_limit_bytes, *ar):
    """Module-level worker entry point (must be importable for 'spawn'/'forkserver')."""
    if mem_limit_bytes is not None:
        # Cap the worker's address space so a pathological translation (e.g. an
        # LLM-generated domain whose grounding explodes) raises MemoryError
        # instead of consuming all RAM and taking down the whole VM.
        import resource
        resource.setrlimit(resource.RLIMIT_AS, (mem_limit_bytes, mem_limit_bytes))
    try:
        res = f(*ar)
    except BaseException:
        # Report failure immediately instead of crashing the worker: an
        # uncaught exception prints a raw traceback to the terminal and leaves
        # the parent waiting for the full timeout. The traceback is sent to the
        # parent, which logs it to run.log.
        import traceback
        res = _WorkerError(traceback.format_exc())
    q.put(res)


def safe_function_execute(func, *args, timeout=270, mem_limit_gb=2):
    # Use "forkserver": this process is multi-threaded (asyncio event loop +
    # worker threads), and fork() copies only the calling thread, so a forked
    # child can deadlock on locks inherited from other threads (glibc malloc
    # arena, import lock, logging). "spawn" is safe but pays full interpreter
    # startup (~3-10s) per call, which made the 100-walk evaluation exceed its
    # time budget. The fork server is started once as a clean single-threaded
    # process, and each worker is forked from it: no inherited locks, near-fork
    # speed. Note: forkserver requires func and args to be picklable.
    ctx = multiprocessing.get_context("forkserver")
    queue = ctx.Queue()
    mem_limit_bytes = int(mem_limit_gb * (1024 ** 3)) if mem_limit_gb is not None else None
    process = ctx.Process(target=_exec_func, args=(queue, func, mem_limit_bytes, *args))
    process.start()

    # Read from the queue BEFORE joining. If the child's result is larger than
    # the OS pipe buffer, the child cannot exit until the parent reads, so a
    # join()-first pattern can deadlock. The timeout also guarantees we never
    # wait forever for a hung child.
    try:
        result = queue.get(timeout=timeout)
    except Exception:
        logging.warning(
            f"Function {getattr(func, '__name__', func)} did not return within {timeout}s; killing worker process."
        )
        result = None
        if process.is_alive():
            process.kill()
    if isinstance(result, _WorkerError):
        logging.warning(
            "Worker for %s raised an exception:\n%s", getattr(func, '__name__', func), result.tb
        )
        result = None
    # Reap the child; kill if it somehow survived.
    process.join(timeout=5)
    if process.is_alive():
        process.kill()
        process.join()
    return result


def cached_func(func, cache):
    def _cached_func(*args):
        if args not in cache:
            cache[args] = func(*args)
        return cache[args]

    return _cached_func


def get_function_from_code(fn_code, fn_name):
    exec(fn_code)
    return locals()[fn_name]


def mean(x):
    return sum(x) / len(x)


def harmonic_mean(a, b):
    try:
        return 2 * a * b / (a + b)
    except ZeroDivisionError:
        return 0.0
