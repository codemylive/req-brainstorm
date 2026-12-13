---
name: fw-minto
description: Internal method used by req-lens-structure. Not for direct user invocation.
user-invocable: false
---

## Purpose
Build the final-document structure as a pyramid: conclusion first, then supporting points.

## Applies / Skip
Applies when the requirement is long or its conclusion is buried. Skip when the document is already a short, single-point request.

## Steps
1. State the conclusion of the requirement in one sentence.
2. List 3-5 arguments that support it.
3. Place the facts and constraints under the argument each one supports.
4. Output the result as `pyramid_draft` under Extras.

## Signals
A long requirement; several sections that all describe one conclusion; a decision buried in detail.

## Output mapping
hidden_type: option. Typical impact: L. scope_impact: none.

## Question patterns
None. This framework produces `pyramid_draft`, not questions.

## Mini example
Requirement: "We need a dashboard, export, alerts, and a mobile view."
Pyramid: conclusion — one reporting surface; supports — visibility, sharing, timeliness.
