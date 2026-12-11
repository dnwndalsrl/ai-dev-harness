# Run with PowerShell 7. Check the working copy, including new documentation.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$files = @(git -C $root -c core.quotepath=false ls-files --cached --others --exclude-standard)
if ($LASTEXITCODE -ne 0 -or !$files.Count) { throw 'Cannot enumerate Harness files' }
# An unstaged move leaves the old path in the index.
$docs = @($files | Where-Object {
    $_ -like '*.md' -and (Test-Path -LiteralPath (Join-Path $root $_) -PathType Leaf)
})

function Get-RelativeLinks($path) {
    $body = [IO.File]::ReadAllText($path)
    foreach ($match in [regex]::Matches($body, '\[[^\]\r\n]+\]\(([^)\r\n]+)\)')) {
        $target = $match.Groups[1].Value
        if ($target -notmatch '^https?://') { $target }
    }
}

# Also enforce exact casing for copies used on a case-sensitive filesystem.
$links = 0
foreach ($doc in $docs) {
    $path = Join-Path $root $doc
    foreach ($target in (Get-RelativeLinks $path)) {
        $destination = Join-Path (Split-Path -Parent $path) $target
        $relative = [IO.Path]::GetRelativePath($root, $destination).Replace('\', '/')
        if ($relative -cnotin $files -or !(Test-Path -LiteralPath $destination -PathType Leaf)) {
            throw "Unresolved link in ${doc}: $target"
        }
        $links++
    }
}
"Repository Markdown: $($docs.Count) documents, $links resolved local links"

# Exercise the documented copy destinations without writing to a product.
$bootstrap = Get-Content -Raw -Encoding utf8 -LiteralPath (Join-Path $root 'workflows/project-bootstrap.md')
$copies = [regex]::Matches($bootstrap, '(?m)^\| \[`([^`]+)`\]\(\.\./([^\)]+)\) \| `(docs/harness/[^/`]+\.md)` \|')
$sourceFor = @{
    'docs/harness/common.md' = 'templates/global-AGENTS.md'
    'docs/harness/agent-operation.md' = 'policies/agent-operation.md'
    'docs/harness/quality-assurance.md' = 'policies/quality-assurance.md'
}
$destinations = @($copies | ForEach-Object { $_.Groups[3].Value })
if (!$destinations.Count -or (Compare-Object @($sourceFor.Keys) $destinations -CaseSensitive)) {
    throw 'Bootstrap policy destinations do not match the project contract'
}
$scratch = Join-Path ([IO.Path]::GetTempPath()) ("harness-docs-" + [guid]::NewGuid())
$policyDir = Join-Path $scratch 'docs/harness'
$null = New-Item -ItemType Directory -Path $policyDir
try {
    foreach ($copy in $copies) {
        $source = Join-Path $root $copy.Groups[1].Value
        $destination = Join-Path $scratch $copy.Groups[3].Value
        if ($copy.Groups[1].Value -cne $copy.Groups[2].Value -or
            $copy.Groups[1].Value -cne $sourceFor[$copy.Groups[3].Value]) {
            throw "Unexpected source for ${destination}: $source"
        }
        Copy-Item -LiteralPath $source -Destination $destination
        if ((Get-FileHash -LiteralPath $source).Hash -ne (Get-FileHash -LiteralPath $destination).Hash) {
            throw "Policy copy differs: $destination"
        }
    }
    $qa = Get-Content -Raw -Encoding utf8 -LiteralPath (Join-Path $root 'templates/QA.md')
    $qa.Replace('../policies/', 'docs/harness/') | Set-Content -Encoding utf8 -LiteralPath (Join-Path $scratch 'QA.md')
    $copyLinks = 0
    foreach ($file in ($destinations + 'QA.md')) {
        $path = Join-Path $scratch $file
        $targets = @(Get-RelativeLinks $path)
        if ($file -eq 'QA.md' -and ('docs/harness/agent-operation.md' -cnotin $targets -or
            'docs/harness/quality-assurance.md' -cnotin $targets)) {
            throw 'Project QA must link to both local policies'
        }
        foreach ($target in $targets) {
            $resolved = Join-Path (Split-Path -Parent $path) $target
            $relative = [IO.Path]::GetRelativePath($scratch, $resolved).Replace('\', '/')
            if ($relative -cnotin $destinations) { throw "Unresolved copied link in ${file}: $target" }
            $copyLinks++
        }
    }
    "Bootstrap: $($copies.Count) SHA-256 matches, $copyLinks resolved local links in copied policies and QA"
} finally {
    # Only remove the files and empty directories created for this fixture.
    foreach ($file in ($destinations + 'QA.md')) {
        $path = Join-Path $scratch $file
        if (Test-Path -LiteralPath $path) { [IO.File]::Delete($path) }
    }
    foreach ($dir in @($policyDir, (Split-Path -Parent $policyDir), $scratch)) { [IO.Directory]::Delete($dir) }
}
