param(
    [Parameter(Mandatory = $true)]
    [string]$WorkspaceRoot,

    [Parameter(Mandatory = $true)]
    [string]$RepositoryRoot,

    [Parameter(Mandatory = $true)]
    [string]$HumanizationEvidenceRoot,

    [Parameter(Mandatory = $true)]
    [string]$PersonalName,

    [Parameter(Mandatory = $true)]
    [string]$StudentId,

    [string]$NameVariant = "",

    [string]$RomanizedNameVariant = "",

    [string]$AuthorInitials = "",

    [string[]]$AdditionalPrivatePaths = @()
)

$ErrorActionPreference = "Stop"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$outputRoot = Join-Path $RepositoryRoot "06_runtime_evidence"

function Normalize-ForOutput {
    param(
        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$Text
    )

    $normalized = $Text -replace "`r`n", "`n" -replace "`r", "`n"
    while ($normalized.EndsWith("`n`n")) {
        $normalized = $normalized.Substring(0, $normalized.Length - 1)
    }
    if (-not $normalized.EndsWith("`n")) {
        $normalized += "`n"
    }
    return $normalized
}

function Write-Utf8NoBom {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path,
        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$Text
    )

    $parent = Split-Path -Parent $Path
    if (-not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    $normalized = Normalize-ForOutput $Text
    [System.IO.File]::WriteAllText($Path, $normalized, $utf8NoBom)
}

function Replace-LiteralInsensitive {
    param(
        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$Text,
        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$Value,
        [Parameter(Mandatory = $true)]
        [string]$Replacement
    )

    if ([string]::IsNullOrEmpty($Value)) {
        return $Text
    }
    return [regex]::Replace(
        $Text,
        [regex]::Escape($Value),
        [System.Text.RegularExpressions.MatchEvaluator]{ param($match) $Replacement },
        [System.Text.RegularExpressions.RegexOptions]::IgnoreCase
    )
}

function Protect-PrivateData {
    param(
        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$Text
    )

    $result = $Text

    $result = Replace-LiteralInsensitive $result $WorkspaceRoot "<PROJECT_ROOT>"
    $result = Replace-LiteralInsensitive $result $env:USERPROFILE "<USER_HOME>"

    $privatePathIndex = 0
    foreach ($privatePath in $AdditionalPrivatePaths) {
        if (-not [string]::IsNullOrWhiteSpace($privatePath)) {
            $privatePathIndex += 1
            $result = Replace-LiteralInsensitive $result $privatePath "<PRIVATE_PATH_$privatePathIndex>"
        }
    }

    $result = Replace-LiteralInsensitive $result $StudentId "[STUDENT_ID]"
    $result = Replace-LiteralInsensitive $result $PersonalName "[PERSON_NAME]"
    $result = Replace-LiteralInsensitive $result $NameVariant "[PERSON_NAME_VARIANT]"
    $result = Replace-LiteralInsensitive $result $RomanizedNameVariant "[PERSON_NAME_VARIANT]"
    $result = Replace-LiteralInsensitive $result $AuthorInitials "[AUTHOR_INITIALS]"
    $result = Replace-LiteralInsensitive $result $env:USERNAME "[LOCAL_USER]"

    $result = [regex]::Replace(
        $result,
        "(?i)\b[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}\b",
        "[EMAIL]"
    )
    $result = [regex]::Replace(
        $result,
        "(?i)\b(?:sk-[A-Za-z0-9_-]{16,}|github_pat_[A-Za-z0-9_]{16,}|gh[pousr]_[A-Za-z0-9]{16,}|xox[baprs]-[A-Za-z0-9-]{10,})\b",
        "[REDACTED_SECRET]"
    )
    $result = [regex]::Replace(
        $result,
        '(?im)^(\s*(?:api[_-]?key|access[_-]?token|secret|password)\s*=\s*)(?:"[^"]*"|''[^'']*''|\S+)\s*$',
        '$1"[REDACTED_SECRET]"'
    )
    $result = [regex]::Replace(
        $result,
        "(?is)-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----.*?-----END (?:RSA |EC |OPENSSH )?PRIVATE KEY-----",
        "[REDACTED_PRIVATE_KEY]"
    )

    return $result
}

function Get-PhysicalLineCount {
    param([Parameter(Mandatory = $true)][string]$Text)
    if ($Text.Length -eq 0) {
        return 0
    }
    $normalized = $Text -replace "`r`n", "`n" -replace "`r", "`n"
    $count = ($normalized -split "`n").Count
    if ($normalized.EndsWith("`n")) {
        $count -= 1
    }
    return $count
}

function Get-Sha256Text {
    param([Parameter(Mandatory = $true)][string]$Text)
    $bytes = $utf8NoBom.GetBytes(($Text -replace "`r`n", "`n" -replace "`r", "`n"))
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try {
        return ([System.BitConverter]::ToString($sha.ComputeHash($bytes))).Replace("-", "")
    }
    finally {
        $sha.Dispose()
    }
}

$sources = @(
    [pscustomobject]@{
        Label = "user_AGENTS"
        Source = Join-Path $env:USERPROFILE ".codex\AGENTS.md"
        Output = "01_effective_rules/user_AGENTS_limited_redaction.md"
    },
    [pscustomobject]@{
        Label = "project_AGENTS"
        Source = Join-Path $WorkspaceRoot "AGENTS.md"
        Output = "01_effective_rules/project_AGENTS_limited_redaction.md"
    },
    [pscustomobject]@{
        Label = "writing_conventions"
        Source = Join-Path $WorkspaceRoot ".claude\references\writing-conventions.md"
        Output = "01_effective_rules/writing_conventions_limited_redaction.md"
    },
    [pscustomobject]@{
        Label = "revision_control"
        Source = Join-Path $WorkspaceRoot "paper\english_conversion_20260709\revision_control.txt"
        Output = "02_revision_control/revision_control_limited_redaction.txt"
    },
    [pscustomobject]@{
        Label = "humanizer_skill"
        Source = Join-Path $env:USERPROFILE ".agents\skills\humanizer\SKILL.md"
        Output = "03_skills/humanizer/SKILL.md"
    },
    [pscustomobject]@{
        Label = "academic_humanizer_skill"
        Source = Join-Path $WorkspaceRoot ".agents\skills\academic-humanizer\SKILL.md"
        Output = "03_skills/academic-humanizer/SKILL.md"
    },
    [pscustomobject]@{
        Label = "codex_config"
        Source = Join-Path $env:USERPROFILE ".codex\config.toml"
        Output = "04_configuration/config_limited_redaction.toml"
    },
    [pscustomobject]@{
        Label = "humanization_change_log"
        Source = Join-Path $HumanizationEvidenceRoot "change_log_exact.json"
        Output = "05_reproducible_task/change_log_exact_limited_redaction.json"
    },
    [pscustomobject]@{
        Label = "humanization_verification"
        Source = Join-Path $HumanizationEvidenceRoot "verification_report_exact_fresh.json"
        Output = "05_reproducible_task/verification_report_exact_limited_redaction.json"
    },
    [pscustomobject]@{
        Label = "humanization_provenance"
        Source = Join-Path $HumanizationEvidenceRoot "revision_control_append_candidate_20260804_v2.txt"
        Output = "05_reproducible_task/provenance_record_limited_redaction.txt"
    }
)

$manifest = @()
foreach ($source in $sources) {
    if (-not (Test-Path -LiteralPath $source.Source)) {
        throw "Required source is missing: $($source.Label)"
    }

    $rawBytes = [System.IO.File]::ReadAllBytes($source.Source)
    $rawText = [System.IO.File]::ReadAllText($source.Source, [System.Text.Encoding]::UTF8)
    $safeText = Protect-PrivateData $rawText
    $outputPath = Join-Path $outputRoot ($source.Output -replace "/", "\")
    Write-Utf8NoBom $outputPath $safeText

    $rawHash = (Get-FileHash -LiteralPath $source.Source -Algorithm SHA256).Hash
    $safeNormalized = Normalize-ForOutput $safeText
    $manifest += [pscustomobject]@{
        label = $source.Label
        output = $source.Output
        source_bytes = $rawBytes.Length
        source_physical_lines = Get-PhysicalLineCount $rawText
        source_sha256 = $rawHash
        output_bytes_lf_utf8 = $utf8NoBom.GetByteCount($safeNormalized)
        output_physical_lines = Get-PhysicalLineCount $safeNormalized
        output_sha256_lf_utf8 = Get-Sha256Text $safeNormalized
        redaction_markers = [pscustomobject]@{
            project_root = ([regex]::Matches($safeText, [regex]::Escape("<PROJECT_ROOT>"))).Count
            user_home = ([regex]::Matches($safeText, [regex]::Escape("<USER_HOME>"))).Count
            private_path = ([regex]::Matches($safeText, "<PRIVATE_PATH_[0-9]+>")).Count
            person_name = ([regex]::Matches($safeText, [regex]::Escape("[PERSON_NAME]"))).Count
            person_name_variant = ([regex]::Matches($safeText, [regex]::Escape("[PERSON_NAME_VARIANT]"))).Count
            student_id = ([regex]::Matches($safeText, [regex]::Escape("[STUDENT_ID]"))).Count
            local_user = ([regex]::Matches($safeText, [regex]::Escape("[LOCAL_USER]"))).Count
            author_initials = ([regex]::Matches($safeText, [regex]::Escape("[AUTHOR_INITIALS]"))).Count
            email = ([regex]::Matches($safeText, [regex]::Escape("[EMAIL]"))).Count
            secret = ([regex]::Matches($safeText, [regex]::Escape("[REDACTED_SECRET]"))).Count
            private_key = ([regex]::Matches($safeText, [regex]::Escape("[REDACTED_PRIVATE_KEY]"))).Count
        }
    }
}

$manifestText = $manifest | ConvertTo-Json -Depth 6
Write-Utf8NoBom (Join-Path $outputRoot "source_manifest.json") $manifestText

$safeChangeLogPath = Join-Path $outputRoot "05_reproducible_task\change_log_exact_limited_redaction.json"
$changes = Get-Content -LiteralPath $safeChangeLogPath -Raw -Encoding UTF8 | ConvertFrom-Json

$inputBuilder = New-Object System.Text.StringBuilder
[void]$inputBuilder.AppendLine("# Recorded source paragraphs")
[void]$inputBuilder.AppendLine("")
[void]$inputBuilder.AppendLine("These are the 13 body paragraphs changed in the observed 2026-08-04 humanization run. Paragraph indices are zero-based Word body-paragraph indices.")
foreach ($change in $changes) {
    [void]$inputBuilder.AppendLine("")
    [void]$inputBuilder.AppendLine(("## Paragraph {0}" -f $change.paragraph_index))
    [void]$inputBuilder.AppendLine("")
    [void]$inputBuilder.AppendLine($change.complete_original)
}
Write-Utf8NoBom (Join-Path $outputRoot "05_reproducible_task\input_original.md") $inputBuilder.ToString()

$outputBuilder = New-Object System.Text.StringBuilder
[void]$outputBuilder.AppendLine("# Observed humanized output, 2026-08-04")
[void]$outputBuilder.AppendLine("")
[void]$outputBuilder.AppendLine("These are the exact revised versions of the 13 changed body paragraphs. The historical run is real, but its per-run reasoning-effort setting was not separately logged; do not treat this file as max-specific causal evidence.")
foreach ($change in $changes) {
    [void]$outputBuilder.AppendLine("")
    [void]$outputBuilder.AppendLine(("## Paragraph {0}" -f $change.paragraph_index))
    [void]$outputBuilder.AppendLine("")
    [void]$outputBuilder.AppendLine($change.complete_revision)
}
Write-Utf8NoBom (Join-Path $outputRoot "05_reproducible_task\output_observed_2026-08-04.md") $outputBuilder.ToString()

$caseSpecs = @(
    [pscustomobject]@{
        Id = "case_01"
        Paragraph = 40
        Focus = "Repeated defensive explanation and revision-process narration in Results interpretation."
        Overdefensive = "The original repeats the same warning as an over-ranking risk, a signal-versus-peptide mismatch, and a For this reason explanation of how the manuscript handles the records."
        Required = "Keep Crocodylidae at 0/11, the fact that the FTIR signal did not correspond to target collagen peptides, and the interpretation as a warning rather than a successful screen."
        Decision = "The revision preserves the counterexample and result direction while compressing repeated explanation."
    },
    [pscustomobject]@{
        Id = "case_02"
        Paragraph = 44
        Focus = "Cross-taxon comparison boundary."
        Overdefensive = "The original denies a calibrated series, explains panel differences separately, and then repeats the qualification through Within those constraints and This pattern supports."
        Required = "Keep the different acquisition ranges and reference panels, the prohibition on cross-taxon yield interpretation, and the within-tissue role of AmI/P."
        Decision = "The revision moves the causal boundary forward and retains every substantive limitation."
    },
    [pscustomobject]@{
        Id = "case_03"
        Paragraph = 49
        Focus = "Necessary uncertainty and mechanistic explanation."
        Overdefensive = "No substantive caveat should be removed here; the issue is mainly the staccato sequence and repeated use of degradation burden."
        Required = "Keep temperature as one factor among several, the possible coexistence of high IRSF with residual peptides, and may rather than deterministic causation."
        Decision = "The revision connects the mechanism while preserving evidential strength."
    },
    [pscustomobject]@{
        Id = "case_04"
        Paragraph = 60
        Focus = "Template limitation framing versus a core evidence boundary."
        Overdefensive = "The main limitation and Keeping this distinction explicit avoids overstating are framing layers that add no new scientific information."
        Required = "Keep the absence of local MALDI-TOF-MS data, FTIR as ranking only, and the ban on calling candidates collagen-positive before direct testing."
        Decision = "The revision states the boundary directly without deleting the necessary limitation."
    },
    [pscustomobject]@{
        Id = "case_05"
        Paragraph = 66
        Focus = "Global caveat and explicit judgement in the conclusion."
        Overdefensive = "More cautious, context-specific use is a generic closing that can repeat caution already established elsewhere."
        Required = "Keep that FTIR-ATR does not establish palaeoprotein preservation and that candidate selection must integrate four evidence categories."
        Decision = "The revision states the global boundary once and ends with a dataset-supported prescreen judgement."
    }
)

foreach ($case in $caseSpecs) {
    $change = $changes | Where-Object { $_.paragraph_index -eq $case.Paragraph }
    if ($null -eq $change) {
        throw "Case paragraph was not found in the change log: $($case.Paragraph)"
    }
    $caseRoot = Join-Path $outputRoot ("06_cases\{0}" -f $case.Id)
    Write-Utf8NoBom (Join-Path $caseRoot "original.md") ("# Original`n`n{0}`n" -f $change.complete_original)
    Write-Utf8NoBom (Join-Path $caseRoot "revised.md") ("# Revised`n`n{0}`n" -f $change.complete_revision)
    $notes = @"
# Notes

- Word body paragraph index: $($case.Paragraph) (zero-based).
- Review focus: $($case.Focus)
- Potentially overdefensive element: $($case.Overdefensive)
- Required qualifier or counterexample: $($case.Required)
- Observed revision decision: $($case.Decision)
- Machine checks found no drift in numeric tokens, citations, tables, captions, or media. See ../../05_reproducible_task/verification_report_exact_limited_redaction.json.
"@
    Write-Utf8NoBom (Join-Path $caseRoot "notes.md") $notes
}

$forbidden = @(
    $PersonalName,
    $NameVariant,
    $RomanizedNameVariant,
    $AuthorInitials,
    $StudentId,
    $env:USERNAME,
    $env:USERPROFILE,
    $WorkspaceRoot
) + $AdditionalPrivatePaths

foreach ($file in Get-ChildItem -LiteralPath $outputRoot -Recurse -File) {
    if ($file.Name -eq "build_runtime_evidence.ps1") {
        continue
    }
    $content = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)
    foreach ($needle in $forbidden) {
        if (-not [string]::IsNullOrWhiteSpace($needle) -and $content.IndexOf($needle, [System.StringComparison]::OrdinalIgnoreCase) -ge 0) {
            throw "Forbidden private value remains in $($file.FullName)"
        }
    }
}

Write-Output ("Generated {0} limited-redaction evidence files plus source_manifest.json" -f $manifest.Count)
