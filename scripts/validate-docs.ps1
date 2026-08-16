$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$files = Get-ChildItem -Path $root -Filter "*.md" -File -Recurse |
    Where-Object { $_.FullName -notmatch '[\\/](node_modules|\.git)[\\/]' }

$errors = [System.Collections.Generic.List[string]]::new()
$semver = '^(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)$'
$date = '^\d{4}-\d{2}-\d{2}$'
$allowedStatuses = @("draft", "in-review", "approved", "deprecated", "superseded")

foreach ($file in $files) {
    $content = Get-Content -Path $file.FullName -Raw
    $relative = $file.FullName.Replace("$root\", "")

    if ($content -notmatch '(?s)^---\r?\n(.*?)\r?\n---') {
        $errors.Add("${relative}: missing YAML frontmatter")
        continue
    }

    $frontmatter = $Matches[1]
    foreach ($field in @("title", "version", "status", "updated", "owners")) {
        if ($frontmatter -notmatch "(?m)^${field}:") {
            $errors.Add("${relative}: missing '${field}'")
        }
    }

    if ($frontmatter -match '(?m)^version:\s*(\S+)\s*$') {
        if ($Matches[1] -notmatch $semver) {
            $errors.Add("${relative}: invalid SemVer '$($Matches[1])'")
        }
    }

    if ($frontmatter -match '(?m)^updated:\s*(\S+)\s*$') {
        if ($Matches[1] -notmatch $date) {
            $errors.Add("${relative}: invalid updated date '$($Matches[1])'")
        }
    }

    if ($frontmatter -match '(?m)^status:\s*(\S+)\s*$') {
        if ($Matches[1] -notin $allowedStatuses) {
            $errors.Add("${relative}: invalid status '$($Matches[1])'")
        }
    }

    $links = [regex]::Matches($content, '\[[^\]]+\]\(([^)]+)\)')
    foreach ($match in $links) {
        $link = $match.Groups[1].Value.Trim()
        if ($link -match '^(https?://|mailto:|#)' -or $link.Length -eq 0) {
            continue
        }

        $pathPart = $link.Split("#")[0]
        $localTarget = Join-Path $file.DirectoryName $pathPart
        $rootTarget = Join-Path $root $pathPart
        if (-not (Test-Path $localTarget) -and -not (Test-Path $rootTarget)) {
            $errors.Add("${relative}: broken local link '$link'")
        }
    }
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Host "Documentation validation passed: $($files.Count) Markdown files."
