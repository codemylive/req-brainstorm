---
name: fw-stock-flow
description: Internal method used by req-lens-systems. Not for direct user invocation.
user-invocable: false
---

## Purpose
Identify the stocks (queues, backlog, data, balance) and the flows that fill or drain them.

## Applies / Skip
Applies when the requirement touches a queue, backlog, budget, or accumulating data. Skip when nothing accumulates.

## Steps
1. Name each stock the change touches.
2. Name the inflow and the outflow.
3. Compare arrival rate with handling rate.
4. Flag leaks, accumulation, or a stock with no drain.

## Signals
A queue; a backlog; data that grows; a balance or budget that carries over.

## Output mapping
hidden_type: gap or risk. Typical impact: M. scope_impact: none.

## Question patterns
- choose: "How fast does X arrive vs. how fast is it handled?"

## Mini example
Requirement: "Send reminders to improve engagement."
Finding: the notification queue is a stock; arrival is unbounded, handling depends on user reaction, so it accumulates.
