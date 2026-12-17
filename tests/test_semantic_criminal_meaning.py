"""Keep the Criminal Code examples, bindings and encoded records in sync."""
import json
from pathlib import Path
import unittest

from tools.semantic_coverage import inventory


class CriminalMeaning(unittest.TestCase):
    def test_all_criminal_blocks(self):
        targets = json.loads(Path("semantic/targets.json").read_text())
        blocks = {block: ids for block, (act, ids) in inventory().items()
                  if act == "Criminal Code (C-46)"}
        self.assertTrue(blocks)
        for block, ids in blocks.items():
            actual = {t["rule"] for t in targets.values()
                      if t["block"] == block and t["rule"] is not None}
            with self.subTest(block=block):
                self.assertSetEqual(ids, actual)

    def test_complete_blocks_and_boundary_cases(self):
        targets = json.loads(Path("semantic/targets.json").read_text())
        bindings = json.loads(Path("semantic/bindings.json").read_text())
        cases = {}
        for group in Path("tests/CriminalMeaningCases.lean").read_text().split("\n-- ")[1:]:
            key, *checks = group.strip().splitlines()
            self.assertNotIn(key, cases)
            cases[key] = checks
        seen = set()
        for binding in bindings:
            if not binding["lean_module"].endswith("Meaning"):
                continue
            key = binding["semantic_id"]
            target = targets[key]
            record = (target["block"], target["rule"])
            self.assertNotIn(record, seen)
            seen.add(record)
            evaluator = binding["reference_representation"]["target"].removesuffix(" x = true")
            calls = cases.pop(key)
            self.assertEqual(len(calls), 2)
            for call, result in zip(calls, ("true", "false")):
                self.assertTrue(call.startswith("#guard " + evaluator + " "))
                self.assertTrue(call.endswith(" == " + result))
        self.assertFalse(cases)
        existing = {"pilot-cc", "cc-parties-defences", "cc-foundations-general",
                    "cc-extraterritorial-jurisdiction", "cc-homicide-causation"}
        expected = {(block, rule) for block, (act, rules) in inventory().items()
                    if act.startswith("Criminal") and block not in existing
                    and block != "cc-extraordinary-remedies-entry" for rule in rules}
        self.assertSetEqual(seen, expected)
