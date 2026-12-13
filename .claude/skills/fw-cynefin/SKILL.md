---
name: fw-cynefin
description: Internal method used by req-lens-decision. Not for direct user invocation.
user-invocable: false
---

## Purpose
Classify the decision context and recommend how to proceed in it.

## Applies / Skip
Applies when the requirement crosses systems or has many unknowns. Skip when the change is local and well understood.

## Steps
1. Classify the context: clear, complicated, complex, chaotic, or confused.
2. Choose the matching approach (clear: best practice; complicated: analysis; complex: safe-to-fail probes).
3. Output the classification and approach as `recommended_approach`.
4. Do not generate a question; the recommendation is the output.

## Signals
Many unknowns; a system-wide change; disagreement about how the system behaves.

## Output mapping
hidden_type: option. Typical impact: M. scope_impact: none.

## Question patterns
None. This framework outputs `recommended_approach`.

## Mini example
Requirement: "Redesign onboarding to raise activation."
Finding: complex context; recommend a small probe with a measured activation rate instead of a full spec.
