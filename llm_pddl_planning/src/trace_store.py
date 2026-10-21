# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

"""Persistent store of ground-truth environment interaction traces.

A *trace* is the record of one action sequence executed in the ground-truth
(target) environment: the initial state, the ordered list of ground action
names, and the resulting state after every action. Traces are generated once
per (target domain, target problem) and reused as a regression suite:
candidate generated domains are *replayed* against them instead of probing
the environment with fresh random walks on every evaluation.

States are stored as lists of ground atoms in PDDL syntax, e.g.
"(at ball1 room1)". All atoms are positive (closed world); the Fast Downward
state dump may contain internal derived atoms ("new-axiom@N") which are
filtered out at record time.
"""

import hashlib
import json
import logging
import os
import threading
from dataclasses import dataclass, field
from typing import Dict, List, Optional, Sequence, Set, Tuple

TRACE_FORMAT_VERSION = 1

# Default file name (inside the experiment folder) for the trace store.
DEFAULT_STORE_FILENAME = "trace_store.json"


@dataclass
class Trace:
    """One recorded interaction with the ground-truth environment."""

    trace_id: str
    seed: int
    init_state: List[str]
    actions: List[str]
    # states[i] is the state BEFORE actions[i]; states[len(actions)] is the
    # final state. states[0] == init_state.
    states: List[List[str]] = field(default_factory=list)

    def __post_init__(self):
        if not self.states:
            self.states = [list(self.init_state)]
        if len(self.states) != len(self.actions) + 1:
            raise ValueError(
                f"Trace {self.trace_id}: expected {len(self.actions) + 1} states "
                f"for {len(self.actions)} actions, got {len(self.states)}"
            )

    @property
    def final_state(self) -> List[str]:
        return self.states[-1]

    @property
    def length(self) -> int:
        return len(self.actions)

    def to_dict(self) -> dict:
        return {
            "trace_id": self.trace_id,
            "seed": self.seed,
            "init_state": self.init_state,
            "actions": self.actions,
            "states": self.states,
        }

    @staticmethod
    def from_dict(d: dict) -> "Trace":
        return Trace(
            trace_id=d["trace_id"],
            seed=int(d["seed"]),
            init_state=list(d["init_state"]),
            actions=list(d["actions"]),
            states=[list(s) for s in d["states"]],
        )


class TraceStore:
    """Append-only store of traces keyed by (domain_name, task_index).

    Traces are kept in memory and persisted to a single JSON file so they can
    accumulate across turns and runs. All mutation methods are thread-safe.
    """

    def __init__(self, path: Optional[str] = None):
        self.path = path
        # key -> list[Trace]
        self._traces: Dict[str, List[Trace]] = {}
        self._lock = threading.Lock()
        if path is not None and os.path.exists(path):
            self._load()

    @staticmethod
    def make_key(domain_name: str, task_id) -> str:
        return f"{domain_name}::{task_id}"

    @staticmethod
    def trace_id_for(key: str, seed: int) -> str:
        digest = hashlib.md5(f"{key}::{seed}".encode("utf-8")).hexdigest()[:12]
        return f"{key}::{digest}"

    def _load(self):
        with open(self.path, "r") as f:
            payload = json.load(f)
        if payload.get("version") != TRACE_FORMAT_VERSION:
            logging.warning(
                "Trace store %s has version %s (expected %s); ignoring its contents.",
                self.path, payload.get("version"), TRACE_FORMAT_VERSION,
            )
            return
        for key, trace_dicts in payload.get("traces", {}).items():
            self._traces[key] = [Trace.from_dict(td) for td in trace_dicts]
        total = sum(len(v) for v in self._traces.values())
        logging.info("Loaded %s trace(s) for %s task(s) from %s", total, len(self._traces), self.path)

    def save(self):
        if self.path is None:
            return
        # Hold the lock through the write+rename: parallel evolve evaluations
        # share one store and would otherwise race on the temp file.
        with self._lock:
            payload = {
                "version": TRACE_FORMAT_VERSION,
                "traces": {k: [t.to_dict() for t in v] for k, v in self._traces.items()},
            }
            tmp_path = self.path + ".tmp"
            with open(tmp_path, "w") as f:
                json.dump(payload, f)
            os.replace(tmp_path, self.path)

    def add_trace(self, key: str, trace: Trace):
        with self._lock:
            traces = self._traces.setdefault(key, [])
            if any(t.trace_id == trace.trace_id for t in traces):
                return
            traces.append(trace)

    def get_traces(self, key: str) -> List[Trace]:
        with self._lock:
            return list(self._traces.get(key, []))

    def count(self, key: str) -> int:
        with self._lock:
            return len(self._traces.get(key, []))

    def used_seeds(self, key: str) -> Set[int]:
        with self._lock:
            return {t.seed for t in self._traces.get(key, [])}

    def next_seed(self, key: str, base_seed: int) -> int:
        """Deterministic seed for the next walk: base_seed + current count.

        Walks are reproducible: seed S always generates the same trace, and
        the seed sequence per task is base_seed, base_seed+1, ...
        """
        return base_seed + self.count(key)

    def covered_action_schemas(self, key: str) -> Set[str]:
        """Names of action schemas that appear in at least one stored trace."""
        covered: Set[str] = set()
        with self._lock:
            for t in self._traces.get(key, []):
                for action in t.actions:
                    covered.add(action.split()[0].strip("()"))
        return covered
