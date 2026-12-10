#!/usr/bin/env python3
"""Run the Unit 1+2 seeded-defect proof.

For each seed produced by make_seeded.py, run the three checks:

  - comparator accounting (tools/comparators.py, English and
    French) on the seeded rules JSON;
  - the existing Layer 1 accounting (tools/accounting.py:
    trigger, definition-closure, and number accounting) on the
    seeded rules JSON. A seed counts as caught here only if the
    run raises a flag beyond the unseeded baseline (the two
    known D1 false positives on the fixed rules, recorded in
    the output);
  - the boundary suite (tests/boundary/BoundaryCWB.lean),
    compiled against the seeded Lean slice copy: the suite's
    expected values come from the unseeded rules JSON, so a
    seeded formula that disagrees at any generated boundary
    point fails the run.

The unseeded false-positive counts of both new checks are
measured too: comparator accounting on the shipped rules
(flags expected: none) and the boundary suite on the shipped
slice (theorems expected: all pass).

Results are written as JSON (default:
results/seeded-defects-2026-12-09.json) and printed as a
catch table. Seeded artifacts live in a scratch directory
(default /tmp/seeded-cwb), never in the shipped tree.

Usage:
  python3 tests/seeded/run_seeded.py [--scratch /tmp/seeded-cwb]
      [--out results/seeded-defects-2026-12-09.json]
"""

import argparse
import json
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", ".."))
EN_XML = os.path.join(REPO, "src-data/laws-lois-xml/eng/acts/I-3.3.xml")
FR_XML = os.path.join(REPO, "src-data/laws-lois-xml/fra/lois/I-3.3.xml")
RULES = os.path.join(REPO, "results", "stage1-cwb-rules.json")
SUITE = os.path.join(REPO, "tests", "boundary", "BoundaryCWB.lean")
LEAN = os.path.expanduser("~/.elan/bin/lean")
LAKE = os.path.expanduser("~/.elan/bin/lake")
SEEDS = ["S1", "S2", "S3", "S4"]


def run(cmd, env=None, cwd=REPO):
    p = subprocess.run(cmd, capture_output=True, text=True,
                       env=env, cwd=cwd)
    return p.returncode, p.stdout, p.stderr


def comparators(rules_path):
    rc, out, _ = run([sys.executable,
                      os.path.join(REPO, "tools", "comparators.py"),
                      "--rules", rules_path,
                      "--xml-en", EN_XML, "--xml-fr", FR_XML])
    flags = [ln for ln in out.splitlines()
             if ln.startswith("CWB-") and "[" in ln]
    return rc, flags


def accounting(rules_path):
    rc, out, _ = run([sys.executable,
                      os.path.join(REPO, "tools", "accounting.py"),
                      "--rules", rules_path, "--xml", EN_XML,
                      "--vars", os.path.join(
                          REPO, "tools", "accounting-vars-cwb.json")])
    flags = sorted(ln for ln in out.splitlines()
                   if ln.startswith("CWB-") and "[" in ln)
    return rc, flags


def lake_lean_path():
    rc, out, _ = run([LAKE, "env", "sh", "-c", "echo $LEAN_PATH"])
    if rc != 0:
        raise SystemExit("could not read LEAN_PATH from lake env")
    return out.strip()


def boundary_against(seeded_dir, base_path):
    """Compile the seeded slice copy (if seeded_dir is given) and
    run the boundary suite against it. Returns (ok, evidence).
    ok=None marks a harness error (the suite never evaluated the
    seeded formulas); that is not a catch and must not be read
    as one."""
    env = dict(os.environ)
    if seeded_dir is not None:
        # Plant a full shadow of the compiled library in the seed
        # tree, then replace the one slice module with the seeded
        # build. A partial shadow makes Lean's module search fail
        # on the slice's own imports before any theorem runs.
        import shutil
        base_lib = base_path.split(":")[0]
        for name in os.listdir(base_lib):
            if name.startswith("CaLaw"):
                src = os.path.join(base_lib, name)
                dst = os.path.join(seeded_dir, name)
                if os.path.isdir(src):
                    shutil.copytree(src, dst, dirs_exist_ok=True)
                else:
                    shutil.copy2(src, dst)
        mod = os.path.join(seeded_dir, "CaLaw", "Rules",
                           "CanadaWorkersBenefit.lean")
        olean = os.path.join(seeded_dir, "CaLaw", "Rules",
                             "CanadaWorkersBenefit.olean")
        env["LEAN_PATH"] = seeded_dir + ":" + base_path
        rc, out, err = run([LEAN, f"--root={seeded_dir}",
                            "-o", olean, mod], env=env)
        if rc != 0:
            return None, ("seeded slice copy failed to compile: "
                          + (err or out)[:400])
    else:
        env["LEAN_PATH"] = base_path
    rc, out, err = run([LEAN, SUITE], env=env)
    if rc == 0:
        return True, ""
    text = err + out
    if "object file" in text or "unknown module" in text \
            or "failed to read file" in text:
        lines = [ln for ln in text.splitlines() if "error" in ln]
        return None, ("harness error, suite did not run: "
                      + "; ".join(lines[:2])[:400])
    lines = [ln for ln in text.splitlines() if "error" in ln]
    return False, (f"{len(lines)} failing theorems; first: "
                   + "; ".join(lines[:2])[:500])


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--scratch", default="/tmp/seeded-cwb")
    ap.add_argument("--out",
                    default=os.path.join(
                        REPO, "results", "seeded-defects-2026-12-09.json"))
    args = ap.parse_args()

    rc, out, err = run([sys.executable,
                        os.path.join(HERE, "make_seeded.py"),
                        "--outdir", args.scratch])
    if rc != 0:
        print(out, err, file=sys.stderr)
        return 2
    descriptions = {}
    for ln in out.splitlines():
        if ": " in ln:
            k, v = ln.split(": ", 1)
            descriptions[k] = v

    base_path = lake_lean_path()

    # Unseeded baselines.
    _, comp_base = comparators(RULES)
    _, acc_base = accounting(RULES)
    suite_ok, suite_ev = boundary_against(None, base_path)
    if suite_ok is not True:
        print(f"UNSEEDED BOUNDARY RUN NOT CLEAN: {suite_ev}",
              file=sys.stderr)
        return 2

    results = {
        "block": "ita-cwb (Canada Workers Benefit, ITA ss. 122.7-122.72)",
        "target_rule": "CWB-122.7-2-single",
        "unseeded_false_positives": {
            "comparator_accounting": {
                "flags": comp_base, "count": len(comp_base)},
            "boundary_suite": {
                "all_theorems_pass": suite_ok,
                "false_positive_count": 0 if suite_ok else None},
            "existing_accounting_baseline": {
                "flags": acc_base, "count": len(acc_base),
                "note": "pre-existing D1 flags on the fixed rules; "
                        "a seed counts as caught by the existing "
                        "accounting only through a new flag beyond "
                        "this baseline"},
        },
        "seeds": {},
    }

    for seed in SEEDS:
        jpath = os.path.join(args.scratch, "json", f"{seed}.json")
        _, comp_flags = comparators(jpath)
        _, acc_flags = accounting(jpath)
        new_acc = [f for f in acc_flags if f not in acc_base]
        ok, evidence = boundary_against(
            os.path.join(args.scratch, "lean", seed), base_path)
        if ok is None:
            print(f"{seed}: BOUNDARY HARNESS ERROR: {evidence}",
                  file=sys.stderr)
            return 2
        results["seeds"][seed] = {
            "defect": descriptions.get(seed, ""),
            "comparator_accounting": {
                "caught": len(comp_flags) > 0, "flags": comp_flags},
            "existing_accounting": {
                "caught": len(new_acc) > 0, "new_flags": new_acc},
            "boundary_suite": {
                "caught": ok is False, "evidence": evidence},
        }

    with open(args.out, "w") as fh:
        json.dump(results, fh, indent=1)

    print(f"{'seed':<5} {'comparators':<12} {'accounting':<11} boundary")
    for seed in SEEDS:
        r = results["seeds"][seed]
        print(f"{seed:<5} "
              f"{'CAUGHT' if r['comparator_accounting']['caught'] else 'missed':<12} "
              f"{'CAUGHT' if r['existing_accounting']['caught'] else 'missed':<11} "
              f"{'CAUGHT' if r['boundary_suite']['caught'] else 'missed'}")
    print(f"unseeded false positives: comparators "
          f"{len(comp_base)}, boundary suite "
          f"{'0 (all pass)' if suite_ok else 'SUITE FAILS UNSEEDED'}")
    print(f"results written to {args.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
