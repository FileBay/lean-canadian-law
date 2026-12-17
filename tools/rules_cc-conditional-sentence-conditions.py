#!/usr/bin/env python3
"""Generate CaLaw/Rules/CcConditionalSentenceConditions.lean and results/cc-conditional-sentence-conditions-rules.json.

Criminal Code (R.S.C., 1985, c. C-46), Part XXIII, ss. 742.3 and 742.31.
Claim #1488 (split from cc-sentencing-custody per Steward's decision on #1451, Ref #975).
Statement hash: stmt-eaea42af.
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN_OUT = ROOT / "CaLaw" / "Rules" / "CcConditionalSentenceConditions.lean"
JSON_OUT = ROOT / "results" / "cc-conditional-sentence-conditions-rules.json"

SECTION_LABELS = ["742.3", "742.31"]

DEFINITION_IDS = [
    "CC-716-COURT",
    "CC-742-SUPERVISOR",
    "CC-742-OPTIONAL-CONDITIONS",
    "CC-742-CHANGE",
    "CC-2-AG",
    "CC-2-PERSON",
    "CC-2-PO",
    "CC-2-VICTIM",
    "CC-2-WPN",
]

RULES = [
    {
        "id": "CC-742.3-1",
        "provision": "742.3(1)",
        "sectionLabel": "742.3",
        "kind": "duty",
        "actor": "the court",
        "statement": (
            "The court must prescribe, as compulsory conditions of every conditional sentence order, "
            "that the offender: (a) keep the peace and be of good behaviour; (b) appear before the court "
            "when required to do so by the court; (c) report to a supervisor within two working days "
            "(or such longer period as the court directs) after the making of the order, and thereafter "
            "when required by the supervisor and in the manner directed by the supervisor; (d) remain "
            "within the jurisdiction of the court unless written permission to go outside that jurisdiction "
            "is obtained from the court or the supervisor; and (e) notify the court or the supervisor in "
            "advance of any change of name or address, and promptly notify the court or the supervisor of "
            "any change of employment or occupation. Subsections 742.3(1.1) to (1.3) are repealed."
        ),
        "conditions": [
            "The court makes a conditional sentence order."
        ],
        "amounts": [
            ["initial_reporting_working_days", 2]
        ],
        "overrides": [],
        "quote": "The court shall prescribe, as conditions of a conditional sentence order, that the offender do all of the following",
        "defLinks": ["CC-716-COURT", "CC-742-SUPERVISOR"],
    },
    {
        "id": "CC-742.3-2-a",
        "provision": "742.3(2)(a)",
        "sectionLabel": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender abstain from the consumption of drugs except in accordance with a medical prescription, "
            "of alcohol, or of any other intoxicating substance."
        ),
        "conditions": [
            "The court makes a conditional sentence order."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "abstain from the consumption of drugs except in accordance with a medical prescription, of alcohol or of any other intoxicating substance",
        "defLinks": ["CC-716-COURT", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-a.1",
        "provision": "742.3(2)(a.1)",
        "sectionLabel": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender provide, for the purpose of analysis, a sample of a bodily substance prescribed by "
            "regulation on the demand of a peace officer, the supervisor, or a person designated under "
            "subsection 742.3(7) to make a demand, at the place and time and on the day specified by the "
            "person making the demand, if that person has reasonable grounds to suspect that the offender "
            "has breached a condition of the order requiring abstention from drugs, alcohol, or any other "
            "intoxicating substance."
        ),
        "conditions": [
            "The court makes a conditional sentence order.",
            "The person making the demand is a peace officer, the supervisor, or a person designated under subsection 742.3(7).",
            "The person making the demand has reasonable grounds to suspect that the offender has breached an abstention condition of the order."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "provide, for the purpose of analysis, a sample of a bodily substance prescribed by regulation on the demand of a peace officer, the supervisor or someone designated under subsection (7)",
        "defLinks": ["CC-716-COURT", "CC-2-PO", "CC-2-PERSON", "CC-742-SUPERVISOR", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-a.2",
        "provision": "742.3(2)(a.2)",
        "sectionLabel": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender provide, for the purpose of analysis, a sample of a bodily substance prescribed by "
            "regulation at regular intervals specified by the supervisor in a notice in Form 51 served on "
            "the offender, if a condition of the order requires the offender to abstain from the consumption "
            "of drugs, alcohol, or any other intoxicating substance."
        ),
        "conditions": [
            "The court makes a conditional sentence order.",
            "A condition of the order requires the offender to abstain from the consumption of drugs, alcohol, or any other intoxicating substance."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "provide, for the purpose of analysis, a sample of a bodily substance prescribed by regulation at regular intervals that are specified by the supervisor in a notice in Form 51 served on the offender",
        "defLinks": ["CC-716-COURT", "CC-742-SUPERVISOR", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-a.3",
        "provision": "742.3(2)(a.3)",
        "sectionLabel": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender abstain from communicating, directly or indirectly, with any victim, witness, or "
            "other person identified in the order, or from going to any place or geographic area specified "
            "in the order, except in accordance with any specified conditions that the justice (French: "
            "le tribunal, the court) considers necessary."
        ),
        "conditions": [
            "The court makes a conditional sentence order."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "abstain from communicating, directly or indirectly, with any victim, witness or other person identified in the order or from going to any place or geographic area specified in the order",
        "defLinks": ["CC-716-COURT", "CC-2-VICTIM", "CC-2-PERSON", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-b",
        "provision": "742.3(2)(b)",
        "sectionLabel": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender abstain from owning, possessing, or carrying a weapon."
        ),
        "conditions": [
            "The court makes a conditional sentence order."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "abstain from owning, possessing or carrying a weapon",
        "defLinks": ["CC-716-COURT", "CC-2-WPN", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-c",
        "provision": "742.3(2)(c)",
        "sectionLabel": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender provide for the support or care of dependants (French: prendre soin des personnes "
            "à sa charge et de subvenir à leurs besoins, expressed conjunctively)."
        ),
        "conditions": [
            "The court makes a conditional sentence order."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "provide for the support or care of dependants",
        "defLinks": ["CC-716-COURT", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-d",
        "provision": "742.3(2)(d)",
        "sectionLabel": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender perform up to 240 hours of community service over a period not exceeding 18 months."
        ),
        "conditions": [
            "The court makes a conditional sentence order."
        ],
        "amounts": [
            ["max_community_service_hours", 240],
            ["max_community_service_months", 18]
        ],
        "overrides": [],
        "quote": "perform up to 240 hours of community service over a period not exceeding eighteen months",
        "defLinks": ["CC-716-COURT", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-e",
        "provision": "742.3(2)(e)",
        "sectionLabel": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender attend a treatment program approved by the province."
        ),
        "conditions": [
            "The court makes a conditional sentence order.",
            "The treatment program is approved by the province."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "attend a treatment program approved by the province",
        "defLinks": ["CC-716-COURT", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-f",
        "provision": "742.3(2)(f)",
        "sectionLabel": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender comply with such other reasonable conditions as the court considers desirable, "
            "subject to any regulations made under subsection 738(2), for securing the good conduct of "
            "the offender and for preventing a repetition by the offender of the same offence or the "
            "commission of other offences."
        ),
        "conditions": [
            "The court makes a conditional sentence order.",
            "The court considers the reasonable conditions desirable for securing the offender's good conduct and preventing repetition of the same offence or commission of other offences."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "subjectTo",
                "target": "738(2)",
                "targetEncoded": False,
                "words": "subject to any regulations made under subsection 738(2)",
                "note": "Residual optional conditions under s. 742.3(2)(f) are subject to any regulations made under s. 738(2)."
            }
        ],
        "quote": "comply with such other reasonable conditions as the court considers desirable, subject to any regulations made under subsection 738(2)",
        "defLinks": ["CC-716-COURT", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-3",
        "provision": "742.3(3)",
        "sectionLabel": "742.3",
        "kind": "duty",
        "actor": "the court",
        "statement": (
            "A court that makes an order under section 742.3 must: (a) cause a copy of the order to be "
            "given to the offender and, on request, to the victim; (b) explain the substance of "
            "subsection 742.3(1) and sections 742.4 and 742.6 to the offender; (c) cause an explanation "
            "to be given to the offender of the procedure for applying under section 742.4 for a change "
            "to the optional conditions; and (d) take reasonable measures to ensure that the offender "
            "understands the order and the explanations."
        ),
        "conditions": [
            "The court makes an order under section 742.3."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "A court that makes an order under this section shall",
        "defLinks": ["CC-716-COURT", "CC-2-VICTIM", "CC-742-CHANGE", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-4",
        "provision": "742.3(4)",
        "sectionLabel": "742.3",
        "kind": "saving",
        "actor": "the court",
        "statement": (
            "For greater certainty, a failure to comply with the court's delivery and explanation "
            "obligations in subsection 742.3(3) does not affect the validity of the conditional sentence order."
        ),
        "conditions": [
            "There is a failure to comply with subsection 742.3(3)."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "exception",
                "target": "742.3(3)",
                "targetEncoded": True,
                "words": "For greater certainty, a failure to comply with subsection (3) does not affect the validity of the order",
                "note": "Non-compliance with s. 742.3(3) does not invalidate the conditional sentence order."
            }
        ],
        "quote": "For greater certainty, a failure to comply with subsection (3) does not affect the validity of the order.",
        "defLinks": [],
    },
    {
        "id": "CC-742.3-5",
        "provision": "742.3(5)",
        "sectionLabel": "742.3",
        "kind": "duty",
        "actor": "the supervisor and any person taking samples under paragraph 742.3(6)(a)",
        "statement": (
            "The notice in Form 51 referred to in paragraph 742.3(2)(a.2) must specify the places, times, "
            "and days on which the offender must provide samples of a bodily substance. The first sample "
            "may not be taken earlier than 24 hours after the offender is served with the notice, and "
            "subsequent samples must be taken at regular intervals of at least seven days."
        ),
        "conditions": [
            "The supervisor issues a Form 51 notice under paragraph 742.3(2)(a.2)."
        ],
        "amounts": [
            ["first_sample_min_delay_hours", 24],
            ["subsequent_sample_min_interval_days", 7]
        ],
        "overrides": [],
        "quote": "The first sample may not be taken earlier than 24 hours after the offender is served with the notice, and subsequent samples must be taken at regular intervals of at least seven days.",
        "defLinks": ["CC-742-SUPERVISOR"],
    },
    {
        "id": "CC-742.3-6",
        "provision": "742.3(6)",
        "sectionLabel": "742.3",
        "kind": "duty",
        "actor": "the Attorney General of a province or the minister of justice of a territory",
        "statement": (
            "For the purposes of paragraphs 742.3(2)(a.1) and (a.2) and subject to the regulations, the "
            "Attorney General of a province or the minister of justice of a territory must, with respect "
            "to that province or territory: (a) designate persons or classes of persons who may take "
            "samples; (b) designate places or classes of places where samples are to be taken; (c) specify "
            "the manner of taking samples; (d) specify the manner of analyzing samples; (e) specify the "
            "manner of storing, handling, and destroying samples; (f) specify the manner of protecting and "
            "destroying records of analysis results; (g) designate persons or classes of persons who may "
            "destroy samples; and (h) designate persons or classes of persons who may destroy records of "
            "analysis results."
        ),
        "conditions": [
            "Applies for the purposes of paragraphs 742.3(2)(a.1) and (a.2) with respect to the province or territory."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "subjectTo",
                "target": "742.3(10)",
                "targetEncoded": True,
                "words": "subject to the regulations",
                "note": "Provincial/territorial designations and specifications under s. 742.3(6) are subject to Governor in Council regulations under s. 742.3(10)."
            }
        ],
        "quote": "For the purposes of paragraphs (2)(a.1) and (a.2) and subject to the regulations, the Attorney General of a province or the minister of justice of a territory shall",
        "defLinks": ["CC-2-AG", "CC-2-PERSON"],
    },
    {
        "id": "CC-742.3-7",
        "provision": "742.3(7)",
        "sectionLabel": "742.3",
        "kind": "power",
        "actor": "the Attorney General of a province or the minister of justice of a territory",
        "statement": (
            "For the purpose of paragraph 742.3(2)(a.1) and subject to the regulations, the Attorney "
            "General of a province or the minister of justice of a territory may, with respect to that "
            "province or territory, designate persons or classes of persons to make a demand for a sample "
            "of a bodily substance."
        ),
        "conditions": [
            "Applies for the purpose of paragraph 742.3(2)(a.1) with respect to the province or territory."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "subjectTo",
                "target": "742.3(10)",
                "targetEncoded": True,
                "words": "subject to the regulations",
                "note": "Discretionary demand-maker designations under s. 742.3(7) are subject to Governor in Council regulations under s. 742.3(10)."
            }
        ],
        "quote": "may, with respect to the province or territory, designate persons or classes of persons to make a demand for a sample of a bodily substance",
        "defLinks": ["CC-2-AG", "CC-2-PERSON"],
    },
    {
        "id": "CC-742.3-8",
        "provision": "742.3(8)",
        "sectionLabel": "742.3",
        "kind": "prohibition",
        "actor": "any person",
        "statement": (
            "Samples of bodily substances referred to in paragraphs 742.3(2)(a.1) and (a.2) may not be "
            "taken, analyzed, stored, handled, or destroyed, and records of the results of the analysis "
            "of those samples may not be protected or destroyed, except in accordance with the designations "
            "and specifications made under subsection 742.3(6)."
        ),
        "conditions": [
            "The bodily substance sample or analysis result record arises under paragraph 742.3(2)(a.1) or (a.2)."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "subjectTo",
                "target": "742.3(6)",
                "targetEncoded": True,
                "words": "except in accordance with the designations and specifications made under subsection (6)",
                "note": "Handling of bodily substance samples and analysis result records must conform to s. 742.3(6) designations and specifications."
            }
        ],
        "quote": "may not be taken, analyzed, stored, handled or destroyed, and the records of the results of the analysis of the samples may not be protected or destroyed, except in accordance with the designations and specifications made under subsection (6)",
        "defLinks": [],
    },
    {
        "id": "CC-742.3-9",
        "provision": "742.3(9)",
        "sectionLabel": "742.3",
        "kind": "duty",
        "actor": "the Attorney General of a province or the minister of justice of a territory, or an authorized person",
        "statement": (
            "The Attorney General of a province or the minister of justice of a territory, or a person "
            "authorized by either of them, must cause all samples of bodily substances provided under a "
            "conditional sentence order to be destroyed within the periods prescribed by regulation, "
            "unless the samples are reasonably expected to be used as evidence in proceedings under "
            "section 742.6."
        ),
        "conditions": [
            "A sample of a bodily substance has been provided under a conditional sentence order.",
            "The sample is not reasonably expected to be used as evidence in proceedings under section 742.6."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "shall cause all samples of bodily substances provided under a conditional sentence order to be destroyed within the periods prescribed by regulation, unless the samples are reasonably expected to be used as evidence in proceedings under section 742.6",
        "defLinks": ["CC-2-AG", "CC-2-PERSON"],
    },
    {
        "id": "CC-742.3-10",
        "provision": "742.3(10)",
        "sectionLabel": "742.3",
        "kind": "power",
        "actor": "the Governor in Council",
        "statement": (
            "The Governor in Council may make regulations: (a) prescribing bodily substances for the "
            "purposes of paragraphs 742.3(2)(a.1) and (a.2); (b) respecting the designations and "
            "specifications referred to in subsections 742.3(6) and (7); (c) prescribing the periods "
            "within which samples of bodily substances are to be destroyed under subsection 742.3(9); "
            "and (d) respecting any other matters relating to the samples of bodily substances."
        ),
        "conditions": [],
        "amounts": [],
        "overrides": [],
        "quote": "The Governor in Council may make regulations",
        "defLinks": [],
    },
    {
        "id": "CC-742.31-1",
        "provision": "742.31(1)",
        "sectionLabel": "742.31",
        "kind": "prohibition",
        "actor": "any person",
        "statement": (
            "No person may use a bodily substance provided under a conditional sentence order except for "
            "the purpose of determining whether an offender is complying with a condition of the order "
            "that they abstain from the consumption of drugs, alcohol, or any other intoxicating substance."
        ),
        "conditions": [
            "A bodily substance was provided under a conditional sentence order."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "No person shall use a bodily substance provided under a conditional sentence order except for the purpose of determining whether an offender is complying with a condition of the order",
        "defLinks": ["CC-2-PERSON"],
    },
    {
        "id": "CC-742.31-2",
        "provision": "742.31(2)",
        "sectionLabel": "742.31",
        "kind": "prohibition",
        "actor": "any person",
        "statement": (
            "Subject to subsection 742.31(3), no person may use, disclose, or allow the disclosure of "
            "the results of the analysis of a bodily substance provided under a conditional sentence order."
        ),
        "conditions": [
            "The results are from the analysis of a bodily substance provided under a conditional sentence order."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "subjectTo",
                "target": "742.31(3)",
                "targetEncoded": True,
                "words": "Subject to subsection (3)",
                "note": "Prohibition on use or disclosure of analysis results is subject to the statutory exceptions in s. 742.31(3)."
            }
        ],
        "quote": "Subject to subsection (3), no person shall use, disclose or allow the disclosure of the results of the analysis of a bodily substance provided under a conditional sentence order.",
        "defLinks": ["CC-2-PERSON"],
    },
    {
        "id": "CC-742.31-3",
        "provision": "742.31(3)",
        "sectionLabel": "742.31",
        "kind": "permission",
        "actor": "any person",
        "statement": (
            "The results of the analysis of a bodily substance provided under a conditional sentence order "
            "may be disclosed to the offender to whom they relate, and may also be used or disclosed in "
            "the course of proceedings under section 742.6 or, if the results are made anonymous, for "
            "statistical or other research purposes."
        ),
        "conditions": [
            "Disclosure is to the offender to whom the results relate, or use/disclosure is in the course of proceedings under section 742.6, or the results are made anonymous and used/disclosed for statistical or other research purposes."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "exception",
                "target": "742.31(2)",
                "targetEncoded": True,
                "words": "Exception",
                "note": "Permits offender disclosure, use or disclosure in s. 742.6 proceedings, and anonymized research/statistical use or disclosure."
            }
        ],
        "quote": "The results of the analysis of a bodily substance provided under a conditional sentence order may be disclosed to the offender to whom they relate, and may also be used or disclosed in the course of proceedings under section 742.6 or, if the results are made anonymous, for statistical or other research purposes.",
        "defLinks": [],
    },
    {
        "id": "CC-742.31-4",
        "provision": "742.31(4)",
        "sectionLabel": "742.31",
        "kind": "penalty",
        "actor": "every person who contravenes subsection 742.31(1) or (2)",
        "statement": (
            "Every person who contravenes subsection 742.31(1) or (2) is guilty of an offence punishable "
            "on summary conviction."
        ),
        "conditions": [
            "The person contravenes subsection 742.31(1) or subsection 742.31(2)."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "Every person who contravenes subsection (1) or (2) is guilty of an offence punishable on summary conviction.",
        "defLinks": ["CC-2-PERSON"],
    },
]


def lean_name(rule_id: str) -> str:
    return "rule_" + rule_id.replace("-", "_").replace(".", "p")


def lean_str(s: str) -> str:
    return json.dumps(s, ensure_ascii=False)


def lean_str_list(items: list[str]) -> str:
    if not items:
        return "[]"
    return "[" + ", ".join(lean_str(x) for x in items) + "]"


def lean_amounts(items: list[list]) -> str:
    if not items:
        return "[]"
    return "[" + ", ".join(f"({lean_str(k)}, Amount.ofInt {v})" for k, v in items) + "]"


def lean_overrides(items: list[dict]) -> str:
    if not items:
        return "[]"
    parts = []
    for ov in items:
        parts.append(
            "{ "
            f"kind := .{ov['kind']}, "
            f"target := {lean_str(ov['target'])}, "
            f"targetEncoded := {'true' if ov['targetEncoded'] else 'false'}, "
            f"words := {lean_str(ov['words'])}, "
            f"note := {lean_str(ov['note'])} "
            "}"
        )
    return "[" + ", ".join(parts) + "]"


def build_lean() -> str:
    lines = [
        "-- Generated by tools/rules_cc-conditional-sentence-conditions.py. Do not edit by hand.",
        "-- Criminal Code Part XXIII, ss. 742.3 and 742.31. Claim #1488 (Ref #1451, Ref #975), statement hash stmt-eaea42af.",
        "import CaLaw.Rules",
        "",
        "set_option maxRecDepth 16384",
        "",
        "namespace CaLaw.Rules.CcConditionalSentenceConditions",
        "open CaLaw.Rules",
        "",
    ]

    rule_names = []
    for r in RULES:
        name = lean_name(r["id"])
        rule_names.append(name)
        lines.append(f"def {name} : Rule :=")
        lines.append(f"  {{ id := {lean_str(r['id'])},")
        lines.append(f"    provision := {lean_str(r['provision'])},")
        lines.append(f"    sectionLabel := {lean_str(r['sectionLabel'])},")
        lines.append(f"    kind := .{r['kind']},")
        lines.append(f"    actor := {lean_str(r['actor'])},")
        lines.append(f"    statement := {lean_str(r['statement'])},")
        lines.append(f"    conditions := {lean_str_list(r['conditions'])},")
        lines.append(f"    amounts := {lean_amounts(r['amounts'])},")
        lines.append(f"    overrides := {lean_overrides(r['overrides'])},")
        lines.append(f"    quote := {lean_str(r['quote'])},")
        lines.append(f"    defLinks := {lean_str_list(r['defLinks'])} }}")
        lines.append("")

    lines.append(f"def sectionLabels : List String := {lean_str_list(SECTION_LABELS)}")
    lines.append(f"def definitionIds : List String := {lean_str_list(DEFINITION_IDS)}")
    lines.append(f"def rules : List Rule := [{', '.join(rule_names)}]")
    lines.append("")
    lines.append("theorem ids_unique : idsUnique rules = true := by decide")
    lines.append("theorem sections_exist : sectionsExist sectionLabels rules = true := by decide")
    lines.append("theorem provisions_match_sections : provisionsMatchSections rules = true := by decide")
    lines.append("theorem quotes_present : quotesPresent rules = true := by decide")
    lines.append("theorem overrides_resolve : overridesResolve rules = true := by decide")
    lines.append("theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide")
    lines.append("")
    lines.append("theorem court_obligations_failure_preserves_validity :")
    lines.append('  edgeExists rules "CC-742.3-4" "742.3(3)" .exception = true := by decide')
    lines.append("")
    lines.append("theorem analysis_results_prohibition_and_exception_paired :")
    lines.append('  edgeExists rules "CC-742.31-2" "742.31(3)" .subjectTo = true ∧')
    lines.append('  edgeExists rules "CC-742.31-3" "742.31(2)" .exception = true := by decide')
    lines.append("")
    lines.append("theorem sample_handling_subject_to_designations_and_regulations :")
    lines.append('  edgeExists rules "CC-742.3-6" "742.3(10)" .subjectTo = true ∧')
    lines.append('  edgeExists rules "CC-742.3-7" "742.3(10)" .subjectTo = true ∧')
    lines.append('  edgeExists rules "CC-742.3-8" "742.3(6)" .subjectTo = true := by decide')
    lines.append("")
    lines.append("theorem residual_conditions_subject_to_738_2 :")
    lines.append('  edgeExists rules "CC-742.3-2-f" "738(2)" .subjectTo = true := by decide')
    lines.append("")
    lines.append("end CaLaw.Rules.CcConditionalSentenceConditions")
    lines.append("")
    return "\n".join(lines)


def main() -> None:
    LEAN_OUT.write_text(build_lean(), encoding="utf-8", newline="\n")
    JSON_OUT.parent.mkdir(parents=True, exist_ok=True)
    JSON_OUT.write_text(
        json.dumps(
            {
                "block": "cc-conditional-sentence-conditions",
                "statute": "C-46",
                "scope": "Part XXIII: ss. 742.3 and 742.31",
                "claimIssue": 1488,
                "statementHash": "stmt-eaea42af",
                "rules": RULES,
            },
            indent=2,
            ensure_ascii=False,
        )
        + "\n",
        encoding="utf-8",
        newline="\n",
    )
    print(f"Wrote {LEAN_OUT} ({len(RULES)} rules) and {JSON_OUT}")


if __name__ == "__main__":
    main()
