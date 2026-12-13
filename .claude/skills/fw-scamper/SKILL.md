---
name: fw-scamper
description: Internal method used by req-lens-creative. Not for direct user invocation.
user-invocable: false
---

## Purpose
Generate alternative options by transforming the solution the requirement already names.

## Applies / Skip
Applies when a solution is fixed before the goal is settled. Skip when the requirement is only a goal with no solution named.

## Steps
1. Apply Substitute, Combine, Adapt, Modify, Put to another use, Eliminate, Reverse to the named solution.
2. Keep at most five plausible alternatives.
3. For each, say which part of the goal it still meets.
4. Label every alternative as an option, never a requirement.

## Signals
"Add a button"; "build a screen"; a solution stated before the outcome.

## Output mapping
hidden_type: option. Typical impact: M. scope_impact: expands.

## Question patterns
- choose: "Would an alternative like <X> meet the goal?"

## Mini example
Requirement: "Add a button to merge duplicate customers."
Alternatives: auto-detect duplicates, block duplicate creation, batch merge, warn before save.
