#!/usr/bin/env python3
"""Require one VERIFIED outcome per binding, distinguishing errors from refutations."""

import json
import os
import sys

CHECK_JSON = "semantica-check.json"

REQUIRED = {
    "calaw-cc-13-under-twelve",
    "calaw-cc-7-7-consent-deadline",
    "calaw-cc-19-ignorance",
    "calaw-cc-22-2-consequent-offence",
    "calaw-clc-230-1",
    "calaw-clc-230-1.1",
    "calaw-clc-230-2.2",
    "calaw-clc-230-3",
    "calaw-cwb-122.7-2-single-arithmetic",
    "calaw-oas-7-3-floor",
    "calaw-cc-222-1-homicide",
    "calaw-cc-222-causation",
    "calaw-cc-222-5-pathways",
    "calaw-cc-222-outcome",
    "calaw-cwb-122.7-2-family-arithmetic",
    "calaw-oas-7-2-indexation-floor",
    "calaw-oas-3-3-partial-pension",
    "calaw-oas-7-1-basic-amount",
    "calaw-oas-7-5-age-75-increase",
    "calaw-oas-7.1-1-deferred-full",
    "calaw-oas-7.1-2-deferred-partial",
    "calaw-oas-7.1-3-greatest-amount",
    "calaw-oas-7.1-5-age-75-deferred-full",
    "calaw-oas-7.1-6-age-75-deferred-partial",
    "calaw-cc-222-6-changes",
    "calaw-cwb-122.7-3a",
    "calaw-cwb-122.7-3b",
    "calaw-cwb-122.7-3c",
    "calaw-cwb-122.7-1.3a",
    "calaw-cwb-122.7-1.3b",
    "calaw-cwb-122.72-1",
    "calaw-cwb-d-eind",
    "calaw-cwb-122.72-2",
    "calaw-cwb-122.72-3a",
    "calaw-cwb-122.72-3b",
    "calaw-cwb-122.72-4",
    "calaw-cwb-122.72-5",
    "calaw-cwb-122.72-6",
    "calaw-cwb-122.72-7",
    "calaw-cwb-122.7-5a",
    "calaw-cwb-122.7-5b",
    "calaw-cwb-122.7-10a",
    "calaw-cwb-122.7-10b",
    "calaw-cwb-122.7-11a",
    "calaw-cwb-122.7-11b",
    "calaw-cwb-122.7-12a",
    "calaw-cwb-122.7-12b",
    "calaw-cwb-122.7-12c",
    "calaw-cwb-122.7-12d",
    "calaw-cwb-d-roi",
    "calaw-gst-122.5-3-single",
    "calaw-gst-122.5-3-couple",
    "calaw-gst-122.5-3-parent",
    "calaw-gst-122.5-3.001-single",
    "calaw-gst-122.5-3.001-couple",
    "calaw-gst-122.5-3.001-parent",
    "calaw-gst-122.5-3.002-single",
    "calaw-gst-122.5-3.002-couple",
    "calaw-gst-122.5-3.002-parent",
    "calaw-gst-122.5-3.003-single",
    "calaw-gst-122.5-3.003-couple",
    "calaw-gst-122.5-3.003-parent",
    "calaw-gst-122.5-3.004-single",
    "calaw-gst-122.5-3.004-couple",
    "calaw-gst-122.5-3.004-parent",
    "calaw-gst-122.5-3.005-single",
    "calaw-gst-122.5-3.005-couple",
    "calaw-gst-122.5-3.005-parent",
    "calaw-gst-122.5-3.01",
    "calaw-gst-122.5-3.02",
    "calaw-gst-122.5-3.03",
    "calaw-gst-122.5-3.04",
    "calaw-gst-122.5-3.05",
    "calaw-gst-122.5-3.06",
    "calaw-gst-122.5-1-ai",
    "calaw-gst-122.5-1-ei",
    "calaw-gst-122.5-2",
    "calaw-gst-122.6-cohab",
    "calaw-gst-122.5-1-qd",
    "calaw-gst-122.6-scp",
    "calaw-gst-122.5-1-roi",
    "calaw-gst-122.5-3.1",
    "calaw-gst-122.5-3.2a",
    "calaw-gst-122.5-3.2b",
    "calaw-gst-122.5-4",
    "calaw-gst-122.5-4.5",
    "calaw-gst-122.5-4.6",
    "calaw-gst-122.5-5",
    "calaw-gst-122.5-6a",
    "calaw-gst-122.5-6b",
    "calaw-gst-122.5-6c",
    "calaw-gst-122.5-6.1",
    "calaw-gst-122.5-1-cohab",
    "calaw-gst-122.5-1-qr",
    "calaw-gst-252-1-child",
    "calaw-gst-122.5-4.2",
    "calaw-gst-122.5-4.3",
    "calaw-gst-122.5-4.4",
    "calaw-gst-122.5-4.1",
    "calaw-gst-122.5-6.2",
    "calaw-gst-122.5-7",
}


def main() -> int:
    lines = []

    def emit(text=""):
        lines.append(text)
        print(text)

    def finish(code):
        summary = os.environ.get("GITHUB_STEP_SUMMARY")
        if summary:
            with open(summary, "a", encoding="utf-8") as fh:
                fh.write("\n".join(lines) + "\n")
        return code

    emit("## Semantic checks")
    emit("")

    try:
        with open(CHECK_JSON, encoding="utf-8") as fh:
            payload = json.load(fh)
        outcomes = payload["bindings"]
        if not isinstance(outcomes, list) or not all(
            isinstance(row, dict) and isinstance(row.get("semantic_id"), str)
            for row in outcomes
        ):
            raise ValueError("invalid bindings array")
    except Exception as exc:  # missing file, bad JSON, wrong shape
        emit(f"ERROR: no readable check output at {CHECK_JSON} ({exc}).")
        emit("The run broke before or during the check. This is an")
        emit("operational error, not a refutation of any binding.")
        return finish(1)

    if not outcomes:
        emit("ERROR: the check reported no bindings at all.")
        emit("semantic/bindings.json should have produced outcomes;")
        emit("treat this as an operational error, not a refutation.")
        return finish(1)

    seen = set()
    refuted = []
    errors = []
    for outcome in outcomes:
        semantic_id = outcome.get("semantic_id")
        state = outcome.get("state")
        emit(f"- {semantic_id}: {state} ({outcome.get('action')})")
        if semantic_id in seen:
            errors.append((semantic_id, "duplicate"))
        seen.add(semantic_id)
        if state == "REFUTED":
            refuted.append(semantic_id)
        elif state != "VERIFIED":
            errors.append((semantic_id, state))
        if state != "VERIFIED":
            for reason in outcome.get("reasons") or []:
                emit(f"  - {str(reason)[:500]}")

    emit("")
    errors.extend((sid, "missing") for sid in sorted(REQUIRED - seen))
    if refuted:
        emit(f"FAIL: REFUTED: {', '.join(refuted)}.")
        emit("A meaning proof broke: the code and the recorded")
        emit("interpretation disagree. The reasons above name the case.")
        return finish(1)
    if errors:
        detail = ", ".join(f"{sid} ({state})" for sid, state in errors)
        emit(f"FAIL (error, not a refutation): {detail}.")
        return finish(1)
    emit("PASS: all required bindings verified.")
    return finish(0)


if __name__ == "__main__":
    sys.exit(main())
