---
name: fw-mece
description: Internal method used by req-lens-structure. Not for direct user invocation.
user-invocable: false
---

## Purpose
Check the draft requirement as a document: every block is present and no two blocks describe the same thing.

## Applies / Skip
Applies when the requirement is short, mixes concerns, or repeats a feature. Skip when a complete PRD already provides the block structure.

## Steps
1. Split the draft into five blocks: actors, functions, data, constraints, flows.
2. Mark each block someone acts on, names, restricts, or follows.
3. Flag an empty block only when its absence changes the document's structure.
4. Flag two blocks that describe the same thing and say which should absorb the other.
5. Do not re-interrogate who, how often, or how much; the core 5W2H agent owns that.

## Signals
A one-paragraph requirement; two items that mean the same feature; a flow with no actor.

## Output mapping
hidden_type: gap or contradiction. Typical impact: M. scope_impact: none.

## Question patterns
- choose: "I split this into A/B/C. Is any block missing or overlapping?"

## Mini example
Requirement: "Managers can export reports, and managers can download reports."
Finding: export and download describe one capability; keep one and name the other as a format.
