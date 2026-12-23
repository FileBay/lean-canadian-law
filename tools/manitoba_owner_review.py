"""Owner-authorized, revision-specific Manitoba review receipts.

The owner may waive a separate GitHub approver after two model reviews.
The ordinary claim, sequence, merge and source-path checks still apply.
"""
KEYS = frozenset({
    "mb-pair-a7", "mb-c221", "mb-o8", "mb-4-2021", "mb-73-2010",
    "mb-78-2023", "mb-79-2023", "mb-80-2023", "mb-82-2023",
    "mb-121-2013", "mb-208-2014",
})
OWNER_ID = 812376
MODELS = ("gpt-6.2-astra", "gpt-6.3-astra")


def approved(get, full, pr, key, layer, files, reviews):
    if (full != "richardsondx/lean-manitoba-law" or key not in KEYS
            or layer not in ("text", "rules", "logic", "meaning")
            or pr["user"]["id"] != OWNER_ID
            or (pr.get("merged_by") or {}).get("id") != OWNER_ID
            or len(files) != 1 or files[0]["status"] != "added"
            or files[0]["filename"] != f"contributions/{key}/{layer}."
                + ("md" if layer == "text" else "lean")
            or any(r["state"] == "CHANGES_REQUESTED" for r in reviews)):
        return False
    head = pr["head"]["sha"]
    marker = f"Manitoba owner approval: {layer} {head}"
    comments = get(f"{full}/issues/{pr['number']}/comments?per_page=100", True)
    for comment in comments:
        lines = (comment.get("body") or "").splitlines()
        if ((comment.get("user") or {}).get("id") != OWNER_ID
                or not comment.get("created_at") or not comment.get("updated_at")
                or comment["created_at"] > pr["merged_at"]
                or comment["updated_at"] > pr["merged_at"] or marker not in lines):
            continue
        if not all(any(line.startswith(f"Model review {model}: PASS — ")
                       and len(line.split(" — ", 1)[1].strip()) >= 20
                       for line in lines) for model in MODELS):
            continue
        path = files[0]["filename"]
        def blob(ref):
            return get(f"{full}/contents/{path}?ref={ref}")["sha"]
        if blob(head) == blob(pr["merge_commit_sha"]):
            return True
    return False
