# Proposal: register Kamloops, B.C. municipal rules

Status: proposed, awaiting approval. Nothing in this file registers a task, creates a claim or grants a receipt.

## Problem

No B.C. municipality other than Vancouver has municipal rule tasks. Kamloops has no entry in the site task data (`data/building.json` in lean-canadian-law-site), in docs/claim-catalog.json or in docs/regional-sources.json. Contributors cannot claim Kamloops work, because the claim gate only routes registered tasks. Kamloops also differs from Vancouver in a way the model should show. The B.C. Building Code applies directly, and the City has no charter code of its own. A Kamloops task tests the "separate local authority" part of the `bc-building-code-2024` brief for an ordinary B.C. municipality.

## Proposed shape

Follow the Calgary pattern: one building authority task at layer 2, then one land use task at layer 3 that depends on it.

| ID | Layer | Source | Requires |
| --- | --- | --- | --- |
| `kam-building-regulations-11-84` | 2 | City of Kamloops Building Regulations Bylaw No. 11-84, 2025 | the two NBC tasks, `bc-building-code-2024` |
| `kam-zoning-55` | 3 | City of Kamloops Zoning Bylaw No. 55 (consolidated) | the above, plus `kam-building-regulations-11-84` |

Source facts, as checked on Dec 23, 2026. Each Text review must confirm them against the City's own consolidation:

- Zoning Bylaw No. 55 had first and second readings on Aug 31, 2021 and a public hearing and third reading on Sep 28, 2021. It received Ministry of Transportation and Infrastructure approval on Oct 19, 2021 and was adopted on Nov 2, 2021. The City publishes a consolidation divided into Divisions 1 to 12 and a list of amendments at https://kamloops.civicweb.net/filepro/documents/139001/. It has been amended since, including for the 2023 provincial small-scale multi-unit housing legislation.
- Building Regulations Bylaw No. 11-84, 2025 replaces Building Bylaw No. 11-80, 2006. The City states that it took effect on Apr 1, 2025. The adoption date and any later amendments still need to be confirmed from the signed bylaw.

Repository: the owner decides. Two options follow existing practice. The first is a new `lean-kamloops-law`, as Calgary has. The second is a shared `lean-british-columbia-municipal-law`, as Edmonton has with `lean-alberta-municipal-law`. The chosen name goes in docs/regional-sources.json when the repository exists.

Out of scope for this proposal: the Official Community Plan, development permit areas, the business licence and soil bylaws, and any tree bylaw. These can be proposed later, one task each.

Order of work, once approved:

1. The owner registers both tasks in the site repo's `data/building.json` (with `building-cities.json` if a new city entry is needed) and creates or names the repository.
2. docs/claim-catalog.json is regenerated from that site revision. It is not hand-edited, and docs/regional-sources.json gains the repository.
3. Claims stay locked until `bc-building-code-2024` holds its receipts. After that, the normal Text, Rules, Logic and Meaning layers apply, with independent review.

## Worked example

Proposed site entries for `data/building.json`, in the shape of the Calgary entries:

```json
{"id": "kam-building-regulations-11-84", "city": "kamloops", "layer": 2,
 "title": "Kamloops building permit authority",
 "sourceDoc": "City of Kamloops Building Regulations Bylaw No. 11-84, 2025",
 "repo": "<owner's choice>", "holder": null, "state": "untouched",
 "brief": "Verify the current building regulations bylaw and its relationship to the BC Building Code. Confirm adoption, amendments and scope before lifting rules.",
 "scope": "municipal",
 "titleFr": "Autorité des permis de construire à Kamloops",
 "code": "11-84",
 "briefFr": "Vérifier le règlement actuel sur la construction et son lien avec le code du bâtiment de la C.-B. Confirmer l’adoption, les modifications et la portée.",
 "issuerUrl": "https://www.kamloops.ca/"}
{"id": "kam-zoning-55", "city": "kamloops", "layer": 3,
 "title": "Zone rules in Zoning Bylaw No. 55",
 "sourceDoc": "City of Kamloops Zoning Bylaw No. 55",
 "repo": "<owner's choice>", "holder": null, "state": "untouched",
 "brief": "Write the zone, height, and setback rules of Kamloops Zoning Bylaw No. 55 in Lean.",
 "scope": "municipal",
 "titleFr": "Zonage selon le règlement 55",
 "code": "55",
 "briefFr": "Modéliser les zones, les hauteurs et les retraits du règlement 55 à Kamloops.",
 "issuerUrl": "https://kamloops.civicweb.net/filepro/documents/139001/"}
```

The resulting entry in docs/claim-catalog.json after regeneration:

```json
"kam-zoning-55": {
  "draft": "untouched", "holder": null, "missing": false,
  "repo": "<owner's choice>",
  "requires": ["nbc-part9-spatial-separation", "nbc-part3-fire-protection",
               "bc-building-code-2024", "kam-building-regulations-11-84"],
  "review": true
}
```

A first Rules block under `kam-zoning-55` would be sized under docs/block-sizing.md at claim time. One candidate is a single residential zone's density, height and setback table, kept within the 12 section trigger.
