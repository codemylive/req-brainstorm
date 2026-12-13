---
name: fw-5w2h
description: Internal method used by req-lens-structure. Not for direct user invocation.
user-invocable: false
---

## Purpose
Use 5W2H as a document-structure grid, not as the core 5W2H interview.

## Applies / Skip
Applies when the draft leaves structural cells empty. Skip when every cell is already answered by other agents.

## Steps
1. Build the seven-cell grid (What, Why, Who, Where, When, How, How much) from the draft.
2. Mark empty, vague, or contradictory cells.
3. Keep only cells whose gap changes the structure of the document.
4. Do not ask about quantities or owners already covered by the core 5W2H agent.

## Signals
A missing Where or When; a vague subject; a requirement with no Why.

## Output mapping
hidden_type: gap or constraint. Typical impact: M. scope_impact: none.

## Question patterns
- confirm: "The draft has no Where — is the channel decided elsewhere?"
- choose: "Should this live in <A>, <B>, or <C>?"

## Mini example
Requirement: "Build a dashboard for the team."
Finding: Where (which surface) and Who (which roles) are empty; the document cannot fix its scope.
