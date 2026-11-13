"""Generate original typed-STRIPS transport domains with ordered goals."""

import argparse
import hashlib
import json
import random
import re
from pathlib import Path


DOMAIN = """(define (domain facility)
 (:requirements :strips :typing)
 (:types location token parcel)
 (:predicates
  (at ?l - location) (edge ?a - location ?b - location)
  (token-at ?t - token ?l - location) (holding ?t - token)
  (parcel-at ?p - parcel ?l - location) (loaded ?p - parcel)
  (space) (accepts ?t - token ?l - location)
  (secured ?l - location) (ready ?p - parcel))
 (:action travel :parameters (?a - location ?b - location)
  :precondition (and (at ?a) (edge ?a ?b) (secured ?b))
  :effect (and (not (at ?a)) (at ?b)))
 (:action collect :parameters (?t - token ?l - location)
  :precondition (and (at ?l) (token-at ?t ?l))
  :effect (and (not (token-at ?t ?l)) (holding ?t)))
 (:action activate :parameters (?t - token ?l - location ?from - location)
  :precondition (and (at ?from) (edge ?from ?l) (holding ?t) (accepts ?t ?l))
  :effect (secured ?l))
 (:action load :parameters (?p - parcel ?l - location)
  :precondition (and (at ?l) (parcel-at ?p ?l) (space) (ready ?p))
  :effect (and (not (parcel-at ?p ?l)) (not (space)) (loaded ?p)))
 (:action unload :parameters (?p - parcel ?l - location)
  :precondition (and (at ?l) (loaded ?p))
  :effect (and (not (loaded ?p)) (parcel-at ?p ?l) (space)))
 (:action prepare :parameters (?p - parcel ?l - location)
  :precondition (and (at ?l) (parcel-at ?p ?l) (secured ?l))
  :effect (ready ?p))
)
"""

SYMBOLS = (
    "facility", "location", "token", "parcel", "at", "edge", "token-at", "holding",
    "parcel-at", "loaded", "space", "accepts", "secured", "ready", "travel",
    "collect", "activate", "load", "unload", "prepare", "l0", "l1", "l2", "l3",
    "t0", "t1", "t2", "p0", "p1",
)


ASSEMBLY_DOMAIN = """(define (domain workshop)
 (:requirements :strips :typing)
 (:types station component product)
 (:predicates
  (at ?s - station) (path ?a - station ?b - station)
  (component-at ?c - component ?s - station) (carrying ?c - component) (free)
  (installed ?c - component ?s - station) (driver ?c - component)
  (frame ?c - component ?p - product) (circuit ?c - component ?p - product)
  (powered ?s - station) (finished ?p - product ?s - station))
 (:action move :parameters (?a - station ?b - station)
  :precondition (and (at ?a) (path ?a ?b))
  :effect (and (not (at ?a)) (at ?b)))
 (:action pickup :parameters (?c - component ?s - station)
  :precondition (and (at ?s) (component-at ?c ?s) (free))
  :effect (and (not (component-at ?c ?s)) (not (free)) (carrying ?c)))
 (:action install :parameters (?c - component ?s - station)
  :precondition (and (at ?s) (carrying ?c))
  :effect (and (not (carrying ?c)) (free) (installed ?c ?s)))
 (:action power :parameters (?c - component ?s - station)
  :precondition (and (at ?s) (installed ?c ?s) (driver ?c))
  :effect (powered ?s))
 (:action assemble :parameters (?p - product ?a - component ?b - component ?s - station)
  :precondition (and (at ?s) (powered ?s) (installed ?a ?s) (installed ?b ?s)
                     (frame ?a ?p) (circuit ?b ?p))
  :effect (finished ?p ?s))
)
"""

ASSEMBLY_TEMPLATE = """(define (domain workshop)
 (:requirements :strips :typing) (:types station component product) (:predicates)
 (:action move :parameters (?a - station ?b - station) :precondition () :effect ())
 (:action pickup :parameters (?c - component ?s - station) :precondition () :effect ())
 (:action install :parameters (?c - component ?s - station) :precondition () :effect ())
 (:action power :parameters (?c - component ?s - station) :precondition () :effect ())
 (:action assemble :parameters (?p - product ?a - component ?b - component ?s - station)
  :precondition () :effect ()))
"""


def build_assembly(seed, stages):
    if stages not in (2, 3):
        raise ValueError("stages must be 2 or 3")
    symbols = ("workshop", "station", "component", "product", "at", "path", "component-at",
               "carrying", "free", "installed", "driver", "frame", "circuit", "powered",
               "finished", "move", "pickup", "install", "power", "assemble",
               "s0", "s1", "s2", "s3", "c0", "c1", "c2", "c3", "c4", "p0", "p1")
    rng = random.Random(seed)
    names = [f"z{rng.getrandbits(48):012x}" for _ in symbols]
    if len(set(names)) != len(names):
        raise ValueError("Generated duplicate symbols")
    aliases = dict(zip(symbols, names))

    def anonymize(text):
        return re.sub(r"(?<![A-Za-z0-9_?-])[A-Za-z][A-Za-z0-9_-]*",
                      lambda match: aliases.get(match.group(), match.group()), text)

    stations = [f"s{i}" for i in range(stages + 1)]
    components = [f"c{i}" for i in range(5)]
    edges = [edge for i in range(stages) for edge in
             (f"(path s{i} s{i + 1})", f"(path s{i + 1} s{i})")]
    relations = ["(driver c0)", "(frame c1 p0)", "(circuit c2 p0)",
                 "(frame c3 p1)", "(circuit c4 p1)"]
    initial = ["(at s0)", "(free)"] + [f"(component-at {c} s0)" for c in components]
    heldout1 = ["(at s0)", "(carrying c0)"] + [f"(component-at {c} s0)" for c in components[1:]]
    heldout2 = [f"(at {stations[-1]})", "(free)", f"(powered {stations[-1]})"]
    heldout2 += [f"(installed {c} {stations[-1]})" for c in components]
    goals = [f"(finished p0 {stations[-1]})", f"(finished p1 {stations[-1]})", "(at s0)"]
    objects = f"{' '.join(stations)} - station {' '.join(components)} - component p0 p1 - product"

    def problem(facts):
        return anonymize(f"(define (problem task) (:domain workshop) (:objects {objects}) "
                         f"(:init {' '.join(facts + edges + relations)}) (:goal {goals[0]}))") + "\n"

    domain = anonymize(ASSEMBLY_DOMAIN)
    return {
        "domain.pddl": domain,
        "domain_template.pddl": anonymize(ASSEMBLY_TEMPLATE),
        "p01.pddl": problem(initial),
        "heldout01.pddl": problem(heldout1),
        "heldout02.pddl": problem(heldout2),
        "heldout_problems.json": json.dumps(["heldout01.pddl", "heldout02.pddl"], indent=2) + "\n",
        "goals.json": json.dumps([anonymize(goal) for goal in goals], indent=2) + "\n",
        "generation.json": json.dumps({"generator": "generate_anonymous_domains.py",
                                       "family": "assembly", "seed": seed, "stages": stages,
                                       "domain_sha256": hashlib.sha256(domain.encode()).hexdigest()},
                                      indent=2) + "\n",
    }


def build(seed, stages, variant="standard"):
    if stages not in (2, 3):
        raise ValueError("stages must be 2 or 3")
    if variant not in ("standard", "tool"):
        raise ValueError("variant must be standard or tool")
    rng = random.Random(seed)
    names = [f"z{rng.getrandbits(48):012x}" for _ in SYMBOLS]
    if len(set(names)) != len(names):
        raise ValueError("Generated duplicate symbols")
    aliases = dict(zip(SYMBOLS, names))

    def anonymize(text):
        return re.sub(r"(?<![A-Za-z0-9_?-])[A-Za-z][A-Za-z0-9_-]*",
                      lambda match: aliases.get(match.group(), match.group()), text)

    locations = [f"l{i}" for i in range(stages + 1)]
    tokens = [f"t{i}" for i in range(stages)]
    init = ["(at l0)", "(secured l0)", "(space)", "(parcel-at p0 l0)",
            "(parcel-at p1 l0)"]
    for i, token in enumerate(tokens):
        init.extend([f"(token-at {token} l{i})", f"(accepts {token} l{i + 1})",
                     f"(edge l{i} l{i + 1})", f"(edge l{i + 1} l{i})"])
    init_text = " ".join(init)
    goals = [f"(parcel-at p0 {locations[-1]})", f"(parcel-at p1 {locations[-1]})",
             "(at l0)"]
    objects = f"{' '.join(locations)} - location {' '.join(tokens)} - token p0 p1 - parcel"
    problem = f"(define (problem task) (:domain facility) (:objects {objects}) " \
              f"(:init {init_text}) (:goal {goals[0]}))"
    heldout1 = init.copy()
    heldout1.remove("(parcel-at p0 l0)")
    heldout1.extend(["(parcel-at p0 l1)", "(secured l1)"])
    heldout2 = [f"(at {locations[-1]})", "(space)", f"(parcel-at p0 {locations[-1]})",
                "(parcel-at p1 l0)"]
    heldout2.extend(f"(secured {location})" for location in locations)
    heldout2.extend(f"(holding {token})" for token in tokens)
    for i, token in enumerate(tokens):
        heldout2.extend([f"(accepts {token} l{i + 1})",
                         f"(edge l{i} l{i + 1})", f"(edge l{i + 1} l{i})"])
    def heldout_problem(initial):
        return anonymize(f"(define (problem task) (:domain facility) (:objects {objects}) "
                         f"(:init {' '.join(initial)}) (:goal {goals[0]}))") + "\n"
    template = """(define (domain facility)
 (:requirements :strips :typing) (:types location token parcel) (:predicates)
 (:action travel :parameters (?a - location ?b - location) :precondition () :effect ())
 (:action collect :parameters (?t - token ?l - location) :precondition () :effect ())
 (:action activate :parameters (?t - token ?l - location ?from - location) :precondition () :effect ())
 (:action load :parameters (?p - parcel ?l - location) :precondition () :effect ())
 (:action unload :parameters (?p - parcel ?l - location) :precondition () :effect ())
 (:action prepare :parameters (?p - parcel ?l - location) :precondition () :effect ()))
"""
    domain = DOMAIN
    if variant == "tool":
        domain = domain.replace(
            "(:action prepare :parameters (?p - parcel ?l - location)\n"
            "  :precondition (and (at ?l) (parcel-at ?p ?l) (secured ?l))",
            "(:action prepare :parameters (?p - parcel ?l - location ?t - token)\n"
            "  :precondition (and (at ?l) (parcel-at ?p ?l) (secured ?l) (holding ?t))")
        template = template.replace(
            "(:action prepare :parameters (?p - parcel ?l - location)",
            "(:action prepare :parameters (?p - parcel ?l - location ?t - token)")
    return {
        "domain.pddl": anonymize(domain),
        "domain_template.pddl": anonymize(template),
        "p01.pddl": anonymize(problem) + "\n",
        "heldout01.pddl": heldout_problem(heldout1),
        "heldout02.pddl": heldout_problem(heldout2),
        "heldout_problems.json": json.dumps(["heldout01.pddl", "heldout02.pddl"], indent=2) + "\n",
        "goals.json": json.dumps([anonymize(goal) for goal in goals], indent=2) + "\n",
        "generation.json": json.dumps({"generator": "generate_anonymous_domains.py",
                                       "seed": seed, "stages": stages, "variant": variant,
                                       "domain_sha256": hashlib.sha256(anonymize(domain).encode()).hexdigest()},
                                      indent=2) + "\n",
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--seed", type=int, required=True)
    parser.add_argument("--stages", type=int, choices=(2, 3), required=True)
    parser.add_argument("--variant", choices=("standard", "tool"), default="standard")
    parser.add_argument("--family", choices=("facility", "assembly"), default="facility")
    parser.add_argument("--add-heldout", action="store_true")
    args = parser.parse_args()
    if args.family == "assembly" and args.variant != "standard":
        parser.error("--variant tool applies only to the facility family")
    files = (build_assembly(args.seed, args.stages) if args.family == "assembly"
             else build(args.seed, args.stages, args.variant))
    if args.add_heldout:
        for name in ("domain.pddl", "domain_template.pddl", "p01.pddl", "goals.json"):
            if (args.output / name).read_text(encoding="utf-8") != files[name]:
                raise ValueError(f"Existing {name} differs from generated instance")
        files = {name: text for name, text in files.items() if name.startswith("heldout")}
    else:
        args.output.mkdir(parents=True, exist_ok=False)
    for name, text in files.items():
        with (args.output / name).open("x", encoding="utf-8") as file:
            file.write(text)


if __name__ == "__main__":
    main()
