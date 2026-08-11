param(
    [Parameter(Mandatory = $true)]
    [string]$DirectName,

    [Parameter(Mandatory = $true)]
    [string]$StudentId,

    [Parameter(Mandatory = $true)]
    [string]$LocalUsername,

    [Parameter(Mandatory = $true)]
    [string]$OverallInstructionsPath,

    [Parameter(Mandatory = $true)]
    [string]$ExecutionBaselinePath,

    [string]$ProjectRoot
)

$ErrorActionPreference = "Stop"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$outputRoot = $PSScriptRoot
$repoRoot = (Resolve-Path (Join-Path $outputRoot "../..")).Path
if ([string]::IsNullOrWhiteSpace($ProjectRoot)) {
    $ProjectRoot = (Resolve-Path (Join-Path $repoRoot "../..")).Path
}

function Get-NormalizedText {
    param([string]$Path)
    return ([System.IO.File]::ReadAllText($Path, [System.Text.Encoding]::UTF8) -replace "`r`n", "`n" -replace "`r", "`n")
}

function Get-Sha256Text {
    param([string]$Text)
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try {
        $bytes = $utf8NoBom.GetBytes($Text)
        return ([System.BitConverter]::ToString($sha.ComputeHash($bytes))).Replace("-", "")
    }
    finally {
        $sha.Dispose()
    }
}

function Get-PhysicalLineCount {
    param([string]$Text)
    if ($Text.Length -eq 0) {
        return 0
    }
    $count = ([regex]::Matches($Text, "`n")).Count
    if (-not $Text.EndsWith("`n")) {
        $count += 1
    }
    return $count
}

function Protect-StrictPrivacy {
    param([string]$Text)

    $result = $Text
    $result = $result.Replace($ProjectRoot, "<PROJECT_ROOT>")
    $result = $result.Replace($ProjectRoot.Replace("\", "/"), "<PROJECT_ROOT>")
    $result = [regex]::Replace($result, '(?i)[A-Z]:\\sea life\\[^\\\r\n"]+\\\u6211\u7684\u8D44\u6599\u5E93\\\u79C1\u4EBA\u8D44\u6599\u5E93\\\u5927\u521B\u76F8\u5173', '<PROJECT_ROOT>')
    $result = [regex]::Replace($result, '(?i)[A-Z]:\\sea life\\[^\\\r\n"]+\\\u6211\u7684\u8D44\u6599\u5E93\\\u79C1\u4EBA\u8D44\u6599\u5E93\\\u6BD5\u4E1A\u76F8\u5173\\\u7B54\u8FA9\u76F8\u5173\\\u7EC8\u7A3F\u6253\u5370', '<PRIVATE_THESIS_ROOT>')
    $windowsUserRoot = [System.IO.Path]::Combine(("C:" + [System.IO.Path]::DirectorySeparatorChar), "Users", $LocalUsername)
    $result = $result.Replace($windowsUserRoot, "<USER_HOME>")
    $result = $result.Replace("C:/Users/$LocalUsername", "<USER_HOME>")
    $result = $result.Replace($StudentId, "[STUDENT_ID]")
    $result = $result.Replace($DirectName, "[AUTHOR]")
    $result = $result.Replace($LocalUsername, "[LOCAL_USERNAME]")
    $result = $result.Replace("5020_2", "[CURRENT_PATH_TAG]")
    $result = $result.Replace("2218", "[OLD_PATH_TAG]")
    $result = [regex]::Replace($result, '(?i)[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}', '[EMAIL_REDACTED]')
    return $result
}

$sourceRoot = $ProjectRoot
$checkpointRoot = Join-Path $sourceRoot "paper/english_conversion_20260709/change_checkpoints/20260811_defensive_writing"
$sources = @(
    @{ Label = "current project AGENTS"; Source = (Join-Path $sourceRoot "AGENTS.md"); Target = "current_stack/project_AGENTS_current_limited_redaction.md" },
    @{ Label = "current overall instructions"; Source = $OverallInstructionsPath; Target = "current_stack/overall_instructions_limited_redaction.txt" },
    @{ Label = "current Codex execution baseline"; Source = $ExecutionBaselinePath; Target = "current_stack/codex_execution_baseline_limited_redaction.txt" },
    @{ Label = "current active revision control"; Source = (Join-Path $sourceRoot "paper/english_conversion_20260709/revision_control_active.txt"); Target = "current_stack/revision_control_active.txt" },
    @{ Label = "CS-01 migration map"; Source = (Join-Path $sourceRoot "paper/english_conversion_20260709/revision_control_active_mapping.json"); Target = "current_stack/revision_control_active_mapping.json" },
    @{ Label = "current writing conventions"; Source = (Join-Path $sourceRoot ".claude/references/writing-conventions.md"); Target = "current_stack/writing_conventions_current_limited_redaction.md" },
    @{ Label = "CS-01 checkpoint"; Source = (Join-Path $checkpointRoot "CS-01.checkpoint.json"); Target = "execution/CS-01.checkpoint.json" },
    @{ Label = "CS-01 rollback patch"; Source = (Join-Path $checkpointRoot "CS-01.rollback.patch"); Target = "execution/CS-01.rollback.patch" },
    @{ Label = "CS-03 checkpoint"; Source = (Join-Path $checkpointRoot "CS-03.checkpoint.json"); Target = "execution/CS-03.checkpoint.json" },
    @{ Label = "CS-03 rollback patch"; Source = (Join-Path $checkpointRoot "CS-03.rollback.patch"); Target = "execution/CS-03.rollback.patch" },
    @{ Label = "CS-04 checkpoint"; Source = (Join-Path $checkpointRoot "CS-04.checkpoint.json"); Target = "execution/CS-04.checkpoint.json" },
    @{ Label = "CS-04 rollback patch"; Source = (Join-Path $checkpointRoot "CS-04.rollback.patch"); Target = "execution/CS-04.rollback.patch" },
    @{ Label = "round 1 runner"; Source = (Join-Path $checkpointRoot "run_round1.ps1"); Target = "execution/round1_runner_limited_redaction.ps1" },
    @{ Label = "round 1 prompt"; Source = (Join-Path $checkpointRoot "round1_prompt.txt"); Target = "execution/round1_prompt_limited_redaction.txt" },
    @{ Label = "round 1 schema"; Source = (Join-Path $checkpointRoot "round1_output.schema.json"); Target = "execution/round1_output.schema.json" },
    @{ Label = "round 1 output"; Source = (Join-Path $checkpointRoot "round1_output.json"); Target = "execution/round1_output_limited_redaction.json" },
    @{ Label = "round 1 acceptance"; Source = (Join-Path $checkpointRoot "round1_acceptance.json"); Target = "execution/round1_acceptance.json" },
    @{ Label = "round 2 runner"; Source = (Join-Path $checkpointRoot "run_round2.ps1"); Target = "execution/round2_runner_limited_redaction.ps1" },
    @{ Label = "round 2 prompt"; Source = (Join-Path $checkpointRoot "round2_prompt.txt"); Target = "execution/round2_prompt_limited_redaction.txt" },
    @{ Label = "round 2 schema"; Source = (Join-Path $checkpointRoot "round2_output.schema.json"); Target = "execution/round2_output.schema.json" },
    @{ Label = "round 2 output"; Source = (Join-Path $checkpointRoot "round2_output.json"); Target = "execution/round2_output_limited_redaction.json" },
    @{ Label = "round 2 acceptance"; Source = (Join-Path $checkpointRoot "round2_acceptance.json"); Target = "execution/round2_acceptance.json" }
)

$manifest = @()
foreach ($item in $sources) {
    if (-not (Test-Path -LiteralPath $item.Source)) {
        throw "Missing source: $($item.Label)"
    }

    $sourceText = Get-NormalizedText $item.Source
    $outputText = Protect-StrictPrivacy $sourceText
    $targetPath = Join-Path $outputRoot $item.Target
    $targetDirectory = Split-Path -Parent $targetPath
    [System.IO.Directory]::CreateDirectory($targetDirectory) | Out-Null
    [System.IO.File]::WriteAllText($targetPath, $outputText, $utf8NoBom)

    $manifest += [pscustomobject]@{
        source_label = $item.Label
        target = $item.Target.Replace("\", "/")
        source_physical_lines = Get-PhysicalLineCount $sourceText
        source_bytes_normalized = $utf8NoBom.GetByteCount($sourceText)
        source_sha256_normalized = Get-Sha256Text $sourceText
        output_bytes = $utf8NoBom.GetByteCount($outputText)
        output_sha256 = Get-Sha256Text $outputText
        redaction_marker_count = ([regex]::Matches($outputText, '<PROJECT_ROOT>|<PRIVATE_THESIS_ROOT>|<USER_HOME>|\[AUTHOR\]|\[STUDENT_ID\]|\[LOCAL_USERNAME\]|\[EMAIL_REDACTED\]|\[OLD_PATH_TAG\]|\[CURRENT_PATH_TAG\]')).Count
    }
}

$manifestPath = Join-Path $outputRoot "source_manifest.json"
[System.IO.File]::WriteAllText($manifestPath, (($manifest | ConvertTo-Json -Depth 5) + "`n"), $utf8NoBom)

$allGenerated = Get-ChildItem -LiteralPath $outputRoot -Recurse -File | Where-Object {
    $_.Name -ne "build_post_changeset_evidence.ps1"
}
$forbiddenPatterns = @(
    'sk-[A-Za-z0-9_-]{12,}',
    'gh[pousr]_[A-Za-z0-9_]{20,}',
    'github_pat_[A-Za-z0-9_]{20,}',
    'xox[baprs]-[A-Za-z0-9-]{10,}',
    'AKIA[0-9A-Z]{16}',
    '-----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----',
    '(?i)xsec_token\s*=',
    '(?i)C:\\Users\\',
    [regex]::Escape($DirectName),
    [regex]::Escape($StudentId),
    [regex]::Escape($LocalUsername),
    [regex]::Escape($ProjectRoot)
)
foreach ($pattern in $forbiddenPatterns) {
    foreach ($file in $allGenerated) {
        $text = Get-NormalizedText $file.FullName
        if ([regex]::IsMatch($text, $pattern)) {
            throw "Strict-privacy scan failed for $($file.FullName) with pattern $pattern"
        }
    }
}

Write-Output ("Generated {0} limited-redaction evidence files" -f $sources.Count)
