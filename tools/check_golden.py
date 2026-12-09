#!/usr/bin/env python3
"""Golden corpus check (standing verification standard, Dec 8,
2026): the generator must reproduce the hand-written golden
expectations exactly. Run on every generator change; a
mismatch blocks the unit.

Golden expectations: ~/workspace/golden-out/golden-expectations.json
(written independently from the raw XML; see golden-notes.md).

Compared, per golden instrument and language:
  - expanded in-force designation count (with multiplicity)
    against the cache's section records;
  - block sections and block references by kind;
  - in-force reference counts by kind (internal references
    compare as host + table, since the model records table
    references separately);
  - the expected internal fault list against
    results/faults-internal.csv, with rows that moved to the
    table class (results/table-refs.csv, unresolved) reported
    as MOVED, never silently passed;
  - every combined or ranged label's constituents against
    expand_label;
  - the E-5.6 sch8:226 -> 224 verdict (a block reference, not
    a fault).
"""
import csv
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from generate import expand_label  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
# the expectations live in the repo (tools/golden-expectations.json,
# with tools/golden-notes.md); the maintainer workspace copy is a
# fallback for older trees
_LOCAL_GOLDEN = os.path.join(ROOT, "tools", "golden-expectations.json")
GOLDEN = _LOCAL_GOLDEN if os.path.exists(_LOCAL_GOLDEN) else \
    os.path.expanduser("~/workspace/golden-out/"
                       "golden-expectations.json")


def committed_only_main(golden, faults, faults_def, table_unres,
                        block_refs):
    """The golden comparisons that run from committed files alone
    (the results CSVs), for CI: the source XML and the generator
    cache are not in the repo, so the cache-based comparisons
    (section counts, block counts, in-force reference counts,
    tombstone counts, definition lists) run locally as a
    maintainer gate. What runs here: combined and ranged label
    expansion, the exact internal fault lists, the EI Act block
    verdict, the cross-instrument expectations, and the EI
    s. 58 definition-fault absence."""
    problems, moved = [], []
    cross_csv = {}
    with open(os.path.join(ROOT, "results", "cross-refs.csv"),
              encoding="utf-8") as f:
        for row in csv.DictReader(f):
            cross_csv.setdefault((row["group"], row["chapter"]),
                                 []).append((row["site"], row["target"],
                                             row["named_instrument"],
                                             row["outcome"]))
    for ch, inst in golden["instruments"].items():
        for lang, gl in inst["languages"].items():
            src = gl["source_file"]
            kind = "regs" if "regulations" in src or \
                "reglements" in src else "acts"
            group = f"{lang}-{kind}"
            tag = f"{group} {ch}"
            for entry in gl["in_force"]["combined_or_ranged_labels"]:
                lab = entry.get("label") if isinstance(entry, dict) \
                    else entry
                cons = entry.get("constituents") if \
                    isinstance(entry, dict) else None
                mine2 = expand_label(lab)
                if mine2 is None:
                    mine2 = [lab]
                if cons is not None and mine2 != cons:
                    problems.append(f"{tag}: label {lab!r} expands to "
                                    f"{mine2} != golden {cons}")
            gf = gl["internal_faults"]
            want_faults = []
            for flt in gf["faults"]:
                if isinstance(flt, dict):
                    site = (flt.get("site") or
                            f"{flt.get('site_context')}:"
                            f"{flt.get('site_section_label')}")
                    want_faults.append((site, flt.get("text") or
                                        flt.get("target")))
                else:
                    want_faults.append(tuple(flt))
            got_faults = faults.get((group, ch), [])
            tbl = table_unres.get((group, ch), [])
            for wf in want_faults:
                if wf in got_faults:
                    continue
                if wf in tbl:
                    moved.append(f"{tag}: golden fault {wf} is now in "
                                 f"the table class")
                else:
                    problems.append(f"{tag}: golden fault {wf} missing "
                                    f"from faults-internal.csv")
            for gf2 in got_faults:
                if gf2 not in want_faults:
                    problems.append(f"{tag}: fault {gf2} in the CSV but "
                                    f"not in the golden list")
            for ce in gl.get("cross_refs_expected", []):
                want = (ce["site"], ce["target"],
                        ce["named_instrument"], ce["outcome"])
                if want not in cross_csv.get((group, ch), []):
                    problems.append(f"{tag}: expected cross-reference "
                                    f"{want} not in cross-refs.csv")
    ei = [r for r in block_refs.get(("en-acts", "E-5.6"), [])
          if r["site"] == "sch8:226" and r["target"] == "224"
          and r["kind"] == "internal"]
    if not ei:
        problems.append("E-5.6 sch8:226 -> 224 is not recorded as a "
                        "block reference")
    if ("sch8:226", "224") in faults.get(("en-acts", "E-5.6"), []):
        problems.append("E-5.6 sch8:226 -> 224 is still a host fault")
    for grp, term in (("en-acts", "insured participant"),
                      ("fr-acts", "participant")):
        for site, tgt in faults_def.get((grp, "E-5.6"), []):
            if tgt == term:
                problems.append(f"E-5.6 {grp}: definition fault at "
                                f"{site} still names {term!r}")
    for m in moved:
        print("MOVED:", m)
    if problems:
        print(f"GOLDEN CHECK FAILED (committed-only): "
              f"{len(problems)} problem(s)")
        for p in problems:
            print(" -", p)
        return 1
    print("GOLDEN CHECK PASSED (committed-only): every committed-file "
          f"golden expectation reproduced ({len(moved)} fault(s) moved "
          "to the table class, listed above)")
    return 0


def main():
    committed_only = "--committed-only" in sys.argv
    with open(GOLDEN, encoding="utf-8") as f:
        golden = json.load(f)
    cache = {}
    if not committed_only:
        with open(os.path.join(ROOT, "src-data", "cache.json"),
                  encoding="utf-8") as f:
            cache = json.load(f)
    idx = {}
    for g, recs in cache.items():
        for r in recs:
            idx[(g, r["chapter"])] = r
    faults = {}
    with open(os.path.join(ROOT, "results", "faults-internal.csv"),
              encoding="utf-8") as f:
        for row in csv.DictReader(f):
            faults.setdefault((row["group"], row["chapter"]),
                              []).append((row["site"], row["target"]))
    faults_def = {}
    with open(os.path.join(ROOT, "results", "faults-defRefs.csv"),
              encoding="utf-8") as f:
        for row in csv.DictReader(f):
            faults_def.setdefault((row["group"], row["chapter"]),
                                  []).append((row["site"],
                                              row["target"]))
    table_unres = {}
    with open(os.path.join(ROOT, "results", "table-refs.csv"),
              encoding="utf-8") as f:
        for row in csv.DictReader(f):
            if row["resolves_against_host"] == "no":
                table_unres.setdefault((row["group"], row["chapter"]),
                                       []).append((row["site"],
                                                   row["target"]))
    block_refs = {}
    with open(os.path.join(ROOT, "results", "block-refs.csv"),
              encoding="utf-8") as f:
        for row in csv.DictReader(f):
            block_refs.setdefault((row["group"], row["chapter"]),
                                  []).append(row)

    if committed_only:
        return committed_only_main(golden, faults, faults_def,
                                   table_unres, block_refs)
    problems, moved, notes = [], [], []
    for ch, inst in golden["instruments"].items():
        for lang, gl in inst["languages"].items():
            src = gl["source_file"]
            kind = "regs" if "regulations" in src or "reglements" in src \
                else "acts"
            group = f"{lang}-{kind}"
            rec = idx.get((group, ch))
            if rec is None:
                problems.append(f"{group} {ch}: not in cache")
                continue
            tag = f"{group} {ch}"
            # sections
            want = gl["in_force"]["expanded_designation_count_with_multiplicity"]
            if len(rec["sections"]) != want:
                problems.append(f"{tag}: expanded sections "
                                f"{len(rec['sections'])} != golden {want}")
            # blocks
            gb = gl["blocks"]
            if len(rec["blockSections"]) != gb["sections_inside"]:
                problems.append(f"{tag}: block sections "
                                f"{len(rec['blockSections'])} != golden "
                                f"{gb['sections_inside']}")
            gk = gb["references_inside_by_kind"]
            mine = {"XRefInternal": 0, "XRefExternal": 0, "DefinitionRef": 0}
            for kind2, _, _, _ in rec["blockRefs"]:
                mine[{"internal": "XRefInternal", "external": "XRefExternal",
                      "defref": "DefinitionRef"}[kind2]] += 1
            if mine != gk:
                problems.append(f"{tag}: block refs {mine} != golden {gk}")
            # quoted set-aside, where the golden record carries it
            q = gl.get("quoted_set_aside")
            if q:
                if len(rec["quotedSections"]) != q["section_elements"]:
                    problems.append(
                        f"{tag}: quoted sections "
                        f"{len(rec['quotedSections'])} != golden "
                        f"{q['section_elements']}")
                qmine = {"XRefInternal": 0, "XRefExternal": 0,
                         "DefinitionRef": 0}
                for kind2, _, _, _ in rec["quotedRefs"]:
                    qmine[{"internal": "XRefInternal",
                           "external": "XRefExternal",
                           "defref": "DefinitionRef"}[kind2]] += 1
                if qmine != q["references_by_kind"]:
                    problems.append(f"{tag}: quoted refs {qmine} != "
                                    f"golden {q['references_by_kind']}")
            # in-force references
            gr = gl["references_in_force_by_kind"]
            if len(rec["internalRefs"]) + len(rec["tableRefs"]) != gr["XRefInternal"]:
                problems.append(f"{tag}: in-force internal refs "
                                f"{len(rec['internalRefs'])}+"
                                f"{len(rec['tableRefs'])} != golden "
                                f"{gr['XRefInternal']}")
            if len(rec["externalRefs"]) != gr["XRefExternal"]:
                problems.append(f"{tag}: external refs "
                                f"{len(rec['externalRefs'])} != golden "
                                f"{gr['XRefExternal']}")
            if len(rec["defRefs"]) != gr["DefinitionRef"]:
                problems.append(f"{tag}: defrefs "
                                f"{len(rec['defRefs'])} != golden "
                                f"{gr['DefinitionRef']}")
            # combined labels
            for entry in gl["in_force"]["combined_or_ranged_labels"]:
                lab = entry.get("label") if isinstance(entry, dict) else entry
                cons = entry.get("constituents") if isinstance(entry, dict) else None
                mine2 = expand_label(lab)
                if mine2 is None:
                    mine2 = [lab]  # non-enumerable: one literal
                if cons is not None and mine2 != cons:
                    problems.append(f"{tag}: label {lab!r} expands to "
                                    f"{mine2} != golden {cons}")
            # internal faults
            gf = gl["internal_faults"]
            want_faults = []
            for flt in gf["faults"]:
                if isinstance(flt, dict):
                    site = (flt.get("site") or
                            f"{flt.get('site_context')}:"
                            f"{flt.get('site_section_label')}")
                    want_faults.append((site, flt.get("text") or
                                        flt.get("target")))
                else:
                    want_faults.append(tuple(flt))
            got_faults = faults.get((group, ch), [])
            tbl = table_unres.get((group, ch), [])
            for wf in want_faults:
                if wf in got_faults:
                    continue
                if wf in tbl:
                    moved.append(f"{tag}: golden fault {wf} is now in "
                                 f"the table class")
                else:
                    problems.append(f"{tag}: golden fault {wf} missing "
                                    f"from faults-internal.csv")
            for gf2 in got_faults:
                if gf2 not in want_faults:
                    problems.append(f"{tag}: fault {gf2} in the CSV but "
                                    f"not in the golden list")
    # the EI verdict
    ei = [r for r in block_refs.get(("en-acts", "E-5.6"), [])
          if r["site"] == "sch8:226" and r["target"] == "224"
          and r["kind"] == "internal"]
    if not ei:
        problems.append("E-5.6 sch8:226 -> 224 is not recorded as a "
                        "block reference")
    if ("en-acts", "E-5.6") in faults and \
            ("sch8:226", "224") in faults[("en-acts", "E-5.6")]:
        problems.append("E-5.6 sch8:226 -> 224 is still a host fault")
    # cross-instrument expectations and tombstones, where the
    # golden record carries them
    cross_csv = {}
    with open(os.path.join(ROOT, "results", "cross-refs.csv"),
              encoding="utf-8") as f:
        for row in csv.DictReader(f):
            cross_csv.setdefault((row["group"], row["chapter"]),
                                 []).append((row["site"], row["target"],
                                             row["named_instrument"],
                                             row["outcome"]))
    for ch, inst in golden["instruments"].items():
        for lang, gl in inst["languages"].items():
            srcf = gl["source_file"]
            kind = "regs" if "regulations" in srcf or \
                "reglements" in srcf else "acts"
            group = f"{lang}-{kind}"
            rec = idx.get((group, ch), {})
            tag = f"{group} {ch}"
            for ce in gl.get("cross_refs_expected", []):
                want = (ce["site"], ce["target"],
                        ce["named_instrument"], ce["outcome"])
                if want not in cross_csv.get((group, ch), []):
                    problems.append(f"{tag}: expected cross-reference "
                                    f"{want} not in cross-refs.csv")
            tb = gl.get("tombstones")
            if tb:
                got = sum(1 for s in rec.get("sections", [])
                          if s.get("t"))
                if got != tb["count"]:
                    problems.append(f"{tag}: tombstones {got} != "
                                    f"golden {tb['count']}")
    # special case: E-5.6 s. 58 defines its term in its own text
    for grp, term in (("en-acts", "insured participant"),
                      ("fr-acts", "participant")):
        rec = idx.get((grp, "E-5.6"), {})
        if term not in rec.get("defs", []):
            problems.append(f"E-5.6 {grp}: s. 58 term {term!r} is "
                            f"missing from the definition list")
        for site, tgt in faults_def.get((grp, "E-5.6"), []):
            if tgt == term:
                problems.append(f"E-5.6 {grp}: definition fault at "
                                f"{site} still names {term!r}")

    for m in moved:
        print("MOVED:", m)
    if problems:
        print(f"GOLDEN CHECK FAILED: {len(problems)} problem(s)")
        for p in problems:
            print(" -", p)
        return 1
    print("GOLDEN CHECK PASSED: every golden expectation reproduced "
          f"({len(moved)} fault(s) moved to the table class, listed "
          "above)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
