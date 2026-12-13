# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

**req-brainstorm** is a requirement-clarification harness for Claude Code, written in Markdown with YAML frontmatter plus one small Python hook for enforcement; there is no application runtime. Its main artifact is the `req-brainstorm` skill, alongside 14 read-only subagents (`.claude/agents/`) and 41 internal skills (`.claude/skills/`).

User-facing documentation lives in `docs/`: `1.harness-guide/guide.md` (concepts) and `2.demo-run/` (a real run: `demo-req.md` → `run-log.md` → `refined-requirement.md`).

## Verification

There is no build, lint, or test suite. Verification is structural checks plus a behavioral run in a fresh session.

```bash
# 41 internal skills, all name-only
python3 -I -c "import json; s=json.load(open('.claude/settings.json'))['skillOverrides']; print(len(s), set(s.values()))"
# expected: 41 {'name-only'}

# every skill listed in an agent's skills: block exists
for f in .claude/agents/*.md; do awk '/^skills:/{f=1;next} f&&/^  - /{print $2; next} f{f=0}' "$f"; done | sort -u | while read -r s; do [ -d ".claude/skills/$s" ] || echo "missing: $s"; done
# expected: no output

# agents must be read-only
grep -L 'tools: Read, Grep, Glob' .claude/agents/*.md
# expected: no output

# registry has all 9 lenses
grep -c '^| [a-z]* | req-lens-' .claude/skills/req-brainstorm/lenses.md
# expected: 9

# hook wiring and script syntax
python3 -I -c "import json; h=json.load(open('.claude/settings.json'))['hooks']['PreToolUse'][0]; print(h['matcher'], len(h['hooks']), {x['onFailure'] for x in h['hooks']})"
# expected: Agent|Task 2 {'continue'}
sh -n .claude/hooks/req-metacognition-gate.sh
# expected: no output

# gate unit cases: only target-without-flag prints deny JSON
printf '%s' '{"tool_name":"Agent","tool_input":{"subagent_type":"req-metacognition","prompt":"audit"}}' | .claude/hooks/req-metacognition-gate.sh
# expected: one JSON line with permissionDecision "deny"; every other input prints nothing
```

Behavioral checks (open a fresh session so agents and skills are registered again):

1. `/req-brainstorm docs/2.demo-run/demo-req.md` — the turn-1 questions must come with a lens proposal (not counted toward the 3-question limit); lenses run in the following turn.
2. Invoke the `req-metacognition` agent **without** `human_approval: yes` — the PreToolUse hook must block the Agent call before the subagent starts.
3. If the call somehow reaches the subagent without the flag, it must still return exactly `REFUSED: human approval missing` (the level-2 backstop).

## Architecture

**Main agent vs skill vs subagent.** The main agent (the chat session) owns the conversation and is the only place where the user is asked questions. `req-brainstorm` is the skill that defines the main agent's process. Subagents run in their own context, are read-only, and report back under a contract; they never ask the user anything.

**Preloading via `skills:`.** An agent's frontmatter carries a `skills:` list; Claude Code inlines the full SKILL.md of each listed skill into the subagent's context at startup. Therefore: the agent holds role and lens-specific rules, the skill holds the method, and each skill must stay short (target under ~100 lines). A lens = 1 agent + 2 shared skills (`req-lens-common`, `req-output-contract`) + 2–4 `fw-*` skills.

**`req-brainstorm` flow** (`.claude/skills/req-brainstorm/SKILL.md`): write a draft ("User said" / "I infer") → run the 4 core agents in parallel in one message (`req-mece`, `req-5w2h`, `req-risk`, `req-cognition-hide`) → propose ≤3 lenses from `lenses.md` in that same turn → run lenses in the next turn with a packet containing `draft_requirement`, verbatim `qa_log`, `requirement_type`, `context_paths` → merge/dedupe by issue while keeping every source tag → ask at most 3 questions per turn, hard cap 4 turns → final output with source tags `[req-lens-<name>]`, a per-source table, `Options (not adopted)`, and `Documented assumptions`.

**Contracts.** Lens and metacognition findings follow `.claude/skills/req-output-contract/SKILL.md`: `id` (prefix ST RC DC CV CR LG SY PB RZ, MC), a verbatim `requirement_anchor` (no anchor, no finding), `impact_if_wrong`, `uncertainty`, `resolvable_without_human`, `scope_impact`, `question`, `default_assumption`, plus a `## Coverage note`. Shared rules live in `req-lens-common`. Items with `scope_impact: expands` go only into `Options (not adopted)` and need an explicit "yes" from the user to become requirements.

**The registry is the single source for lens selection.** `.claude/skills/req-brainstorm/lenses.md` maps `requirement_type` → lenses, defines presets (`quick` core-only, `standard` ≤3 lenses, `deep` ≤5 lenses), and carries Skip/Cost columns. Adding a lens or framework requires updating four places in sync: the new `fw-*/SKILL.md`, the agent's `skills:` list, the row in `lenses.md`, and a `name-only` key in `.claude/settings.json`.

**Three levels of metacognition enforcement.** Level 1: rules in `req-brainstorm` (never self-invoke; suggest only on a trigger). Level 2: the gate in `.claude/agents/req-metacognition.md` — without `human_approval: yes` it stops with exactly `REFUSED: human approval missing`. Level 3: the PreToolUse hook in `.claude/hooks/req-metacognition-gate.{sh,py}` plus its PowerShell twin `.ps1`, wired in `.claude/settings.json` with matcher `Agent|Task` (two handlers: bash entry and `powershell.exe` exec-form entry); each inspects `tool_input.subagent_type` and denies the call when the target is `req-metacognition` and the input lacks the approval flag. Both entries set `onFailure: "continue"` and every script path exits 0, so a missing interpreter or a broken hook never blocks the harness. It only checks that the flag is present; it cannot prove a human approved, because the same model writes the prompt. The suggestion and the audit turn sit outside the 3-question/4-turn cap.

**Hiding internal skills.** Each internal skill sets `user-invocable: false` (hidden from the `/` menu) and has a `"name-only"` entry in `.claude/settings.json` `skillOverrides` (the main model sees only the name, not the description, while preloading still works). On Claude Code 2.1.316, `off`, `user-invocable-only`, and `disable-model-invocation: true` **block preloading** — do not use them. Hiding the names too would require moving content into reference files read on demand.

## Conventions

- Chat replies and documentation are in Vietnamese; technical terms stay in English. This file and code-facing identifiers are English.
- **Never emit absolute paths** — always use paths relative to the repo root.
- Do not commit or push on your own; propose a commit message instead. Follow Conventional Commits (`feat:`, `docs:`, `test:`).
- Use project-scoped settings inside the repo only; never modify `~/.claude/settings.json`.
- Hooks live in `.claude/hooks/`; the POSIX script runs via `python3 -I`, the Windows twin runs natively in PowerShell. Both must stay fail-open (`onFailure: "continue"`) so a hook bug or missing interpreter cannot block normal work.
- When changing skill/agent behavior, update `docs/1.harness-guide/guide.md` and record evidence in `docs/2.demo-run/run-log.md`.
