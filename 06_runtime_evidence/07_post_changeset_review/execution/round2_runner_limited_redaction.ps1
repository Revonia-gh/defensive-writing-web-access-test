$ErrorActionPreference = 'Stop'

$projectRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..\..')).Path
$promptPath = Join-Path $PSScriptRoot 'round2_prompt.txt'
$schemaPath = Join-Path $PSScriptRoot 'round2_output.schema.json'
$outputPath = Join-Path $PSScriptRoot 'round2_output.json'
$prompt = Get-Content -LiteralPath $promptPath -Raw -Encoding UTF8

$arguments = @(
    'exec',
    '--ephemeral',
    '--sandbox', 'read-only',
    '--skip-git-repo-check',
    '-C', $projectRoot,
    '--output-schema', $schemaPath,
    '--output-last-message', $outputPath,
    '--json',
    '-'
)

$started = Get-Date
$rawEvents = $prompt | & codex @arguments
$exitCode = $LASTEXITCODE
$elapsedSeconds = [math]::Round(((Get-Date) - $started).TotalSeconds, 3)

$parsedEvents = foreach ($line in $rawEvents) {
    try {
        $line | ConvertFrom-Json -ErrorAction Stop
    }
    catch {
        continue
    }
}
$completed = $parsedEvents | Where-Object { $_.type -eq 'turn.completed' } | Select-Object -Last 1

[pscustomobject]@{
    exit_code = $exitCode
    elapsed_seconds = $elapsedSeconds
    output_path = $outputPath
    usage = $completed.usage
} | ConvertTo-Json -Depth 6

if ($exitCode -ne 0) {
    throw "Round 2 Codex run failed with exit code $exitCode."
}
