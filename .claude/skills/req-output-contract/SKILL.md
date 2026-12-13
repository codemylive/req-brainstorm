---
name: req-output-contract
description: Internal shared output format for req-lens-* and req-metacognition subagents. Not for direct user invocation.
user-invocable: false
---

# Output contract

ID prefixes: `ST, RC, DC, CV, CR, LG, SY, PB, RZ`; metacognition uses `MC`.

## Findings
- id: <PREFIX><n>            e.g., CR1
- lens: <short name>         e.g., critical
- source: <agent name>       e.g., req-lens-critical
- frameworks: [...]
- hidden_type: tacit | assumption | hidden_goal | unspoken_expectation |
  unknown_unknown | constraint | gap | contradiction | risk | option
- requirement_anchor: "<verbatim quote>"
- finding: <1-2 sentences>
- impact_if_wrong: H | M | L
- uncertainty: H | M | L
- resolvable_without_human: code | docs | no
- scope_impact: none | expands | narrows
- question: {format: confirm|choose|scenario|open, text, options?}
- default_assumption: "..."

## Coverage note
One line per framework: applied | not applicable (reason)

## Extras
Lens-specific output, optional (see the lens's own rules).
