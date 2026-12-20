# Bilingual pins for rules awaiting semantic verification

[The source index](../results/meaning-pins.json) maps the 7,719 rules outside
[verified coverage](../semantic/coverage.json) across 120 blocks to 1,323
bilingual spans. Every cited section or schedule has both language hashes.
A pin identifies the source text. A rule still needs an interpretation,
a proof at a declared scope and an independently verified verdict.

## Reproduce

Run `python3 tools/meaning_pins.py --check` from the repository with Python
3.10+ and lxml installed. Omit `--check` to refresh the index. This streams
the English and French XML at the [project pin](source-commit.txt) and
checks whole-file SHA-256 values against [the snapshot evidence](../results/lift-history.json).
It keeps XML in memory and does not require a local Justice checkout.

Look up `blocks[block_id][rule_id]` to get the source ID. The corresponding
`pins[source_id]` holds English and French SHA-256 digests of the full XML
text span, using [the provider's](../tools/semantics/source_provider.py)
whitespace normalization and first matching section label. Rule IDs are
scoped by block. Duplicate section labels use provider order, so a pin
alone does not resolve an ambiguous citation.

The index also selects the actual Income Tax Regulations for the ITR rows,
the parent Act for the five section 2 definitions in reporting block A,
and SOR/2002-184 for the remaining reporting rows. Excise Tax Act Schedule
VIII uses the whole schedule, while Schedule IX uses the bilingual part
heading to select each XML group. These additional selectors use the same
text and digest functions as ordinary sections. The index does not change
the provider or assert that its standard Act lookup accepts these selectors.

## Quote checks

The default quote language is English. The two French re-election rules
are recorded in `frenchQuotes`. The following categories are disjoint.

| Comparison against the cited span | Rules |
|---|---:|
| Exact substring after provider whitespace normalization | 6,210 |
| Match only after removing whitespace, listed in `spacingOnly` | 1,458 |
| Further case or apostrophe normalization needed, listed in `typography` | 46 |
| Still unmatched, listed in `quoteReview` | 5 |
| Missing bilingual source, listed in `unmapped` | 0 |

The relaxed checks flag candidates for inspection. They never modify a
source digest. The five outstanding quotes concern remediation agreements, EI enforcement
and international income tax. The [quotation review](meaning-quote-review.md)
records exact bilingual alternatives and five CPP rate corrections.
Inspect each cited text and the rule generator before relying on the quote.
