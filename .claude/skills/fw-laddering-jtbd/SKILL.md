---
name: fw-laddering-jtbd
description: Walk from a stated solution back to the real goal, and state the job to be done. Used by req-cognition-hide; not for direct user invocation.
user-invocable: false
---

## Purpose
Separate the solution the requester proposed from the outcome they actually want.

## When it applies
Apply when the requirement names a feature or artifact as the goal ("we need a website", "add a dashboard", "send notifications"). Do not apply when the requirement already states the business outcome and the feature is clearly its means.

## Steps
1. Take the stated solution and ask "what is this for?" repeatedly (Laddering / 5 Whys) until you reach a business result or a user behaviour change.
2. Stop when the next "why" would only repeat the same outcome.
3. State the job to be done: "When <situation>, I want to <motivation>, so I can <expected outcome>."
4. Check whether the stated solution is the only way to that outcome, or one option among several.

## Signals
The requirement leads with an artifact ("a website", "an app"), a feature, or a technology. The success criterion is the artifact existing rather than a change in behaviour.

## Question patterns
- confirm: "The real goal is <Y>, and <X> is only one way to get there?"
- choose: "Which outcome matters more: <Y1> or <Y2>?"
- open: "What should be different for you six months after this exists?"

## Example
Requirement: "We need a booking website."
- Goal: fewer no-shows and less phone time for reception.
- Question: "Is the goal fewer empty slots, or less phone work for reception?"
- A website serves both differently; the answer changes scope.
