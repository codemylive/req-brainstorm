---
name: fw-syllogism
description: Internal method used by req-lens-logical. Not for direct user invocation.
user-invocable: false
---

## Purpose
Rebuild the premises behind the requirement and find the premise it never states.

## Applies / Skip
Applies when clauses are linked by "therefore", "so", or "must". Skip when the requirement is a flat list with no inference.

## Steps
1. Write the major premise, the minor premise, and the conclusion.
2. Name any premise the draft leaves implicit.
3. Check whether the conclusion follows from the premises.
4. Ask whether the hidden premise is true here.

## Signals
Two clauses joined by a conclusion; a requirement that only makes sense if something unstated is true.

## Output mapping
hidden_type: assumption or contradiction. Typical impact: H. scope_impact: none.

## Question patterns
- confirm: "This assumes <premise>. Is it true here?"

## Mini example
Requirement: "Uploads must never take over 5 seconds, so raise the timeout to 60 seconds."
Finding: the conclusion needs the unstated premise that a timeout change controls upload duration.
