---
name: fw-deductive-inductive
description: Internal method used by req-lens-logical. Not for direct user invocation.
user-invocable: false
---

## Purpose
Check the requirement both ways: a stated rule applied to its cases, and the examples it generalizes from.

## Applies / Skip
Applies when the requirement states a rule with examples, or draws a rule from a few cases. Skip when there is neither a rule nor an example.

## Steps
1. Deductive: match each requirement clause against the rule it claims to follow.
2. Inductive: list the examples given and the rule they imply.
3. Check whether the examples are enough to support the rule.
4. Ask whether the inferred rule is the general rule.

## Signals
"Always", "never", "all users"; a rule supported by two or three cases.

## Output mapping
hidden_type: assumption or contradiction. Typical impact: M. scope_impact: none.

## Question patterns
- confirm: "From these 3 cases I infer <rule>. Is that the general rule?"

## Mini example
Requirement: "All uploads must be under 5 seconds; the timeout is raised to 60 seconds for big files."
Finding: the induction from one large-file case contradicts the "all uploads" rule.
