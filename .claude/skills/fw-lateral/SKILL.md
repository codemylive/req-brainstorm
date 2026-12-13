---
name: fw-lateral
description: Internal method used by req-lens-creative. Not for direct user invocation.
user-invocable: false
---

## Purpose
Break the frame of the problem when the requirement assumes one way to do it.

## Applies / Skip
Applies when the requirement states a single approach or step. Skip when several approaches are already on the table.

## Steps
1. Ask what happens if the user never needed this step.
2. Reframe the problem from the outcome instead of the step.
3. Borrow a pattern from another domain that solves the same outcome.
4. Offer the reframes as options.

## Signals
"Users need to"; a mandatory manual step; a workflow copied from the current system.

## Output mapping
hidden_type: option or hidden_goal. Typical impact: M. scope_impact: expands.

## Question patterns
- scenario: "What if the user never needed to do this step?"

## Mini example
Requirement: "Add a merge button for duplicate customers."
Reframe: prevent duplicates at creation; the merge step disappears.
