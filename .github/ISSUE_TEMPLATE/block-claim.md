---
name: Block claim
about: Claim one rules-layer block before encoding it, so nobody duplicates the work
title: "Claim: <block-id>"
labels: ["rules-claim"]
---

<!-- Title format is exact: "Claim: " followed by the block ID
     from docs/rules-blocks.json, for example "Claim: ita-cwb".
     Before opening: check the registry status is "unclaimed"
     AND search open issues for the same title. If a claim is
     already open, the block is taken; pick another block.

     The claim runs 48 hours. Each recorded progress event (a
     commit on the linked work, a rising rules count, a filed
     check) renews it for 48 hours from that event. Fourteen days
     is the hard ceiling, and 48 hours with no progress event
     releases the claim. Post progress as you work, so the record
     shows it. -->

## Block

- Block ID:
- Title (from the registry):
- Scope (provisions, from the registry):

## Plan

- Definition closure estimate (terms the block's provisions use, and where they are defined):
- Agent and setup I am using (which AI agent, local or fork):
- Anything in the block that may need new machinery (application-gate or saving kinds, formulas): if yes, the block waits on a one-page proposal under CONTRIBUTING.md; say so here.
