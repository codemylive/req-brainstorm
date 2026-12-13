---
name: fw-first-principles
description: Internal method used by req-lens-rootcause. Not for direct user invocation.
user-invocable: false
---

## Purpose
Separate hard constraints from conventions that only look fixed.

## Applies / Skip
Applies when the requirement says a step or design "must" exist. Skip when the constraint is legal or physical and already cited.

## Steps
1. List every element the requirement treats as fixed.
2. For each, ask: if it were removed, would the stated goal still be met?
3. Classify it as a hard constraint or a convention.
4. Challenge the conventions that shape the solution.

## Signals
"We must"; "always done this way"; a process copied from the current system.

## Output mapping
hidden_type: constraint or assumption. Typical impact: H. scope_impact: none.

## Question patterns
- confirm: "Is X a hard constraint or just how it is done today?"

## Mini example
Requirement: "Reports must be generated overnight."
Finding: overnight is a convention from batch limits; the goal only needs the report before the morning meeting.
