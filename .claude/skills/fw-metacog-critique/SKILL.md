---
name: fw-metacog-critique
description: Internal method used by req-metacognition to trace evidence, detect drift, and find blind spots. Not for direct user invocation.
user-invocable: false
---

## Purpose
Audit the requirement process with evidence: what each conclusion rests on, what drifted, and what nobody examined.

## Applies / Skip
Applies to every audit after the draft and the merged findings exist. Skip nothing; the four checks together define the audit.

## Steps
1. Evidence trace: for each key conclusion in the draft, name the user statement or answer it rests on; flag conclusions with no support.
2. Blind spots: list requirement areas that no finding or question has examined (users, data, failure modes, integrations, constraints).
3. Drift: compare the draft with the original user statements; mark each unsupported item's origin as user or inference.
4. Contradictions: flag findings or answers that conflict with each other.
5. Report only evidence; where evidence is thin, say "insufficient evidence".

## Signals
A conclusion no statement supports; an area no agent touched; a draft item the user never said.

## Output mapping
Feeds `trace_gaps`, `blind_spots`, `drift`, and `contradictions` in the audit report.

## Question patterns
None. This method produces audit entries, not questions.

## Mini example
Draft: "Users want one-click refunds." No user statement or answer contains that; the item is marked `origin: inference`.
