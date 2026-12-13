---
name: fw-red-team
description: Internal method used by req-lens-critical. Not for direct user invocation.
user-invocable: false
---

## Purpose
Attack the requirement as specified, as an adversary, an abuser, a skeptic, or an operator.

## Applies / Skip
Applies to anything with permissions, money, data, or free input. Skip for a cosmetic change with no adversarial surface.

## Steps
1. Pick 2-3 roles: hostile user, attacker, skeptical stakeholder, on-call operator.
2. For each, find one way to abuse, break, or overload the requirement as written.
3. Classify each as tolerate, reject, or needs a rule.
4. Ask the question with the highest damage if unanswered.

## Signals
Unbounded inputs; a role that can act on others' data; a retry or refund loop; no rate limit named.

## Output mapping
hidden_type: risk or contradiction. Typical impact: H. scope_impact: none.

## Question patterns
- choose: "Should the system tolerate <abuse case>, or reject it?"

## Mini example
Requirement: "Auto-approve every refund request."
Finding: a user can refund the same order repeatedly; the draft has no rule for duplicates or fraud.
