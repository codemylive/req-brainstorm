---
name: fw-fishbone
description: Internal method used by req-lens-rootcause. Not for direct user invocation.
user-invocable: false
---

## Purpose
Cover every cause family instead of chasing one hypothesis.

## Applies / Skip
Applies when a problem statement names one cause or none. Skip when the cause is already measured.

## Steps
1. Lay out six branches: people, process, system, environment, data, policy.
2. Put each known or suspected cause on its branch.
3. Mark branches nobody has examined.
4. Ask which areas have already been ruled out.

## Signals
A single-cause explanation; a bug report with one theory.

## Output mapping
hidden_type: gap or unknown_unknown. Typical impact: M. scope_impact: none.

## Question patterns
- choose: "Which of these areas has been ruled out already?"

## Mini example
Requirement: "Export is slow, optimize the button."
Finding: only the system branch is considered; data volume and policy retention are unexamined.
