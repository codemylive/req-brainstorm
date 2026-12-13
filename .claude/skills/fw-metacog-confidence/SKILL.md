---
name: fw-metacog-confidence
description: Internal method used by req-metacognition to label confidence qualitatively by area. Not for direct user invocation.
user-invocable: false
---

## Purpose
Label how well each requirement area is grounded, without inventing numeric confidence.

## Applies / Skip
Applies to every audit after the draft exists. Skip nothing; it complements the evidence trace.

## Steps
1. List the requirement areas (goal, actors, scope, flows, data, edge cases, acceptance).
2. Label each area `grounded`, `assumed`, or `unknown`.
3. For each assumed or unknown area, state the information that would firm it up.
4. Never output a numeric score or a numeric probability.

## Signals
A "high confidence" claim with no source; an area built only on inference; a requirement area with no statement behind it.

## Output mapping
Feeds `confidence_map: [{area, label, needed_info}]` in the audit report.

## Question patterns
None. This method produces labels and needed information, not questions.

## Mini example
Area "refund eligibility": unknown; needed info — the refund window and which order states qualify.
