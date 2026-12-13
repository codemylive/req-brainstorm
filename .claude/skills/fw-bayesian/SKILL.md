---
name: fw-bayesian
description: Internal method used by req-lens-probabilistic. Not for direct user invocation.
user-invocable: false
---

## Purpose
Update qualitative beliefs as evidence arrives, and find the question with the most information value.

## Applies / Skip
Applies when an important assumption carries a belief that new evidence could shift. Skip when no evidence could change the decision.

## Steps
1. State the belief and its prior as high, medium, or low.
2. Name the evidence available and how it shifts the belief.
3. Identify the answer that would move the belief the most.
4. Prefer that question over questions with low information value.

## Signals
A load-bearing assumption; a decision waiting on an unknown; a claim with no evidence.

## Output mapping
hidden_type: assumption. Typical impact: H. scope_impact: none.

## Question patterns
- confirm: the question with the highest information value.

## Mini example
Requirement: "Move to the cheap vendor."
Belief: the cheap vendor is reliable — prior low; one failed incident would move it a lot; the highest-value question is about past outages.
