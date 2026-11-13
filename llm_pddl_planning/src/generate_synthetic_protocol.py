"""Generate a small, reversible propositional transition system as PDDL."""

import argparse
from collections import deque
import hashlib
import json
import random
from pathlib import Path


TOPOLOGIES = ("local", "modular", "hub", "distributed")
BITS = 12
PAIRS = 32


def _network(rng, topology):
    rules = {(1, 0, 1)}
    for bit in range(1, BITS):
        if topology == "local":
            parent = bit - 1
        elif topology == "modular":
            parent = bit - 1 if bit % 4 else 0
        elif topology == "hub":
            parent = 0
        else:
            parent = rng.randrange(bit)
        flip_mask = 1 << bit
        mask = flip_mask | (1 << parent)
        value = rng.choice((0, 1 << parent))
        rules.add((mask, value, flip_mask))
    while len(rules) < PAIRS:
        anchor = rng.randrange(BITS)
        if topology == "local":
            pool = [(anchor + offset) % BITS for offset in range(1, 7)]
        elif topology == "modular":
            group = anchor // 4
            pool = [i for i in range(BITS) if i // 4 == group and i != anchor]
            pool += rng.sample([i for i in range(BITS) if i // 4 != group], 3)
        elif topology == "hub":
            pool = [i for i in range(BITS) if i != anchor]
            rng.shuffle(pool)
            pool = [0] + [i for i in pool if i != 0] if anchor != 0 else pool
        else:
            pool = [i for i in range(BITS) if i != anchor]
            rng.shuffle(pool)
        flips = [anchor]
        if topology in ("distributed", "modular") and rng.random() < 0.6:
            flips.append(pool.pop(0))
        elif topology == "local" and rng.random() < 0.3:
            flips.append(pool.pop(0))
        guards = pool[:rng.choice((2, 3))]
        flip_mask = sum(1 << i for i in flips)
        guard_mask = sum(1 << i for i in guards)
        pre_mask = flip_mask | guard_mask
        pre_value = rng.getrandbits(BITS) & pre_mask
        reverse_value = pre_value ^ flip_mask
        rules.add((pre_mask, min(pre_value, reverse_value), flip_mask))
    return sorted(rules)


def _reachable(start, rules):
    distance = {start: 0}
    queue = deque([start])
    while queue:
        state = queue.popleft()
        for mask, value, flips in rules:
            observed = state & mask
            if observed != value and observed != (value ^ flips):
                continue
            successor = state ^ flips
            if successor not in distance:
                distance[successor] = distance[state] + 1
                queue.append(successor)
    return distance


def _goals(start, rules, rng):
    current = start
    fixed_mask = fixed_value = 0
    goals, distances = [], []
    for extra, minimum in ((5, 4), (3, 3), (3, 3)):
        reachable = _reachable(current, rules)
        ordered = sorted(reachable, key=lambda state: (reachable[state], state))
        candidates = [state for state in ordered if reachable[state] >= minimum
                      and state & fixed_mask == fixed_value]
        remaining = [i for i in range(BITS) if not fixed_mask & (1 << i)]
        rng.shuffle(candidates)
        for target in candidates[:500]:
            differing = [i for i in remaining if (target ^ current) & (1 << i)]
            if len(differing) < min(2, extra):
                continue
            other = [i for i in remaining if i not in differing]
            rng.shuffle(differing)
            rng.shuffle(other)
            chosen = (differing + other)[:extra]
            mask = fixed_mask | sum(1 << i for i in chosen)
            value = target & mask
            first = next(state for state in ordered if state & mask == value)
            if reachable[first] >= minimum:
                fixed_mask, fixed_value, current = mask, value, first
                goals.append((mask, value))
                distances.append(reachable[first])
                break
        else:
            return None
    return goals, distances


def build(seed, topology):
    if topology not in TOPOLOGIES:
        raise ValueError(f"Unknown topology: {topology}")
    rng = random.Random(seed)
    for attempt in range(1, 101):
        rules = _network(rng, topology)
        initial = rng.getrandbits(BITS)
        reachable = _reachable(initial, rules)
        if len(reachable) < 256:
            continue
        if any(not any(state & mask == value for state in reachable)
               for mask, value, _ in rules):
            continue
        selected = _goals(initial, rules, rng)
        if selected:
            break
    else:
        raise ValueError("Could not synthesize a sufficiently connected system")
    goals, distances = selected
    heldout_candidates = [state for state, distance in sorted(reachable.items())
                          if 3 <= distance <= 8]
    if len(heldout_candidates) < 2:
        raise ValueError("Not enough distinct held-out states")
    heldouts = rng.sample(heldout_candidates, 2)

    labels = [f"z{rng.getrandbits(64):016x}" for _ in range(1 + 2 * BITS + 2 * len(rules) + 10)]
    if len(set(labels)) != len(labels):
        raise ValueError("Generated duplicate symbols")
    domain_name = labels[0]
    atoms = [(labels[1 + 2 * i], labels[2 + 2 * i]) for i in range(BITS)]
    first_action = 1 + 2 * BITS
    action_names = labels[first_action:first_action + 2 * len(rules)]
    markers = labels[first_action + 2 * len(rules):]
    phases, milestones, commits = markers[:4], markers[4:7], markers[7:10]

    def facts(mask, value):
        return [f"({atoms[i][bool(value & (1 << i))]})" for i in range(BITS)
                if mask & (1 << i)]

    all_bits = (1 << BITS) - 1
    goal_text = ["(and " + " ".join(facts(mask, value)
                                    + [f"({name})" for name in milestones[:i + 1]]) + ")"
                 for i, (mask, value) in enumerate(goals)]
    predicates = " ".join(f"({name})" for pair in atoms for name in pair)
    predicates += " " + " ".join(f"({name})" for name in phases + milestones)
    actions, templates = [], []
    for index, (mask, value, flips) in enumerate(rules):
        for direction in (0, 1):
            before = value ^ (flips if direction else 0)
            after = before ^ flips
            effects = [f"(not {fact})" for fact in facts(flips, before)] + facts(flips, after)
            name = action_names[2 * index + direction]
            actions.append(f" (:action {name} :parameters () :precondition "
                           f"(and {' '.join(facts(mask, before))}) :effect (and {' '.join(effects)}))")
            templates.append(f" (:action {name} :parameters () :precondition () :effect ())")
    for index, (mask, value) in enumerate(goals):
        preconditions = [f"({phases[index]})"] + facts(mask, value)
        effects = [f"(not ({phases[index]}))", f"({phases[index + 1]})",
                   f"({milestones[index]})"]
        actions.append(f" (:action {commits[index]} :parameters () :precondition "
                       f"(and {' '.join(preconditions)}) :effect (and {' '.join(effects)}))")
        templates.append(f" (:action {commits[index]} :parameters () :precondition () :effect ())")
    domain = (f"(define (domain {domain_name})\n (:requirements :strips)\n"
              f" (:predicates {predicates})\n" + "\n".join(actions) + "\n)\n")
    template = (f"(define (domain {domain_name})\n (:requirements :strips)\n"
                " (:predicates)\n" + "\n".join(templates) + "\n)\n")

    def problem(state):
        return (f"(define (problem task) (:domain {domain_name})\n"
                f" (:init {' '.join(facts(all_bits, state))} ({phases[0]}))\n"
                f" (:goal {goal_text[0]}))\n")

    description = [
        "This domain models a reversible control protocol with twelve binary channels. "
        "Exactly one predicate in each channel pair describes its current value:",
        *[f"Channel {index + 1}: {off} means 0; {on} means 1."
          for index, (off, on) in enumerate(atoms)],
        "Each command pair consists of opposite reversible updates. The affected channels "
        "and enabling conditions are unknown and must be learned:",
        *[f"Command pair {index + 1}: {action_names[2 * index]} and {action_names[2 * index + 1]}."
          for index in range(len(rules))],
        "The protocol has four ordered phases and three persistent milestones:",
        *[f"Phase {index + 1}: {phase}." for index, phase in enumerate(phases)],
        *[f"Milestone {index + 1}: {milestone}; commit command: {commit}."
          for index, (milestone, commit) in enumerate(zip(milestones, commits))],
        "A commit advances its phase when its target conditions hold. "
        "The exact conditions and state changes of commands are not supplied.",
    ]
    return {
        "domain.pddl": domain,
        "domain_template.pddl": template,
        "domain.nl": "\n".join(description) + "\n",
        "p01.pddl": problem(initial),
        "heldout01.pddl": problem(heldouts[0]),
        "heldout02.pddl": problem(heldouts[1]),
        "heldout_problems.json": json.dumps(["heldout01.pddl", "heldout02.pddl"], indent=2) + "\n",
        "goals.json": json.dumps(goal_text, indent=2) + "\n",
        "generation.json": json.dumps({
            "generator": "generate_synthetic_protocol.py", "seed": seed, "topology": topology,
            "generation_attempt": attempt, "boolean_variables": BITS, "action_pairs": PAIRS,
            "reachable_states": len(reachable) * len(phases),
            "goal_minimum_steps_from_witness_states": [distance + 1 for distance in distances],
            "domain_sha256": hashlib.sha256(domain.encode()).hexdigest(),
        }, indent=2) + "\n",
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--seed", type=int)
    parser.add_argument("--topology", choices=TOPOLOGIES)
    parser.add_argument("--describe-existing", action="store_true")
    args = parser.parse_args()
    if args.describe_existing:
        metadata = json.loads((args.output / "generation.json").read_text(encoding="utf-8"))
        files = build(metadata["seed"], metadata["topology"])
        if (args.output / "domain.pddl").read_text(encoding="utf-8") != files["domain.pddl"]:
            raise ValueError(f"Existing domain does not match generator metadata: {args.output}")
        with (args.output / "domain.nl").open("x", encoding="utf-8") as file:
            file.write(files["domain.nl"])
        return
    if args.seed is None or args.topology is None:
        parser.error("--seed and --topology are required when creating a domain")
    files = build(args.seed, args.topology)
    args.output.mkdir(parents=True, exist_ok=False)
    for name, text in files.items():
        with (args.output / name).open("x", encoding="utf-8") as file:
            file.write(text)


if __name__ == "__main__":
    main()
