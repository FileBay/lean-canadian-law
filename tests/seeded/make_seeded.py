#!/usr/bin/env python3
"""Generate the seeded-defect copies of the Canada Workers
Benefit slice used by the Unit 1+2 proof run.

Four defects are seeded, one per copy, all in rule
CWB-122.7-2-single (s. 122.7(2), single claimant):

  S1 flipped comparator: the cap `lesser` of branch A becomes
     `greater`. Every number is unchanged; only the direction
     of the comparison is wrong.
  S2 threshold shifted by one unit: the phase-out threshold
     $22,944 becomes $22,945 in the formula. (The rule's
     amounts list still carries $22,944; the seed is a formula
     defect, which is the point: it tests whether the checks
     look at the formula or only at the amounts around it.)
  S3 threshold shifted by a factor (units slip): the phase-in
     threshold $3,000 becomes $300,000 in the formula.
  S4 dropped formula floor: the formula's top `excess`
     (the statute's "amount, if any") becomes a bare `sub`,
     so the computed benefit can go negative.

Each seed is applied to BOTH surfaces of the slice, identically:
the rules JSON (input to the accounting tools) and the Lean
slice (input to the boundary suite). The Lean copy keeps only
the definitions: the slice's own theorems are stripped, so a
seed is judged by the boundary suite and not by the slice's
hand-written golden cases.

The seeded copies are generated into a scratch directory given
on the command line. They are never written into the shipped
tree, never imported by CaLaw.lean, and are not law.

Usage:
  python3 tests/seeded/make_seeded.py --outdir /tmp/seeded-cwb
"""

import argparse
import copy
import json
import os
import sys

REPO = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..")
RULES_JSON = os.path.join(REPO, "results", "stage1-cwb-rules.json")
SLICE = os.path.join(REPO, "CaLaw", "Rules", "CanadaWorkersBenefit.lean")
TARGET = "CWB-122.7-2-single"


def anchor(cond, msg):
    if not cond:
        raise SystemExit(f"seed anchor failed: {msg}")


def mut_s1(f):
    (top, args), = f.items()
    anchor(top == "excess", "S1 top")
    (aop, aargs), = args[0].items()
    anchor(aop == "lesser" and aargs[0] == {"lit": "1395"}, "S1 cap")
    args[0] = {"greater": aargs}
    return f


def mut_s2(f):
    inner = f["excess"][1]["rate"][1]["excess"]
    anchor(inner[1] == {"lit": "22944"}, "S2 threshold")
    inner[1] = {"lit": "22945"}
    return f


def mut_s3(f):
    inner = f["excess"][0]["lesser"][1]["rate"][1]["excess"]
    anchor(inner[1] == {"lit": "3000"}, "S3 threshold")
    inner[1] = {"lit": "300000"}
    return f


def mut_s4(f):
    (top, args), = f.items()
    anchor(top == "excess", "S4 top")
    return {"sub": args}


SEEDS = {
    "S1": ("flipped comparator: lesser -> greater on the $1,395 cap",
           mut_s1,
           ("(Expr.lesser (Expr.lit ⟨1395, 1⟩)",
            "(Expr.greater (Expr.lit ⟨1395, 1⟩)")),
    "S2": ("threshold shifted by one unit: $22,944 -> $22,945",
           mut_s2,
           ("""(Expr.var "ani") (Expr.lit ⟨22944, 1⟩)""",
            """(Expr.var "ani") (Expr.lit ⟨22945, 1⟩)""")),
    "S3": ("threshold shifted by a factor (units slip): "
           "$3,000 -> $300,000",
           mut_s3,
           ("""(Expr.var "wi") (Expr.lit ⟨3000, 1⟩)""",
            """(Expr.var "wi") (Expr.lit ⟨300000, 1⟩)""")),
    "S4": ("dropped formula floor: top excess -> bare sub",
           mut_s4,
           ("formula := some (Expr.excess (Expr.lesser",
            "formula := some (Expr.sub (Expr.lesser")),
}


def def_block(text, def_name):
    start = text.index(f"def {def_name} ")
    nxt = text.find("\ndef ", start + 1)
    return start, (nxt if nxt != -1 else len(text))


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--outdir", required=True)
    args = ap.parse_args()

    rules = json.load(open(RULES_JSON))
    rule_list = rules["rules"] if isinstance(rules, dict) else rules
    slice_text = open(SLICE).read()
    # Strip the slice's theorems: the seeded copy is definitions
    # only, so the boundary suite is the judge.
    cut = slice_text.index("\ntheorem ")
    defs_only = slice_text[:cut] + "\n"
    bstart, bend = def_block(defs_only, "rule_CWB_122_7_2_single")
    block = defs_only[bstart:bend]

    for seed, (desc, mut, (old, new)) in SEEDS.items():
        # JSON surface
        data = copy.deepcopy(rules)
        lst = data["rules"] if isinstance(data, dict) else data
        target = [r for r in lst if r["id"] == TARGET]
        anchor(len(target) == 1, f"{seed} target rule")
        target[0]["formula"] = mut(copy.deepcopy(target[0]["formula"]))
        jdir = os.path.join(args.outdir, "json")
        os.makedirs(jdir, exist_ok=True)
        json.dump(data, open(os.path.join(jdir, f"{seed}.json"), "w"),
                  indent=1)
        # Lean surface
        anchor(block.count(old) == 1,
               f"{seed} lean anchor {old!r} found {block.count(old)}x")
        seeded_block = block.replace(old, new)
        seeded = defs_only[:bstart] + seeded_block + defs_only[bend:]
        ldir = os.path.join(args.outdir, "lean", seed,
                            "CaLaw", "Rules")
        os.makedirs(ldir, exist_ok=True)
        with open(os.path.join(ldir, "CanadaWorkersBenefit.lean"),
                  "w") as fh:
            fh.write("-- SEEDED COPY for the Unit 1+2 proof run. "
                     "Deliberate defect: " + desc + ".\n"
                     "-- Not law. Never import this file from the "
                     "library.\n")
            fh.write(seeded)
        print(f"{seed}: {desc}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
