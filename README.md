# req-brainstorm

A requirement-clarification harness for **Claude Code**: one coordinating skill,
14 read-only subagents, 41 internal skills, and a hook that enforces a
human-approval gate.

The goal: before anyone plans or builds, the main agent asks the right questions,
every question is traceable to its source (which agent or lens raised it), and
scope never expands on its own.

## What it does

- **4 core agents** run in parallel for every requirement: MECE, 5W2H, risk, and
  hidden cognition.
- **9 optional lenses** (structure, critical, rootcause, decision, creative,
  logical, systems, probabilistic, razors), selected by requirement type and
  confirmed by the user in the first question turn.
- **A registry** (`lenses.md`) maps `requirement_type` to lenses and defines
  `quick` / `standard` / `deep` presets.
- **A shared output contract**: every finding carries a verbatim
  `requirement_anchor`, `impact_if_wrong`, `uncertainty`, `scope_impact`, a
  suggested question, and a default assumption.
- **A metacognition gate**: `req-metacognition` runs only with
  `human_approval: yes`; a `PreToolUse` hook blocks calls that lack the flag.

## Requirements

- Claude Code **2.1.316** or later (project-scope configuration in `.claude/`).
- **python3** for the hook on macOS/Linux/Git Bash.
- **PowerShell** for the hook on Windows (the `.ps1` variant needs no python).

## Getting started

1. Open Claude Code in this repository.
2. Run `/agents` - you should see 14 `req-*` agents.
3. Run the demo:
   ```
   /req-brainstorm docs/2.demo-run/demo-req.md
   ```
4. Read the concepts and the evidence:
   - `docs/1.harness-guide/guide.md`
   - `docs/2.demo-run/run-log.md`
   - `docs/2.demo-run/refined-requirement.md`

## Layout

| Path | Role |
|---|---|
| `.claude/skills/req-brainstorm/` | Coordinating skill plus the `lenses.md` registry |
| `.claude/skills/req-lens-common/`, `req-output-contract/` | Shared rules and output format for lenses |
| `.claude/skills/fw-*/` | 39 method skills plus 2 shared lens skills, preloaded via each agent's `skills:` list |
| `.claude/agents/req-*.md` | Read-only subagents; never ask the user, never write files |
| `.claude/hooks/` | The `PreToolUse` gate for `req-metacognition` |
| `docs/` | User-facing guide and a real demo run |


## Hook

`.claude/settings.json` wires a `PreToolUse` hook (matcher `Agent|Task`) that
blocks calls to `req-metacognition` when the packet lacks `human_approval: yes`.
Two handlers are registered: `.sh` (macOS/Linux/Git Bash) and `powershell.exe`
(Windows). Both set `onFailure: "continue"` and every script path exits 0, so a
failing hook never blocks normal work.

Note: when you clone and use this repository, the hook runs on your machine.
The hook source lives in `.claude/hooks/` so you can read it first.

## Known limits

- The hook only checks that the flag is present; it cannot prove a human
  actually approved.
- Real preloading of 6 lenses has not been verified in a clean session; see the
  run log.
- Lens question quality has not been evaluated across multiple runs.
- The `.sh` hook is verified on macOS; the PowerShell handler has not been
  verified on Windows.

## License

MIT - see `LICENSE`.
