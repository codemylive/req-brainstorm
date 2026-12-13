---
name: fw-premortem-johari
description: Run a pre-mortem on the requirement and use the Johari window to separate known-knowns blind spots. Used by req-cognition-hide; not for direct user invocation.
user-invocable: false
---

## Purpose
Surface risks and unknowns before they happen, including things neither side has considered.

## When it applies
Apply to any requirement with a delivery date, an adoption goal, or a change to an existing habit. Do not apply to throwaway internal scripts.

## Steps
1. Assume the project failed six months after launch. List 5-8 plausible causes (Pre-mortem).
2. For each cause, note whether the requester mentioned it (known), you can see it from the domain (blind spot), or neither side has data (unknown).
3. Apply the Johari window: the "blind spot" quadrant is what the analyst sees and the requester does not; the "unknown" quadrant needs a concrete probe, not a yes/no question.
4. Convert the highest-impact cause into one scenario question.

## Signals
A plan with no failure path; an adoption assumption ("staff will use it"); a hard date with no fallback; a dependency on a system nobody has named.

## Question patterns
- scenario: "If this were removed after 3 months, what is the most likely reason?"
- scenario: "Think of a busy Monday: where would this break first?"
- choose: "Which is more likely to kill adoption: <A> or <B>?"

## Example
Requirement: "Patients book appointments on the website."
- Pre-mortem cause: older patients keep calling, so staff run two calendars.
- Johari: blind spot — the requirement assumes all bookings move online.
- Question: "Six months in, what share of bookings do you expect still by phone?"
