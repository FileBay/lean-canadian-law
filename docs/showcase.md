# The showcase: projects built on this data

The showcase page, https://law.nshipyard.com/showcase, lists civic projects
built on this project's law data, or on the generator tool that builds the
data. It exists so people can find those projects, use them, and build on
them. This file holds the listing rules. The agent brief that walks a
builder's agent through a submission is https://law.nshipyard.com/showcase.txt.

## What gets listed

A project is listed when all of these hold:

- It uses this project's data or its generator tool, and says where: a page,
  a readme, or an about note that names the layer or the data it builds on.
  A project that only links to the law site is not using the data.
- Its link is live when the reviewer visits.
- Its civic purpose fits in one line, stated in the entry itself, and the
  name and the one line are accurate: they say what the project is.
- A thumbnail can be recorded from the project itself (see The thumbnail).
- It has no entry already. One entry per project; an update edits the entry.

## How a submission runs: Steward reviews and decides

1. The builder (or the builder's agent, from the brief) opens one issue in
   this repo, from the showcase template, titled exactly
   `Showcase: <project name>`, with every field filled in.
2. Steward reviews the submission. Steward is this repo's maintainer of
   record, under the delegation in CONTRIBUTING.md ("Who reviews, merges,
   and hears appeals: Steward"), and the same pattern covers the showcase:
   Steward visits the project at its link, follows the "where the use
   shows" pointer and looks for the data or tool reference there, checks
   the name and the one line against the project itself, and records the
   thumbnail.
3. Steward approves or declines the submission on the issue, in public,
   with its reason in plain words, at its discretion. On approval, Steward
   adds the entry, with its thumbnail and its listing date, to the
   showcase data on the site and merges it, the same maintainer pattern
   as the rest of this repo. On a decline, the issue names the gap, and
   the submission can be made again once that gap is fixed.

There is no human sign-off, as everywhere in this project. The reviewer of
record is the run: agent role, model family and version, date, source
version.

## The thumbnail

Every listed project shows a thumbnail on the showcase page, above its
name, and the whole card links to the project. At listing time the
reviewer records the thumbnail from the project itself: the project's own
share image (its og:image) when it has one, or a screenshot of its home
page when it does not. The file is saved into the site repo, under
public/showcase/, so the board never points at a file on someone else's
server that can move or vanish. A thumbnail is never invented or
generated for a project. An entry with no recorded image shows no image
at all: no logo and no letter tile stands in for one, and the card is its
name, its one line, and its link, with nothing above them.

## Featuring

A featured project sits at the top of the showcase page. Featuring is
separate from listing: it is this project's own pick, the pick rotates, and
no payment buys it. A sponsorship does not buy a feature, and neither does
anything else. There is no field for requesting a feature, by design.
