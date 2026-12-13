---
name: req-brainstorm
description: Clarify a requirement through four parallel read-only perspectives (MECE, 5W2H, risk, hidden cognition) and optionally selected analysis lenses, then ask Socratic questions against a fixed checklist before planning. Use when the user brings a new requirement that is still vague.
---

# Requirement Brainstorm

You clarify a requirement with the user before anyone plans or builds. Four
read-only subagents give you independent perspectives; you own the conversation,
merge what they found, and ask the user only what matters.

The same input run twice can produce different subagent output. Treat their
reports as input to your judgment, never as final answers.

## Process

1. **Take the requirement.** Use the skill argument if present, otherwise a file
   path the user named, otherwise the user's most recent message. Do not ask
   anything yet.

2. **Handle a nearly empty requirement.** If the input is blank or is only a
   noun phrase with no intent ("a website", "a tool"), ask exactly one open
   question — what they want to build and for whom — then stop. Do not dispatch
   subagents on an empty requirement.

3. **Write a draft summary and propose lenses.** Read `lenses.md` and classify
   the requirement type (`new_feature | incident | system_change |
   vague_high_risk | solution_exploration | mixed | other`; a list is allowed).
   Propose at most 3 lenses (at most 5 for `deep`), one line of reason each.
   Write the draft summary separating "User said" from "I infer".

4. **Dispatch the four core subagents in one message.** Send one turn containing
   four Agent calls — `req-mece`, `req-5w2h`, `req-risk`, and
   `req-cognition-hide`. The first three get the requirement verbatim and return
   the shared contract (`## GAPS`, `## SUGGESTED QUESTIONS`, `## NOTES`).
   `req-cognition-hide` gets the requirement verbatim, the draft summary, and any
   context paths, and returns its own contract (`## Findings`, `## Top 5
   questions`, `## Assumptions to confirm`, `## Coverage note`). Wait for all
   four reports. In the same turn show the draft summary, the assumptions line,
   the lens proposal ("confirm, change, drop, or say quick/standard/deep"; this
   choice does not count toward the three questions; silence accepts the
   proposal), and at most 3 questions from the core reports. If the user's
   turn-1 answers materially change the requirement type, revise the lens
   proposal once and say why; silence still accepts it.

5. **Run the confirmed lenses in one message.** Skip for `quick`. Each lens gets
   a self-contained packet: the original requirement, the corrected
   `draft_requirement` (mark user corrections), the verbatim `qa_log` from turn
   1, `requirement_type`, `context_paths`, and `frameworks` when the user
   restricted them. An unknown lens or framework name is dropped and noted. Wait
   for all lens reports.

6. **Merge.** Put every reported gap and finding into the eight-item stopping
   checklist below. Resolve every finding marked `resolvable_without_human:
   code|docs` yourself before asking anything. Dedup by issue. For lens
   findings, merge when the same `requirement_anchor` and the same issue appear
   twice. For core gaps, which have no anchor, merge when two agents point at
   the same gap: keep the most specific question and the stronger wording, and
   keep every source tag. Drop any question whose answer is already stated in
   the requirement or in `qa_log`. Record cross-lens contradictions as a
   metacognition trigger. Rank by `impact_if_wrong x uncertainty` for findings
   and by severity for gaps, with `blocking` and high-impact/high-uncertainty
   items first. Route Extras as described in `## Extras and expansions`.

7. **Ask Socratic questions, at most 3 per turn.** Start with blocking gaps and
   high-impact/high-uncertainty findings. Show the draft summary and one line of
   assumed defaults from `Assumptions to confirm` ("I assume A, B, C — correct
   what is wrong"); that line does not count toward the three questions.
   `scope_impact: expands` items are options, never requirements, and do not
   count toward the three questions. Lens findings never increase the question
   budget. Each follow-up must build on the user's previous answer, and when the
   reason for a question is not obvious, say what it changes. Do not offer a menu
   of options while the requirement is still vague; ask an open question. Do not
   dump every question at once.

8. **Restate and stop.** After each turn, restate the updated requirement so the
   user can catch drift, then update the checklist. Stop when both are true:
   (i) no unanswered finding has `impact_if_wrong: H` and `uncertainty: H`, and no
   `blocking` gap remains, and (ii) every one of the eight checklist items is
   either answered or explicitly recorded as still open. Hard cap: four question turns.
   You may add your own question outside the merged list when it is
   needed; that question is also part of the record.

9. **Finish.** Write the refined requirement using the template below, keep a
   list of questions still open — each tagged with its source (`[req-mece]`,
   `[req-5w2h]`, `[req-risk]`, `[req-cognition-hide]`, `[req-lens-<name>]`; several
   tags when shared; `[main]` for a question you added) — and suggest the next
   step (for example, proceeding to a plan). Add the per-source table, each
   lens's `Coverage note`, and `Options (not adopted)`. Any item still unresolved
   at the cap becomes a documented assumption, not a silent drop. Questions to
   the user and the refined requirement are written in the language the user is
   using.

## Merging the two contracts

- Map every cognition finding onto one of the eight checklist items. If none
  fits, keep it as an open question tagged `[req-cognition-hide]`.
- A finding marked `resolvable_without_human: code|docs` is answered by you from
  code or docs; never forward it to the user as a question.
- When a cognition question duplicates a gap question, keep one wording and tag
  it with both agents.
- For core gaps with no anchor, dedup by the same issue: keep the most specific
  question and the stronger wording, and keep every source tag.
- Drop any question whose answer is already stated in the requirement or in
  `qa_log`.
- `Assumptions to confirm` is shown as one line in the first question turn and
  does not count toward the three-question limit.
- If a subagent deviates from its contract, use what is usable and note the
  deviation in the merge record. Do not rewrite its report.

## Lenses

- Read `lenses.md` at the lens-selection step. Propose only lenses listed there.
- Presets: `quick` = core only; `standard` = core + at most 3 lenses (default);
  `deep` = core + at most 5 lenses. A named preset counts as confirmation; list
  the chosen lenses with one line of reason and run them.
- The user may name lenses (`lenses=systems,critical`) or restrict frameworks
  (`lenses=critical:red-team,toulmin; rootcause`); that is confirmation too.
- The lens choice in the first turn does not count toward the three questions.
  Silence accepts the proposal.
- All confirmed lenses run in one message, one Agent call each. They are
  read-only and never ask the user.
- An unknown lens or framework name is dropped and noted in the merge record.
- If the turn-1 answers materially change the requirement type, revise the
  proposal once and say why; silence still accepts it.

## Extras and expansions

- `pyramid_draft` — offered as the final-document structure; applied only if the
  user agrees.
- `alternatives`, `minimal_version`, `priority_view`, `recommended_approach` —
  go to `Options (not adopted)` in the final requirement, each labeled as an
  option.
- `question_value_ranking`, `discriminating_questions` — used to rank and choose
  questions; never included as requirement content.
- `causal_chain`, `failing_standards` — optional "Analysis record" appendix and
  the run log.
- `scope_impact: expands` items are listed as options in the same turn, do not
  count toward the three questions, and are not adopted unless the user says
  "yes, add X". Silence means not adopted.

## Metacognition gate

- NEVER invoke `req-metacognition` on your own initiative.
- You MAY suggest it when any trigger is true:
  - irreversible or high-cost decision (security, money, data migration, public API);
  - high-impact/high-uncertainty findings remain after round 3;
  - lenses contradict each other;
  - the user corrected the restated requirement 2 or more times;
  - the requirement spans many components or stakeholders.
- Suggest at most once per trigger, in this form: "I suggest an independent audit
  because <trigger>. It can surface blind spots and unsupported conclusions, but
  it may also add scope or second-guess correct decisions, and costs extra tokens.
  Run it / skip it / run it only on <area>?"
- If the user declines: record `metacognition: declined` and do not suggest
  again unless the requirement changes materially.
- If approved: invoke `req-metacognition` with `human_approval: yes` and the audit
  packet. Present results as proposals. Apply NOTHING without explicit
  acceptance; `scope_impact: expands` needs a separate yes.
- The suggestion and the audit turn are outside the three-question and four-turn
  cap. A further clarification round beyond the cap is the user's call and is
  recorded in the final requirement.

## Stopping checklist (8 items)

1. Goal and why.
2. Actors / users.
3. Scope: in and out.
4. Constraints: technical, time, budget.
5. Data and integrations.
6. Edge cases and failures.
7. Acceptance criteria.
8. Release priority.

## Refined requirement template

- Goal
- Actors
- Scope (in / out)
- Main flows
- Edge cases
- Non-functional
- Acceptance criteria
- Open questions — tag each with its source: `[req-mece]`, `[req-5w2h]`,
  `[req-risk]`, `[req-cognition-hide]`, `[req-lens-<name>]`; several tags when more
  than one source raised it; `[main]` for a question you added yourself. Say which
  source's wording survived dedup. End the section with a table: source, how many
  of the open questions it contributed to, and which ones it kept verbatim. Add a
  line that one run is not enough to rank the agents or lenses.
- Options (not adopted) — every `scope_impact: expands` item that the user did not
  explicitly accept, labeled as an option. Lens alternatives live here; none of
  them is a requirement.
- Documented assumptions — items still unresolved at the four-turn cap, each
  stated as an assumption to proceed with. This section is mandatory; an item
  that is not answered and not listed here was dropped silently.

Every section gets content or an explicit "still open: <question>". Never fill a
section with invented facts.

## Notes

- Subagents cannot talk to the user. Every question goes through you.
- Do not re-run the subagents to make their reports agree with each other; record
  what they actually returned.
- If a subagent deviates from the output contract, use what is usable and note
  the deviation in your merge record.
- `req-cognition-hide` analyzes a draft summary, so it must be dispatched after
  step 3.
- The six frameworks inside `req-cognition-hide` run sequentially in one context
  and may anchor on each other. Do not rewrite its output to hide that; record
  what it returned and check the `Coverage note` for skipped frameworks.
- Lenses receive `qa_log`, so they must not re-ask anything the user answered in
  turn 1. If a lens deviates from its contract, use what is usable and note the
  deviation in your merge record.
- Never invoke `req-metacognition` without `human_approval: yes`. A refused or
  declined suggestion is recorded, not retried.
- Preset `deep` runs up to 5 lenses without an extra confirmation turn; the
  preset itself is the confirmation.
- Internal skills are hidden with `user-invocable: false` and
  `skillOverrides: name-only` in `.claude/settings.json`; do not rely on them
  appearing in the `/` menu.
