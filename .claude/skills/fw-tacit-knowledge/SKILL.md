---
name: fw-tacit-knowledge
description: Surface tacit knowledge the requester treats as obvious, through concrete incidents and walkthroughs. Used by req-cognition-hide; not for direct user invocation.
user-invocable: false
---

## Purpose
Make explicit the knowledge the requester uses every day but never writes down.

## When it applies
Apply where the requirement says "everyone knows", "the usual way", "normally", or where a step in the flow is described only by its outcome. Do not apply where the requirement already states the steps in detail.

## Steps
1. Find statements that are treated as obvious or self-explanatory.
2. Ask for one concrete recent instance (Critical Incident): who did what, in which order, what went wrong.
3. Ask for a short walkthrough of the actual work ("show me") when the incident is too narrow.
4. Use SECI to make it explicit: move from tacit to externalized by writing the steps back as a numbered flow the user can correct.

## Signals
"Obviously", "everyone knows", "the standard process", "we just do it", a flow described only by its result, a role named but never defined.

## Question patterns
- scenario: "Last time this happened, what did you do, step by step?"
- scenario: "Walk me through one real case from start to finish."
- confirm: "I wrote the steps as 1) ..., 2) ... Is any step missing or out of order?"

## Example
Requirement: "Reception books appointments the usual way."
- Tacit: the "usual way", the overbooking rule, the walk-in rule.
- Question: "Think of the last time two patients wanted the same slot. What did reception do?"
