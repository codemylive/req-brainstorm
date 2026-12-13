---
name: fw-eisenhower
description: Internal method used by req-lens-decision. Not for direct user invocation.
user-invocable: false
---

## Purpose
Sort items by importance against urgency and name what must ship first.

## Applies / Skip
Applies when the requirement lists several items or calls more than one "urgent". Skip for a single item.

## Steps
1. Place each item in one of four quadrants: important+urgent, important+not urgent, urgent+not important, neither.
2. Propose the must-have set.
3. Name the items that can wait, with the reason.
4. Flag items that claim urgency without a deadline or consequence.

## Signals
A backlog of many features; two items both labelled urgent; no ordering rule.

## Output mapping
hidden_type: gap or hidden_goal. Typical impact: M. scope_impact: none.

## Question patterns
- choose: "Which of these must ship first, and which can wait?"

## Mini example
Requirement: "We have 10 features; two are urgent; ship all next month."
Finding: the two urgent items have no deadline source; six items are neither important nor urgent.
