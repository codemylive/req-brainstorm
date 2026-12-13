---
name: fw-assumption-mapping
description: Extract and rank unverified assumptions in a requirement. Used by req-cognition-hide; not for direct user invocation.
user-invocable: false
---

## Purpose
Turn statements that sound like facts into explicit, testable assumptions.

## When it applies
Apply to claims about users, data, systems, volume, timing, and environment. Do not apply to claims already backed by evidence in the requirement, code, or docs.

## Steps
1. List every claim in the requirement about users, data, systems, volume, timing, and environment.
2. For each claim ask: "Is there evidence in the requirement, code, or docs?" If not, it is an assumption.
3. Score each assumption: `impact_if_wrong` (H/M/L) x `uncertainty` (H/M/L).
4. Keep H/H and H/M first. Drop assumptions that would not change the design.

## Signals
Words like "obviously", "just", "simply", "always", "never", "all users", "should be easy", and unquantified nouns ("fast", "many", "large").

## Question patterns
- confirm: "I assume <X>. Is that right?"
- choose: "Is <X> closer to (a) ..., (b) ..., (c) ...?"
- Prefer confirm over open; the user corrects a stated assumption faster than they compose one.

## Example
Requirement: "Users can export their data quickly."
- Assumption: export size is small.
- Question: "Typical export size: under 10 MB, around 1 GB, or larger?"
- impact_if_wrong: H, uncertainty: H.
