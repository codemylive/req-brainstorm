---
name: fw-expected-value
description: Internal method used by req-lens-probabilistic. Not for direct user invocation.
user-invocable: false
---

## Purpose
Compare options by benefit times likelihood, qualitatively, and expose asymmetric tradeoffs.

## Applies / Skip
Applies when two or more options trade a small certain gain against a large uncertain one. Skip when the options are equivalent or the decision is forced.

## Steps
1. List the options.
2. For each, state the benefit and the likelihood qualitatively (high, medium, low).
3. Mark the asymmetric tradeoffs: small gain/high chance versus large gain/low chance.
4. Ask which side of the asymmetry the requester prefers.

## Signals
A cheap option against an expensive safe one; a sure gain against a tail risk.

## Output mapping
hidden_type: option or risk. Typical impact: M. scope_impact: none.

## Question patterns
- choose: "Is a small gain with high chance or a big gain with low chance preferred?"

## Mini example
Requirement: "Cheap vendor, no backup region, or expensive multi-region."
Finding: the cheap option trades a small certain saving for a large, low-likelihood loss.
