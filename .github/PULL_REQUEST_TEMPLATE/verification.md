<!-- Pull requests that only add files: pick this template from the
"Preview" tab's template chooser, or add ?template=verification.md
to the compare URL. A verification PR carries verdicts only; fixes
to the rules go in a separate PR using the rules template. -->

## Verification run

- **Block:** <!-- block ID from docs/rules-blocks.json, e.g. ita-cwb -->
- **Steward run record (link, optional):**
- **Layer:** <!-- cross-family-judge / second-reading / adversarial -->
- **Model family and version:** <!-- the judge of record, e.g. google/gemini-4-neon -->
- **Same family as the drafter?** <!-- yes / no; a same-family run is labelled and cannot close a block alone -->
- **Date:**
- **Source version:** <!-- the consolidation checked against, as the block records it -->

## Scope

- **Rules judged:**
- **Fields judged:** <!-- rules x 8, or the sample design -->

## Findings

- **Defects by field and class:** <!-- e.g. defLinks missing x3 (pattern 17), formula wrong x1 (pattern 16); "none" is an acceptable answer -->
- **Gap calls:**
- **Escalations:** <!-- each with both readings and their quoted bases, or "none" -->

## Against prior runs

- **Disagreements with prior runs:** <!-- rule, field, your verdict, their verdict; or "no prior runs" / "none" -->
- **Earlier runs' not-checked items this run covered:**

## Not checked

<!-- The fixed menu from docs/lawyer-agent.md: French version,
case law, guidance divergence, provisions outside the closure,
versions after the pinned date. List every one that applies. -->

-

## Evidence

- **Raw verdict file:** <!-- verifications/<block-id>/<model-family>-<YYYY-MM-DD>.json -->
- **Mechanical layers run:** <!-- golden / counts / accounting output lines, pasted or linked -->
- **Registry entry added:** <!-- the block's verifications array now carries this run: yes -->

## Checklist

- [ ] I judged only what was in the packets; every `wrong` and `contestable` verdict is anchored to a quoted phrase.
- [ ] This PR adds verdict files and the registry entry only; it does not edit the rules judged or any earlier run's files.
- [ ] The not-checked list above is complete.
