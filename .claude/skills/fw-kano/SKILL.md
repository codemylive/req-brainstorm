---
name: fw-kano
description: Classify stated and unstated features as Must-be, Performance, or Delighter to find missing Must-be expectations. Used by req-cognition-hide; not for direct user invocation.
user-invocable: false
---

## Purpose
Find the expectations whose absence makes the result useless, even though nobody mentioned them.

## When it applies
Apply to every feature the requirement names and to capabilities it never mentions but a person would assume. Do not apply to one-off internal tools where the user is also the builder.

## Steps
1. List the named features.
2. For each, classify: Must-be (absence is unacceptable), Performance (more is better), Delighter (absence is fine, presence pleases).
3. List capabilities that are absent from the requirement but normally expected in this domain.
4. Rank unstated Must-be items first: they hurt most and are easiest to miss.
5. For each unstated Must-be, ask whether the requirement implies it or leaves it out deliberately.

## Signals
A requirement that lists only Delighters; a flow with no failure path; "users can ..." with no mention of what happens when they cannot.

## Question patterns
- choose: "If <Z> were missing, would that be unusable or just inconvenient?"
- choose: "Which of these do you already assume is included: ...?"
- confirm: "I treat <Z> as Must-be. Correct?"

## Example
Requirement: "Patients book appointments on the website."
- Unstated Must-be: cancel/reschedule, confirmation message, double-booking prevention.
- Question: "If a patient cannot cancel online, is that unacceptable or just inconvenient?"
