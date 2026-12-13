#!/usr/bin/env python3
"""PreToolUse gate for the req-metacognition subagent.

Reads Claude Code hook JSON on stdin. Denies an Agent/Task call whose target is
req-metacognition unless the call input contains `human_approval: yes`.

Fail-open: every path exits 0. A bug here must never brick the harness.
stderr is visible with `claude --debug`; set METACOG_GATE_LOG to append to a file.
"""
import json
import os
import re
import sys

TARGET = "req-metacognition"
AGENT_TOOLS = {"Agent", "Task"}
APPROVAL_RE = re.compile(r"human_approval\s*:\s*[\"']?yes", re.IGNORECASE)


def log_error(message):
    sys.stderr.write("[req-metacognition-gate] %s\n" % message)
    path = os.environ.get("METACOG_GATE_LOG", "")
    if path:
        try:
            with open(path, "a", encoding="utf-8") as fh:
                fh.write(message + "\n")
        except OSError:
            pass


def target_name(tool_input):
    # subagent_type is authoritative; the other keys are defensive aliases.
    for key in ("subagent_type", "subagentType", "agent_type", "agentType"):
        value = tool_input.get(key)
        if isinstance(value, str) and value.strip():
            return value.strip()
    return ""


def looks_like_target(tool_input):
    name = target_name(tool_input)
    if name:
        # accept "req-metacognition" and namespaced "plugin:req-metacognition"
        return name.rsplit(":", 1)[-1] == TARGET
    # Fallback only when the structured field is absent.
    for key in ("description", "prompt", "name"):
        value = tool_input.get(key)
        if isinstance(value, str) and TARGET in value:
            return True
    return False


def approved(tool_input):
    def strings(value):
        if isinstance(value, str):
            yield value
        elif isinstance(value, dict):
            for item in value.values():
                yield from strings(item)
        elif isinstance(value, list):
            for item in value:
                yield from strings(item)

    return any(APPROVAL_RE.search(s) for s in strings(tool_input))


def deny(reason):
    print(json.dumps({
        "hookSpecificOutput": {
            "hookEventName": "PreToolUse",
            "permissionDecision": "deny",
            "permissionDecisionReason": reason,
        }
    }))


def main():
    raw = sys.stdin.read()
    if not raw.strip():
        log_error("empty stdin; failing open")
        return 0
    try:
        payload = json.loads(raw)
    except json.JSONDecodeError as exc:
        log_error("invalid JSON on stdin: %s; failing open" % exc)
        return 0

    if payload.get("tool_name") not in AGENT_TOOLS:
        return 0

    tool_input = payload.get("tool_input")
    if not isinstance(tool_input, dict):
        return 0
    if not looks_like_target(tool_input):
        return 0
    if approved(tool_input):
        return 0

    deny(
        "Blocked by the req-metacognition gate: this Agent call targets "
        "'req-metacognition', but its prompt does not contain 'human_approval: yes'. "
        "Do not retry, rephrase, or add the flag on your own. Ask the user first: "
        "state the trigger, the extra token cost, and that the audit may add scope. "
        "Only if the user explicitly approves, re-issue the call with the exact line "
        "'human_approval: yes' in the prompt and record 'metacognition: accepted' "
        "(or 'declined') in the run log."
    )
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except Exception as exc:  # fail open on any bug
        log_error("unexpected error: %r; failing open" % (exc,))
        sys.exit(0)
