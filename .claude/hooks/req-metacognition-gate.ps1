# PreToolUse gate for the req-metacognition subagent (Windows / PowerShell).
# Reads Claude Code hook JSON on stdin. Denies an Agent/Task call whose target is
# req-metacognition unless the call input contains `human_approval: yes`.
# Fail-open: every path exits 0, so a bug here never blocks the harness.

$ErrorActionPreference = 'Continue'

function Test-Approval($value) {
    if ($value -is [string]) {
        return $value -match '(?i)human_approval\s*:\s*["'']?yes'
    }
    if ($value -is [System.Collections.IDictionary]) {
        foreach ($v in $value.Values) { if (Test-Approval $v) { return $true } }
        return $false
    }
    if ($value -is [System.Management.Automation.PSCustomObject]) {
        foreach ($p in $value.PSObject.Properties) { if (Test-Approval $p.Value) { return $true } }
        return $false
    }
    if ($value -is [System.Collections.IEnumerable]) {
        foreach ($v in $value) { if (Test-Approval $v) { return $true } }
        return $false
    }
    return $false
}

try {
    $raw = [Console]::In.ReadToEnd()
    if ([string]::IsNullOrWhiteSpace($raw)) { exit 0 }

    try {
        $payload = $raw | ConvertFrom-Json
    } catch {
        [Console]::Error.WriteLine("[req-metacognition-gate] invalid JSON on stdin; failing open")
        exit 0
    }

    if ($payload.tool_name -notin @('Agent', 'Task')) { exit 0 }
    $ti = $payload.tool_input
    if ($null -eq $ti) { exit 0 }

    $name = ''
    foreach ($key in @('subagent_type', 'subagentType', 'agent_type', 'agentType')) {
        $value = $ti.$key
        if ($value -is [string] -and $value.Trim()) { $name = $value.Trim(); break }
    }

    if ($name) {
        if (($name -split ':')[-1] -ne 'req-metacognition') { exit 0 }
    } else {
        $hit = $false
        foreach ($key in @('description', 'prompt', 'name')) {
            $value = $ti.$key
            if ($value -is [string] -and $value -like '*req-metacognition*') { $hit = $true; break }
        }
        if (-not $hit) { exit 0 }
    }

    if (Test-Approval $ti) { exit 0 }

    $reason = "Blocked by the req-metacognition gate: this Agent call targets 'req-metacognition', but its prompt does not contain 'human_approval: yes'. Do not retry, rephrase, or add the flag on your own. Ask the user first: state the trigger, the extra token cost, and that the audit may add scope. Only if the user explicitly approves, re-issue the call with the exact line 'human_approval: yes' in the prompt and record 'metacognition: accepted' (or 'declined') in the run log."
    $out = @{
        hookSpecificOutput = @{
            hookEventName            = 'PreToolUse'
            permissionDecision       = 'deny'
            permissionDecisionReason = $reason
        }
    }
    $out | ConvertTo-Json -Depth 5 -Compress | Write-Output
    exit 0
} catch {
    [Console]::Error.WriteLine("[req-metacognition-gate] unexpected error: $($_.Exception.Message); failing open")
    exit 0
}
