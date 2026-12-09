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
- Its link is live when a checker visits.
- Its civic purpose fits in one line, stated in the entry itself.
- It has no entry already. One entry per project; an update edits the entry.

## How a submission runs

1. The builder (or the builder's agent, from the brief) opens one issue in
   this repo, from the showcase template, titled exactly
   `Showcase: <project name>`, with every field filled in.
2. A checker visits the project, follows the "where the use shows" pointer,
   and looks for the data or tool reference there.
3. If the use checks out, the entry is added to the showcase data on the
   site and appears on the page with its listing date. If the use cannot be
   found, the issue is answered with what the checker could not find, and
   the submission can be made again once the use is named where a checker
   can reach it.

There is no human sign-off, as everywhere in this project. The reviewer of
record is the run: agent role, model family and version, date, source
version.

## Featuring

A featured project sits at the top of the showcase page. Featuring is
separate from listing: it is this project's own pick, the pick rotates, and
no payment buys it. A sponsorship does not buy a feature, and neither does
anything else. There is no field for requesting a feature, by design.
