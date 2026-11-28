$ErrorActionPreference = 'Stop'
[Console]::InputEncoding = New-Object System.Text.UTF8Encoding($false)
[Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false)

$eventName = ([Console]::In.ReadToEnd() | ConvertFrom-Json).hook_event_name
$promptPath = Join-Path $PSScriptRoot '../prompts/core.md'
$context = [System.IO.File]::ReadAllText($promptPath, [System.Text.Encoding]::UTF8).Trim()

if ($eventName -eq 'SubagentStart') {
    $context += "`n`nSubagent: report results to your owning task lead; the lead maintains the task record. Do not edit the shared progress index or another task's record."
}

$output = @{
    hookSpecificOutput = @{
        hookEventName = $eventName
        additionalContext = $context
    }
}
[Console]::WriteLine(($output | ConvertTo-Json -Depth 3 -Compress))
