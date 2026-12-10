#!/usr/bin/env python3
"""Resolve the two conflict shapes this project can fix by machine.

Run inside a repo with a merge in progress. The script looks at the
conflicted files only:

- CaLaw.lean: a list of import lines. The resolved file is the union
  of both sides: our side's order first, then any lines that only
  their side has, in their side's order. No line is dropped.
- docs/rules-blocks.json: the block registry. The resolved file is a
  three-way merge, block by block and field by field, using the
  common ancestor. A field that both sides changed in different ways
  stops the script, except "verifications", where the resolved field
  is the union of both sides' entries.

Any conflicted file outside this list stops the script. Any field
the script cannot settle stops the script. In both cases nothing is
written for that file, the file names or the block and field are
printed, and the exit code is 2. A person settles those.

On success the resolved files are staged with git add and the exit
code is 0. The script never commits and never pushes; the caller
(the GitHub Action, or Steward by hand) does that, and the normal
checks still have to pass on the result.
"""

import json
import subprocess
import sys

SAFE_FILES = ("CaLaw.lean", "docs/rules-blocks.json")


def git(*args):
    return subprocess.run(
        ["git", *args], capture_output=True, text=True, check=True
    ).stdout


def stage(num, path):
    """The blob at a merge stage, or None if that stage is absent."""
    try:
        return git("show", f":{num}:{path}")
    except subprocess.CalledProcessError:
        return None


def resolve_imports(path):
    ours, theirs = stage(2, path), stage(3, path)
    if ours is None or theirs is None:
        return None, f"{path}: one side deleted the file; a person must settle it"
    lines = []
    for blob in (ours, theirs):
        for line in blob.splitlines():
            if line.strip() and line not in lines:
                lines.append(line)
    return "\n".join(lines) + "\n", None


def merge_value(base, ours, theirs, where):
    """One three-way field merge. Returns (value, error)."""
    if ours == base:
        return theirs, None
    if theirs == base or ours == theirs:
        return ours, None
    return None, where


def merge_block(block_id, base, ours, theirs):
    if ours == base:
        return theirs, None
    if theirs == base or ours == theirs:
        return ours, None
    if base is None or ours is None or theirs is None:
        return None, f"block {block_id}: added or deleted on both sides in different ways"
    out = {}
    for key in dict.fromkeys([*base, *ours, *theirs]):
        b, o, t = base.get(key), ours.get(key), theirs.get(key)
        if key == "verifications":
            merged = list(o or [])
            for entry in t or []:
                if entry not in merged:
                    merged.append(entry)
            if o == b:
                merged = list(t or [])
            elif t == b:
                merged = list(o or [])
            out[key] = merged
            continue
        value, err = merge_value(b, o, t, f"block {block_id}, field {key}: both sides changed it")
        if err:
            return None, err
        if value is not None or key in ours or key in theirs:
            out[key] = value
    return out, None


def resolve_registry(path):
    blobs = [stage(n, path) for n in (1, 2, 3)]
    if any(b is None for b in blobs):
        return None, f"{path}: the file was added or deleted on one side; a person must settle it"
    try:
        base, ours, theirs = (json.loads(b) for b in blobs)
    except json.JSONDecodeError as e:
        return None, f"{path}: a side is not valid JSON ({e})"
    by_id = lambda doc: {b["id"]: b for b in doc["blocks"]}
    bmap, omap, tmap = by_id(base), by_id(ours), by_id(theirs)
    blocks = []
    for block_id in dict.fromkeys([*omap, *tmap]):
        merged, err = merge_block(
            block_id, bmap.get(block_id), omap.get(block_id), tmap.get(block_id)
        )
        if err:
            return None, err
        if merged is not None:
            blocks.append(merged)
    out = {}
    for key in dict.fromkeys([*base, *ours, *theirs]):
        if key == "blocks":
            out[key] = blocks
            continue
        value, err = merge_value(
            base.get(key), ours.get(key), theirs.get(key),
            f"{path}, field {key}: both sides changed it",
        )
        if err:
            return None, err
        if value is not None:
            out[key] = value
    return json.dumps(out, indent=2, ensure_ascii=False, sort_keys=False) + "\n", None


RESOLVERS = {"CaLaw.lean": resolve_imports, "docs/rules-blocks.json": resolve_registry}


def main():
    conflicted = git("diff", "--name-only", "--diff-filter=U").split()
    if not conflicted:
        print("No conflicted files. Nothing to resolve.")
        return 0
    unsafe = [f for f in conflicted if f not in SAFE_FILES]
    if unsafe:
        print("These conflicts are not on the safe list; a person must settle them:")
        for f in unsafe:
            print(f"  {f}")
        return 2
    for path in conflicted:
        content, err = RESOLVERS[path](path)
        if err:
            print(f"Could not resolve {err}")
            return 2
        with open(path, "w") as fh:
            fh.write(content)
        git("add", path)
        print(f"Resolved {path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
