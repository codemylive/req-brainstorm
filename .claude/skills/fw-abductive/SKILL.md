---
name: fw-abductive
description: Internal method used by req-lens-logical. Not for direct user invocation.
user-invocable: false
---

## Purpose
Rank the explanations that fit the symptoms and find the evidence that separates them.

## Applies / Skip
Applies to incident requirements where one symptom matches several causes. Skip when the cause is already measured.

## Steps
1. List three plausible explanations for the symptom.
2. Rank them by fit with the evidence in the draft.
3. For each pair, name the observation that would distinguish them.
4. Ask the cheapest discriminating question.

## Signals
A bug report that matches several causes; "it crashes sometimes".

## Output mapping
hidden_type: gap or unknown_unknown. Typical impact: H. scope_impact: none.

## Question patterns
- choose: "Does it also happen when <condition>?"

## Mini example
Requirement: "The app crashes on upload."
Explanations: client timeout, server memory, file size limit; only a test with a small file on a fast link separates them.
