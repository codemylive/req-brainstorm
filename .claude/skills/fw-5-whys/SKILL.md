---
name: fw-5-whys
description: Internal method used by req-lens-rootcause. Not for direct user invocation.
user-invocable: false
---

## Purpose
Drill from the stated symptom to a cause, marking each step as evidenced or guessed.

## Applies / Skip
Applies when the requirement fixes a symptom or a proposed fix without naming the cause. Skip for a brand-new feature with no current problem.

## Steps
1. State the symptom in one sentence.
2. Ask "why" up to five times, one cause per step.
3. Mark each step evidenced or guess.
4. Stop when the next "why" leaves the requirement's scope.

## Signals
A request to speed up, add, or remove a step with no incident behind it.

## Output mapping
hidden_type: gap or assumption. Typical impact: H. scope_impact: none.

## Question patterns
- scenario: "When it last happened, what was the first thing that went wrong?"

## Mini example
Requirement: "Make the report export faster."
Chain: export is slow (guess) -> the query scans all rows (guess) -> no index (guess); the last incident is unrecorded.
