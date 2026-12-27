<#
.SYNOPSIS
  Dry-run or apply the owner-only GitHub surfaces for the QAT repository.

.DESCRIPTION
  Requires an authenticated `gh` account with admin permission on the target
  repository. The default is a dry run: nothing is changed. Pass -Apply only
  after reading the plan. No token is ever printed.

  This script does not create releases, edit code, or close PRs. Those are
  deliberate human decisions; see docs/launch/GITHUB_UNLOCK.md.

.EXAMPLE
  pwsh -File scripts/github/unlock-repo.ps1
  pwsh -File scripts/github/unlock-repo.ps1 -Apply
#>
[CmdletBinding()]
param(
    [string]$Repo = 'Yousofalali/qat',
    [switch]$Apply,
    [switch]$SkipBranchProtection
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

function Get-JsonFile {
    param([Parameter(Mandatory)][string]$Content)
    $path = Join-Path $env:TEMP ("qat-unlock-{0}.json" -f ([guid]::NewGuid().ToString('N')))
    Set-Content -LiteralPath $path -Value $Content -Encoding UTF8
    return $path
}

function Invoke-GhJson {
    param([string[]]$Arguments)
    $raw = & gh @Arguments 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw ("gh {0} failed: {1}" -f ($Arguments -join ' '), ($raw -join "`n"))
    }
    return ($raw -join "`n")
}

Write-Host "QAT GitHub unlock - dry run / owner apply"
Write-Host ("repo: {0}" -f $Repo)

$repoJson = Invoke-GhJson @('api', "repos/$Repo")
$repoInfo = $repoJson | ConvertFrom-Json
$admin = [bool]$repoInfo.permissions.admin
$viewer = (Invoke-GhJson @('api', 'user')) | ConvertFrom-Json

if (-not $admin) {
    Write-Warning "The authenticated gh account does not have admin permission on $Repo."
    Write-Warning "Nothing can be changed until an owner authenticates (gh auth login) or runs this script."
    Write-Host ("authenticated account: {0}" -f $viewer.login)
}

$topics = @($repoInfo.topics) + @(
    'agent-receipts',
    'mcp-security',
    'sandbox',
    'scitt',
    'provenance',
    'effect-gate',
    'human-in-the-loop',
    'agent-governance'
) | Select-Object -Unique

$repoPatch = @{
    has_discussions        = $true
    allow_merge_commit     = $false
    allow_squash_merge     = $true
    allow_rebase_merge     = $true
    delete_branch_on_merge = $true
    allow_auto_merge       = $true
} | ConvertTo-Json -Compress

$securityPatch = @{
    security_and_analysis = @{
        secret_scanning = @{ status = 'enabled' }
        secret_scanning_push_protection = @{ status = 'enabled' }
        secret_scanning_non_provider_patterns = @{ status = 'enabled' }
    }
} | ConvertTo-Json -Depth 6 -Compress

$checks = @(
    'Rust workspace + Python contract tests',
    'Linux x64 build + CLI verification (ubuntu-24.04)',
    'Verifier conformance + wasm rebuild',
    'Recorded bench run, claims register, fixture lock',
    'Common evidence verifier + wasm32-wasip1',
    'CHANGELOG entries kept, no internal files'
)

$protection = @{
    required_status_checks = @{
        strict   = $true
        contexts = $checks
    }
    enforce_admins = $false
    required_pull_request_reviews = @{
        dismiss_stale_reviews           = $true
        require_code_owner_reviews      = $false
        required_approving_review_count = 0
        require_last_push_approval      = $false
    }
    restrictions = $null
    required_linear_history = $true
    allow_force_pushes = $false
    allow_deletions = $false
    required_conversation_resolution = $true
    lock_branch = $false
    allow_fork_syncing = $true
} | ConvertTo-Json -Depth 8 -Compress

$plan = @(
    [pscustomobject]@{ Surface = 'Discussions'; Action = 'Enable GitHub Discussions' }
    [pscustomobject]@{ Surface = 'Merge settings'; Action = 'Squash/rebase only; auto-delete merged branches; auto-merge on' }
    [pscustomobject]@{ Surface = 'Topics'; Action = ("Extend topics to {0} tags" -f $topics.Count) }
    [pscustomobject]@{ Surface = 'Security'; Action = 'Enable vulnerability alerts, secret scanning, push protection' }
    [pscustomobject]@{ Surface = 'Branch protection'; Action = ("Protect main; require {0} checks + linear history + conversation resolution" -f $checks.Count) }
)
$plan | Format-Table -AutoSize

if (-not $Apply) {
    Write-Host ""
    Write-Host "DRY RUN: nothing was changed. Re-run with -Apply using an owner account."
    Write-Host "The checks in branch protection match the observed required job names on main at the time this script was written."
    exit 0
}

if (-not $admin) {
    throw "Refusing to apply: the active gh account is not an admin of $Repo."
}

Write-Host "Applying..."

$repoPatchFile = Get-JsonFile $repoPatch
$securityPatchFile = Get-JsonFile $securityPatch
$topicsFile = Get-JsonFile ((@{ names = $topics } | ConvertTo-Json -Compress))
$protectionFile = Get-JsonFile $protection

try {
    Invoke-GhJson @('api', '--method', 'PATCH', "repos/$Repo", '--input', $repoPatchFile) | Out-Null
    Write-Host "  [ok] repository settings"

    Invoke-GhJson @('api', '--method', 'PUT', "repos/$Repo/topics", '--input', $topicsFile) | Out-Null
    Write-Host "  [ok] topics"

    Invoke-GhJson @('api', '--method', 'PUT', "repos/$Repo/vulnerability-alerts") | Out-Null
    Write-Host "  [ok] vulnerability alerts"

    try {
        Invoke-GhJson @('api', '--method', 'PATCH', "repos/$Repo", '--input', $securityPatchFile) | Out-Null
        Write-Host "  [ok] secret scanning and push protection"
    } catch {
        Write-Warning ("security_and_analysis update returned an error (the repo may not expose that field): {0}" -f $_.Exception.Message)
    }

    try {
        $codeScan = @{ state = 'configured'; query_suite = 'default' } | ConvertTo-Json -Compress
        $codeScanFile = Get-JsonFile $codeScan
        Invoke-GhJson @('api', '--method', 'PATCH', "repos/$Repo/code-scanning/default-setup", '--input', $codeScanFile) | Out-Null
        Write-Host "  [ok] CodeQL default setup"
    } catch {
        Write-Warning ("CodeQL default setup was not applied; configure it in Settings > Code security: {0}" -f $_.Exception.Message)
    }

    if (-not $SkipBranchProtection) {
        try {
            Invoke-GhJson @('api', '--method', 'PUT', "repos/$Repo/branches/main/protection", '--input', $protectionFile) | Out-Null
            Write-Host "  [ok] branch protection on main"
        } catch {
            Write-Warning ("Branch protection was not applied: {0}" -f $_.Exception.Message)
        }
    }
} finally {
    foreach ($file in @($repoPatchFile, $securityPatchFile, $topicsFile, $protectionFile)) {
        if ($file -and (Test-Path -LiteralPath $file)) {
            Remove-Item -LiteralPath $file -Force -ErrorAction SilentlyContinue
        }
    }
}

Write-Host ""
Write-Host "Done. Re-run without -Apply to inspect, or open the repository settings to verify."
Write-Host "Still owner-manual: enable Sponsors if desired, publish v2.5.1 / the Aegis preview, close stale PRs, submit the plugin to marketplaces."
