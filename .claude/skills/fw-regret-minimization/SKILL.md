---
name: fw-regret-minimization
description: Internal method used by req-lens-decision. Not for direct user invocation.
user-invocable: false
---

## Purpose
Choose between options that are large and hard to reverse by looking back from a year out.

## Applies / Skip
Applies only to one-way-door decisions with high cost. Skip small reversible choices; record `not applicable`.

## Steps
1. Confirm the decision is hard or expensive to reverse.
2. Imagine looking back after a year at each option.
3. Name the option most likely to be regretted, and why.
4. Ask which choice the requester would regret least.

## Signals
"One-way door"; a large budget; a migration that is costly to undo.

## Output mapping
hidden_type: assumption or hidden_goal. Typical impact: M. scope_impact: none.

## Question patterns
- scenario: "Looking back in a year, which choice would you regret?"

## Mini example
Requirement: "Move all customers to the new billing provider this quarter."
Finding: the migration is one-way; the draft has no rollback and no comparison of the alternatives.
