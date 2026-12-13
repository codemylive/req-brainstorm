---
name: fw-scqa
description: Internal method used by req-lens-structure. Not for direct user invocation.
user-invocable: false
---

## Purpose
Check the Situation-Complication-Question-Answer story of the requirement.

## Applies / Skip
Applies when the requirement says what to build but not why now. Skip when the trigger is already explicit.

## Steps
1. Extract the Situation the requirement assumes.
2. Extract the Complication that makes it necessary now.
3. Check that the Complication is stated, not inferred.
4. If it is missing, ask one scenario question about what changed.

## Signals
"We need X" with no reason now; a date with no event; a request copied from a template.

## Output mapping
hidden_type: gap or hidden_goal. Typical impact: M. scope_impact: none.

## Question patterns
- scenario: "What changed that makes this necessary now?"

## Mini example
Requirement: "Add SSO next quarter."
Finding: no Complication is named; the trigger may be an audit, a new client, or a security incident.
