---
name: fw-feedback-loops
description: Internal method used by req-lens-systems. Not for direct user invocation.
user-invocable: false
---

## Purpose
Find the reinforcing and balancing loops the change creates or disturbs, including their delay.

## Applies / Skip
Applies when users or systems react to the change over time. Skip for a static, read-only addition.

## Steps
1. Name the loop the change creates (reinforcing or balancing).
2. Name the loop the change disturbs.
3. Note the delay between action and reaction.
4. Mark any loop that can run away or oscillate.

## Signals
Notifications, promotions, or nudges that change user behavior; a metric that gates itself.

## Output mapping
hidden_type: risk or unspoken_expectation. Typical impact: M. scope_impact: none.

## Question patterns
- scenario: "If users react to this, what does that trigger next?"

## Mini example
Requirement: "Send reminders until users engage."
Finding: reinforcing loop of more reminders -> fatigue -> lower response -> more reminders.
