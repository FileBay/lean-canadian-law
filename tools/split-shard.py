#!/usr/bin/env python3
"""Split a generated shard file into two at an instrument boundary.
Usage: python3 tools/split-shard.py Gen/en-acts-17.lean
Writes Gen/en-acts-17.lean (first half) and Gen/en-acts-17b.lean
(second half), same header and namespace for both. Used when one
shard exceeds what one Lean process can check in 6 GB: the Income
Tax Act shard (en-acts-17) and en-regs-17 failed even sequentially
at the original packing."""
import sys

def main():
    path = sys.argv[1]
    lines = open(path).read().splitlines()
    hdr_end = lines.index("namespace CaLaw.Gen") + 1
    header = lines[:hdr_end]
    body = [l for l in lines[hdr_end:] if l.strip() != "end CaLaw.Gen"]
    # instrument blocks start at lines starting with "-- instr" markers?
    # Blocks are separated by blank lines and start with a def.
    blocks, cur = [], []
    for l in body:
        if l.startswith("def instr_") and cur and any(x.startswith("theorem") for x in cur):
            blocks.append(cur)
            cur = [l]
        else:
            cur.append(l)
    if cur:
        blocks.append(cur)
    # split blocks into two halves by character volume
    total = sum(len("\n".join(b)) for b in blocks)
    acc, cut = 0, 0
    for i, b in enumerate(blocks):
        acc += len("\n".join(b))
        if acc >= total / 2:
            cut = i + 1
            break
    def render(bl):
        out = list(header) + [""]
        for b in bl:
            out += b + [""]
        out.append("end CaLaw.Gen")
        return "\n".join(out) + "\n"
    open(path, "w").write(render(blocks[:cut]))
    pathb = path.replace(".lean", "b.lean")
    open(pathb, "w").write(render(blocks[cut:]))
    print(f"{path}: {cut} blocks; {pathb}: {len(blocks) - cut} blocks")

if __name__ == "__main__":
    main()
