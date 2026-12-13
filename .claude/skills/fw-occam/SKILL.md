---
name: fw-occam
description: Internal method used by req-lens-razors. Not for direct user invocation.
user-invocable: false
---

## Purpose
Find the simplest version of the requirement that still meets the stated goal.

## Applies / Skip
Applies when the requirement bundles more than the goal needs. Skip when the requirement is already minimal.

## Steps
1. Restate the stated goal in one sentence.
2. List the parts of the requirement that do not serve that goal.
3. Test each part: if dropped, is the goal still met?
4. Output the smallest version that still meets the goal as `minimal_version` with `scope_impact: narrows`.

## Signals
Multiple nice-to-haves; features with no stated user; additions bundled with the core change.

## Output mapping
hidden_type: option. Typical impact: M. scope_impact: narrows.

## Question patterns
- confirm: "If we dropped X, would the goal still be met?"

## Mini example
Requirement: "Add dark mode, custom themes, animations, and a sound pack."
Finding: none of the four serves a stated goal; the minimal version is one theme option.
