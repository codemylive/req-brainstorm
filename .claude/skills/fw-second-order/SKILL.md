---
name: fw-second-order
description: Internal method used by req-lens-rootcause. Not for direct user invocation.
user-invocable: false
---

## Purpose
Look past the immediate effect to the second- and third-order consequences.

## Applies / Skip
Applies when the change sits inside a chain others depend on. Skip for an isolated, read-only addition.

## Steps
1. Name the first-order effect of the change.
2. Ask "and then what?" for users, operations, data, and other systems.
3. Continue to second and third order where a chain exists.
4. Mark the consequences that are harmful or expensive.

## Signals
One step in a multi-team process; a change to a shared input or output.

## Output mapping
hidden_type: risk or unspoken_expectation. Typical impact: M. scope_impact: none.

## Question patterns
- scenario: "If this ships, what changes for team X?"

## Mini example
Requirement: "Auto-archive old reports after 30 days."
Finding: first order saves storage; second order breaks the monthly audit that reads day 31-60 data.
