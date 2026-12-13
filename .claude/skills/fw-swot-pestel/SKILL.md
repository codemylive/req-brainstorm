---
name: fw-swot-pestel
description: Internal method used by req-lens-decision. Not for direct user invocation.
user-invocable: false
---

## Purpose
Check the market, legal, and strategic forces the requirement sits inside.

## Applies / Skip
Applies only when the requirement names regulation, competitors, a market, or a strategic bet. Skip otherwise; record `not applicable`.

## Steps
1. List external opportunities and threats that bear on the requirement.
2. Check political, economic, social, technological, environmental, and legal factors.
3. Keep only factors that change the requirement's scope or timing.
4. Ask about any unstated constraint that would matter.

## Signals
A launch date tied to a regulation; a competitor named; a pricing or market decision.

## Output mapping
hidden_type: constraint or risk. Typical impact: M. scope_impact: none.

## Question patterns
- confirm: "Are there regulatory or market constraints I should know?"

## Mini example
Requirement: "Launch the data export in Q3."
Finding: the Q3 date may be tied to a privacy regulation; the draft names no legal review.
