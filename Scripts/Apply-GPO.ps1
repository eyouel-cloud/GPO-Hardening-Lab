<#
.SYNOPSIS
    Creates a security baseline GPO and links it to a target OU.

.NOTES
    Skeleton script; configure actual settings in GPMC.
#>

Import-Module GroupPolicy

param(
    [string]$GpoName = "Security-Baseline",
    [string]$TargetOu = "OU=Workstations,DC=corp,DC=lab"
)

$gpo = Get-GPO -Name $GpoName -ErrorAction SilentlyContinue
if (-not $gpo) {
    Write-Host "Creating GPO: $GpoName"
    $gpo = New-GPO -Name $GpoName
}
else {
    Write-Host "GPO already exists: $GpoName"
}

Write-Host "Linking GPO to $TargetOu"
New-GPLink -Name $gpo.DisplayName -Target $TargetOu -Enforced $false

Write-Host "Edit '$GpoName' in GPMC to configure detailed security settings."
