---
name: fw-hypothesis-driven
description: Internal method used by req-lens-logical. Not for direct user invocation.
user-invocable: false
---

## Purpose
Replace open-ended investigation with a working hypothesis and its cheapest test.

## Applies / Skip
Applies when the requirement asks to investigate or diagnose without a hypothesis. Skip when the cause and the fix are already known.

## Steps
1. State a working hypothesis in one sentence.
2. Name the evidence that would confirm it and the evidence that would disprove it.
3. Choose the cheapest test that can disprove it.
4. Ask what would disprove the hypothesis.

## Signals
"Look into why"; a request to analyze data with no question; a long investigation with no hypothesis.

## Output mapping
hidden_type: assumption or gap. Typical impact: M. scope_impact: none.

## Question patterns
- confirm: "My working hypothesis is <H>. What would disprove it?"

## Mini example
Requirement: "Find out why uploads fail."
Hypothesis: uploads over 50 MB time out. Test: upload a 60 MB file and a 10 MB file on the same link.
