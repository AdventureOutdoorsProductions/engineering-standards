<#
.SYNOPSIS
    Creates one private AOP repository on GitHub, ready for Claude to open its
    first pull request.

.DESCRIPTION
    Run it on Chris's PC, signed in to GitHub CLI (gh) with the personal
    account. It:
      1. Reads config.local.psd1 and checks that gh is signed in to github.com
         as the account named there, and that the account owns the org. It stops
         if anything differs, so it can never run against another account.
      2. Creates the repository, always PRIVATE, with a one-line README.
      3. Adds the "idea" and "task" labels the org issue forms use.
      4. Only with -IncludeDasFolder: makes the matching folder on the DAS.

    Safe to run twice: it checks each item first and leaves alone anything that
    already exists. It never deletes, overwrites or changes a repository.
    Add -WhatIf for a preview: it runs every check and creates nothing.

    Works in Windows PowerShell 5.1 and PowerShell 7.
    Procedure: processes-and-procedures/new-project-setup.md

.EXAMPLE
    .\tools\New-AopRepo.ps1 -Name shop-notes -Description 'Notes for the shop' -WhatIf

    Preview only. Shows what would be created.

.EXAMPLE
    .\tools\New-AopRepo.ps1 -Name shop-notes -Description 'Notes for the shop'

    Creates the repository and its labels.
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    # Repository name: lowercase words joined by hyphens, named for the domain.
    [Parameter(Mandatory = $true)]
    [ValidateLength(1, 100)]
    [ValidateScript({
        if ($_ -cmatch '^[a-z0-9]+(-[a-z0-9]+)*$') { $true }
        else { throw "'$_' is not a valid name. Use lowercase letters, digits and single hyphens, for example 'ha-config'." }
    })]
    [string]$Name,

    # One line saying what the repository holds. Shown under its name on GitHub.
    # Double quotes are refused: Windows PowerShell 5.1 passes them on wrongly.
    [Parameter(Mandatory = $true)]
    [ValidateLength(1, 350)]
    [ValidateScript({
        if ($_ -match '["\r\n]') { throw 'The description must be one line with no double quotes.' }
        else { $true }
    })]
    [string]$Description,

    # Also make <DasRoot>\<Name>. Use it only when there is a file to put there
    # (output-files.md rule 1: no empty mirrors).
    [switch]$IncludeDasFolder,

    # Path to the local settings. Defaults to config.local.psd1 in the repo root.
    [string]$ConfigPath = (Join-Path (Split-Path $PSScriptRoot -Parent) 'config.local.psd1')
)

$ErrorActionPreference = 'Stop'

# Fixed on purpose: this script only ever works in the AOP organization.
$Org = 'AdventureOutdoorsProductions'
$GitHubHost = 'github.com'

function Invoke-GitHubApi {
    # Runs "gh api" and returns the parsed answer. With -AllowNotFound, a 404
    # returns $null; every other failure stops the script.
    param(
        [Parameter(Mandatory = $true)][string[]]$Arguments,
        [switch]$AllowNotFound
    )
    # Windows PowerShell 5.1 turns text on a program's error stream into a
    # stopping error, so relax that for this one call and use the exit code.
    $ErrorActionPreference = 'Continue'
    $output = & gh api --hostname $GitHubHost @Arguments 2>&1
    $exitCode = $LASTEXITCODE
    $errorText = @($output | Where-Object { $_ -is [System.Management.Automation.ErrorRecord] }) -join "`n"
    $text = @($output | Where-Object { $_ -isnot [System.Management.Automation.ErrorRecord] }) -join "`n"
    $ErrorActionPreference = 'Stop'

    if ($exitCode -ne 0) {
        if ($AllowNotFound -and $errorText -match 'HTTP 404') { return $null }
        throw "GitHub refused 'gh api $($Arguments -join ' ')': $errorText"
    }
    return ($text | ConvertFrom-Json)
}

# --- 1. Checks. Nothing is created in this part. ----------------------------

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw "GitHub CLI (gh) is not installed. In PowerShell, run: winget install --id GitHub.cli"
}
if (-not (Test-Path -LiteralPath $ConfigPath)) {
    throw "Local settings not found: $ConfigPath. Copy config.example.psd1 to config.local.psd1 in the same folder and fill it in."
}
$config = Import-PowerShellDataFile -LiteralPath $ConfigPath
if (-not $config.GitHubLogin) {
    throw "GitHubLogin is not set in $ConfigPath. Set it to your personal GitHub user name."
}

$login = (Invoke-GitHubApi -Arguments @('user')).login
if ($login -ne $config.GitHubLogin) {
    throw "gh is signed in as '$login', but GitHubLogin is '$($config.GitHubLogin)'. Nothing was created. Run: gh auth switch --hostname $GitHubHost"
}
$membership = Invoke-GitHubApi -Arguments @("user/memberships/orgs/$Org") -AllowNotFound
if (-not $membership -or $membership.state -ne 'active' -or $membership.role -ne 'admin') {
    throw "'$login' is not an active owner of $Org. Nothing was created."
}

$dasFolder = $null
if ($IncludeDasFolder) {
    if (-not $config.DasRoot) {
        throw "DasRoot is not set in $ConfigPath. Set it to your AOP-Engineering folder, or leave off -IncludeDasFolder."
    }
    if (-not (Test-Path -LiteralPath $config.DasRoot -PathType Container)) {
        throw "DasRoot does not exist or is not connected: $($config.DasRoot)"
    }
    $dasFolder = Join-Path $config.DasRoot $Name
}

Write-Host "Signed in as $login, owner of $Org."

# --- 2. Repository. ---------------------------------------------------------

$fullName = "$Org/$Name"
$repo = Invoke-GitHubApi -Arguments @("repos/$fullName") -AllowNotFound
if ($repo) {
    # GitHub forwards old names, so make sure this is the repository we asked for.
    if ($repo.full_name -ne $fullName) {
        throw "'$fullName' was renamed to '$($repo.full_name)'. Pick another name."
    }
    if (-not $repo.private) {
        throw "'$fullName' already exists and is PUBLIC. Nothing was changed. Check it before going on."
    }
    Write-Host "[exists]  Repository $fullName (private)"
}
elseif ($PSCmdlet.ShouldProcess($fullName, 'Create private GitHub repository')) {
    $repo = Invoke-GitHubApi -Arguments @(
        '--method', 'POST', "orgs/$Org/repos",
        '-f', "name=$Name",
        '-f', "description=$Description",
        '-F', 'private=true',
        '-F', 'auto_init=true'
    )
    if (-not $repo.private) { throw "$fullName was created but is not private. Fix it now: $($repo.html_url)/settings" }
    Write-Host "[created] Repository $fullName (private)"
}
if ($repo -and $repo.default_branch -ne 'main') {
    Write-Warning "The default branch is '$($repo.default_branch)', not 'main'. Rename it on the GitHub website before the first pull request."
}

# --- 3. Labels used by the org issue forms. ---------------------------------

$labels = @(
    @{ Name = 'idea'; Color = 'fbca04'; Description = 'A new idea to consider' }
    @{ Name = 'task'; Color = '0e8a16'; Description = 'A piece of work to do' }
)
foreach ($label in $labels) {
    $existing = $null
    if ($repo) {
        $existing = Invoke-GitHubApi -Arguments @("repos/$fullName/labels/$($label.Name)") -AllowNotFound
    }
    if ($existing) {
        Write-Host "[exists]  Label $($label.Name)"
    }
    elseif ($PSCmdlet.ShouldProcess("$fullName label '$($label.Name)'", 'Create label')) {
        $null = Invoke-GitHubApi -Arguments @(
            '--method', 'POST', "repos/$fullName/labels",
            '-f', "name=$($label.Name)",
            '-f', "color=$($label.Color)",
            '-f', "description=$($label.Description)"
        )
        Write-Host "[created] Label $($label.Name)"
    }
}

# --- 4. DAS folder, only when asked for. ------------------------------------

if ($dasFolder) {
    if (Test-Path -LiteralPath $dasFolder -PathType Container) {
        Write-Host "[exists]  DAS folder $dasFolder"
    }
    elseif ($PSCmdlet.ShouldProcess($dasFolder, 'Create DAS folder')) {
        $null = New-Item -ItemType Directory -Path $dasFolder
        Write-Host "[created] DAS folder $dasFolder"
    }
}

if ($WhatIfPreference) {
    Write-Host 'Preview only: nothing was created.'
}
else {
    Write-Host "Done: https://$GitHubHost/$fullName"
}
