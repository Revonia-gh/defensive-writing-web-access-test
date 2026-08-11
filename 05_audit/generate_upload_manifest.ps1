param(
    [string]$RepositoryUrl = "https://github.com/Revonia-gh/defensive-writing-web-access-test",
    [string]$Branch = "agent/add-runtime-evidence"
)

$ErrorActionPreference = "Stop"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$manifestRelative = "05_audit/upload_manifest.md"
$excluded = @($manifestRelative, "ACCESS_TEST.txt")

function Get-Sha256Bytes {
    param([byte[]]$Bytes)
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try {
        return ([System.BitConverter]::ToString($sha.ComputeHash($Bytes))).Replace("-", "")
    }
    finally {
        $sha.Dispose()
    }
}

$rows = @()
foreach ($file in Get-ChildItem -LiteralPath $repoRoot -Recurse -File) {
    if ($file.FullName -like "*\.git\*") {
        continue
    }
    $relative = $file.FullName.Substring($repoRoot.Length + 1).Replace("\", "/")
    if ($excluded -contains $relative) {
        continue
    }
    $text = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)
    $normalized = $text -replace "`r`n", "`n" -replace "`r", "`n"
    $bytes = $utf8NoBom.GetBytes($normalized)
    $rows += [pscustomobject]@{
        Path = $relative
        Bytes = $bytes.Length
        Sha256 = Get-Sha256Bytes $bytes
    }
}

$rows = $rows | Sort-Object Path
$totalBytes = ($rows | Measure-Object -Property Bytes -Sum).Sum
$builder = New-Object System.Text.StringBuilder
[void]$builder.AppendLine("# Public upload manifest")
[void]$builder.AppendLine("")
[void]$builder.AppendLine("## Status")
[void]$builder.AppendLine("")
[void]$builder.AppendLine(("- Target public repository: {0}" -f $RepositoryUrl))
[void]$builder.AppendLine(("- Evidence branch: {0}" -f $Branch))
[void]$builder.AppendLine("- Manifest generated: 2026-08-11")
[void]$builder.AppendLine(("- Included files: {0}; normalized total: {1:N0} bytes." -f $rows.Count, $totalBytes))
[void]$builder.AppendLine("- Hash basis: UTF-8 without BOM, line endings normalized to LF, matching GitHub raw text.")
[void]$builder.AppendLine("- This manifest and ACCESS_TEST.txt are excluded from the hash table.")
[void]$builder.AppendLine("")
[void]$builder.AppendLine("## Scope")
[void]$builder.AppendLine("")
[void]$builder.AppendLine("The package includes the earlier review material, the limited-redaction runtime supplement, and the post-ChangeSet current-stack addendum: complete historical revision control, current control sources, relevant Skills, configuration evidence, exact observed paragraph pairs, executed ChangeSet records, rollback patches, test prompts and outputs, and validation records. Complete Word/PDF manuscripts, raw data, original images, browser sessions, API or access secrets, and direct personal identifiers remain excluded.")
[void]$builder.AppendLine("")
[void]$builder.AppendLine("## Files and SHA-256")
[void]$builder.AppendLine("")
[void]$builder.AppendLine("| File | Bytes | SHA-256 |")
[void]$builder.AppendLine("|---|---:|---|")
foreach ($row in $rows) {
    [void]$builder.AppendLine(("| {0} | {1:N0} | {2} |" -f $row.Path, $row.Bytes, $row.Sha256))
}
[void]$builder.AppendLine("")
[void]$builder.AppendLine("## Publication boundary")
[void]$builder.AppendLine("")
[void]$builder.AppendLine("Only files in this working-tree manifest are intended for the evidence PR. The missing detection-principles.md is represented by a missing-file record, not invented content. The post-ChangeSet addendum records local rule changes and later drift but does not itself change model parameters, Skills or manuscript sources.")

$manifestPath = Join-Path $repoRoot ($manifestRelative.Replace("/", "\"))
[System.IO.File]::WriteAllText($manifestPath, $builder.ToString(), $utf8NoBom)
Write-Output ("Wrote upload manifest for {0} files ({1} normalized bytes)" -f $rows.Count, $totalBytes)
