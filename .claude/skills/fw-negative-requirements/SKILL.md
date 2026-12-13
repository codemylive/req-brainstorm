---
name: fw-negative-requirements
description: Surface absolute prohibitions—data, compliance, performance, experience, existing integrations—that only appear when violated. Used by req-cognition-hide; not for direct user invocation.
user-invocable: false
---

## Purpose
Find the things that must never happen, which people rarely state until one does.

## When it applies
Apply to requirements that touch personal data, money, health, legal obligations, or an existing system of record. Do not apply to internal prototypes with no real data.

## Steps
1. Check each category: data and privacy, compliance, performance and availability, user experience, existing integrations.
2. For each category write the strongest prohibition you can infer: "Must never ...".
3. Mark whether the requirement states it, contradicts it, or is silent.
4. Ask about silent categories only when violating them would be costly or irreversible.
5. Prefer a list of concrete prohibitions over an open "anything you must not do?" question.

## Signals
Personal or health data; payments; a legacy system mentioned in passing; a promise about speed or uptime; a migration.

## Question patterns
- choose: "Which of these is unacceptable: <A>, <B>, <C>?"
- confirm: "I treat '<X> must never happen' as a hard constraint. Correct?"
- scenario: "If <bad event> happened once, what would that cost you?"

## Example
Requirement: "Patients book appointments on the website."
- Silent category: health data in booking notes.
- Question: "Which is unacceptable: storing a reason for visit, or only the slot and name?"
