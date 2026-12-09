# Contributor foundations: options considered

Written Dec 9, 2026, before building. The goal: a contributor can
take one block of the rules layer from ROADMAP.md to a merged pull
request by pasting one prompt into their own AI agent, and two
contributors never encode the same block twice. Each foundation
below lists the options weighed and why the chosen one won. Short
on purpose; the built artefacts carry the detail.

## 1. The paste prompt

Options:

- **A README section telling contributors what to do.** Cheap, and
  what most repos do. Loses: it speaks to a human reader, not to an
  agent that needs an ordered procedure with no gaps. The
  contributor's agent would improvise the missing steps, and the
  house method (draft, separate second reading, golden cases) is
  exactly the part that must not be improvised.
- **One self-contained prompt file, written to the agent.**
  Chosen. A single fenced block a human copies once; everything
  else the agent needs is pointed to inside the repo, in the order
  it needs it. The prompt is versioned with the repo, so it cannot
  drift away from the method it describes.
- **A hosted wizard or form that generates the prompt.** Loses:
  new infrastructure to maintain, and the output still has to land
  in the repo to be reviewable. The file in the repo is the source
  of truth either way.

Chosen: one file, docs/contributor-prompt.md, holding a short human
introduction and one copyable prompt. The prompt assumes a cold
agent: no memory of this project, no steps skipped.

## 2. Preventing duplicate work

Options:

- **Registry file only** (a JSON list of blocks and statuses in
  the repo; a claim is a pull request editing it). Loses on the
  race: a claim is invisible until it merges, so two contributors
  can both start the same block and only discover each other at
  merge time, when one of them has already spent the work.
- **GitHub issues only** (a claim is an issue opened before work
  starts). Wins on visibility: the claim exists the moment it is
  opened, and anyone can search it. Loses on durability: the
  canonical "what is done" record then lives in issue state, which
  is easy to leave stale and hard to diff or cite.
- **Hybrid: the issue is the claim, the registry is the record.**
  Chosen. The claim issue is the first outward action, opened
  before any encoding, titled with the stable block ID so a search
  settles "is this taken?" in seconds. The registry file in the
  repo (docs/rules-blocks.json) is the durable record: the landing
  pull request flips its block to done and closes the claim issue
  in the same change. Maintainers mirror fresh claims into the
  registry so the file never lags far behind the issues.

Expiry, decided here: a claim lapses 30 days after it is opened if
no pull request has appeared and no update has been posted on the
claim issue. A lapsed claim is closed by a maintainer (or by the
next contributor asking for it to be closed) and the block returns
to unclaimed. Posting any progress update on the claim issue
restarts the 30 days. The rule is stated in the registry header,
the claim issue template, and the paste prompt, so an agent
encodes it without a human having to police it.

## 3. Block granularity and IDs

Options: per-section blocks (hundreds of units, claims become
noise), per-Act blocks (two units, useless), regime-or-Part blocks
matching ROADMAP.md (about twenty units). Chosen: regime or Part
level, one stable lowercase ID per block (for example ita-cwb),
fixed in the registry and never renamed; a block that later splits
gets new IDs and the old one is marked superseded in its notes,
never reused.

## 4. The rule-shape spec

Options: point contributors at the pilot files alone (the shape is
all there, but spread across a core module, a Python tool, and two
rendered slices), or write the contract down in one document.
Chosen: one document, docs/rule-shape.md, derived from the pilot
as it stands. Where the pilot is silent (a typed formula field,
the two missing rule kinds), the spec says so and names the gap
instead of inventing a convention a contributor would then have to
unlearn.

## 5. Evidence in the pull request

Options: free-text PR descriptions (reviewer has to hunt for the
numbers), or a template with fixed fields. Chosen: a template,
.github/PULL_REQUEST_TEMPLATE/rules.md, with the fields a
maintainer needs to judge the block without re-running it first:
rules count, override edges and how many resolve inside the
block, second-reading corrections count by field, golden case
results, the slice's kernel-check output lines, and the registry
update. The template mirrors what the pilot published about
itself, so the bar is the project's own precedent.

## What was deliberately not built

- No claim bot or GitHub Action to police claims. The hybrid works
  on search and one file edit; automation is worth it only if
  claim volume ever makes the manual mirror a burden.
- No contributor accounts, allowlists, or assignment step. A claim
  issue is open to anyone; the second reading and the kernel, not
  a gatekeeper, are what keep a bad block out.
