---
name: fw-toulmin
description: Internal method used by req-lens-critical. Not for direct user invocation.
user-invocable: false
---

## Purpose
Rebuild the argument behind the requirement and find the missing warrant, backing, qualifier, or rebuttal.

## Applies / Skip
Applies when the requirement links evidence to a decision with "so", "therefore", or "thus". Skip when there is no explicit argument.

## Steps
1. Extract claim, grounds, warrant, backing, qualifier, and rebuttal.
2. Name the warrant that connects grounds to claim.
3. Flag a missing or overreaching warrant, and a missing rebuttal.
4. Ask whether the warrant always holds.

## Signals
"So we should"; an evidence sentence followed by a policy; an absolute qualifier with no exception.

## Output mapping
hidden_type: assumption or contradiction. Typical impact: H. scope_impact: none.

## Question patterns
- confirm: "You say <claim> because <grounds>. Does that always hold?"

## Mini example
Requirement: "Customers want refunds faster, so we should auto-approve every refund."
Finding: the warrant jumps from "faster" to "every request, no review"; no rebuttal for fraud.
