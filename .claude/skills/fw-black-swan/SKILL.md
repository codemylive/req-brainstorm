---
name: fw-black-swan
description: Internal method used by req-lens-probabilistic. Not for direct user invocation.
user-invocable: false
---

## Purpose
Prepare for rare events with catastrophic consequences that the requirement does not mention.

## Applies / Skip
Applies when the requirement depends on a vendor, data, money, or a legal obligation. Skip when no such dependency exists.

## Steps
1. Name the rare but realistic event (data loss, outage, breach, vendor exit, legal change).
2. State the consequence if it happens.
3. Check whether a fallback or an acceptable-loss bound exists.
4. Ask what the worst realistic event is and what loss is acceptable.

## Signals
A single vendor; no backup; data that cannot be rebuilt; a legal exposure.

## Output mapping
hidden_type: risk. Typical impact: H. scope_impact: none.

## Question patterns
- scenario: "What is the worst realistic event, and what is acceptable?"

## Mini example
Requirement: "Choose the cheap vendor with no backup region."
Finding: a regional outage can lose data permanently; the draft names no recovery-time or data-loss bound.
