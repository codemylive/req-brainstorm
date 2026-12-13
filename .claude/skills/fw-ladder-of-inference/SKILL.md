---
name: fw-ladder-of-inference
description: Internal method used by req-lens-critical. Not for direct user invocation.
user-invocable: false
---

## Purpose
Trace a stated conclusion back to the raw data it rests on and expose skipped rungs.

## Applies / Skip
Applies when the requirement asserts what users think, do, or need. Skip when the statement is a direct observation quoted from evidence.

## Steps
1. Take the main conclusion in the requirement.
2. Walk back: data -> selected data -> assigned meaning -> assumption -> conclusion.
3. Mark each rung the document does not support.
4. Ask for the observation behind the highest unsupported rung.

## Signals
"Customers want"; "everyone knows"; a conclusion with no incident, number, or quote behind it.

## Output mapping
hidden_type: assumption or hidden_goal. Typical impact: H. scope_impact: none.

## Question patterns
- scenario: "What did you observe that led you to conclude X?"

## Mini example
Requirement: "Customers want one-click refunds."
Finding: the conclusion has no data rung; the leap from "complaints about refunds" to "one-click" is unsupported.
