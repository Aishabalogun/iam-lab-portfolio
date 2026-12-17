#Requires -Modules Microsoft.Graph.Authentication, Microsoft.Graph.Identity.SignIns
<#
.SYNOPSIS
Read identity risk counts from a Microsoft Entra lab tenant and export a summary CSV.
.DESCRIPTION
Reconstructed from the guided December 8, 2026 lab. The underlying app-only
connection, risky-user and risk-detection queries, and CSV export were verified
in that lab. This exact packaged script has not yet been rerun.
Use only an authorized personal lab tenant and a lab-only app registration with
IdentityRiskyUser.Read.All and IdentityRiskEvent.Read.All application permissions.
Do not use production credentials or commit the resulting CSV.
#>
[CmdletBinding()]
param(
    [Parameter()]
    [string]$OutputPath = (Join-Path $HOME ("IAM-Risk-Report-{0}.csv" -f (Get-Date -Format 'yyyyMMdd-HHmmss')))
)

$ErrorActionPreference = 'Stop'

# Avoid disturbing another Graph session.
if (Get-MgContext) {
    throw 'Open a fresh PowerShell session with no existing Microsoft Graph connection.'
}

$TenantId = Read-Host 'Lab tenant ID'
$ClientId = Read-Host 'Lab application (client) ID'
$Secret = Read-Host 'Temporary lab client secret VALUE' -AsSecureString
$Credential = [System.Management.Automation.PSCredential]::new($ClientId, $Secret)

try {
    Connect-MgGraph -TenantId $TenantId -ClientSecretCredential $Credential -ContextScope Process -ErrorAction Stop
    $context = Get-MgContext
    if (-not $context -or $context.TenantId -ne $TenantId -or $context.AuthType -ne 'AppOnly') {
        throw 'The authenticated context does not match the intended lab tenant and application-only authentication.'
    }

    # Wrap results in arrays to handle zero, one, or multiple records consistently.
    $riskUsers = @(Get-MgRiskyUser -All -ErrorAction Stop)
    $riskDetections = @(Get-MgRiskDetection -All -ErrorAction Stop)

    # Export counts only, never raw user identities or risk-event records.
    $summary = [pscustomobject]@{
        ReportTimeUtc       = [DateTime]::UtcNow.ToString('o')
        RiskyUserCount      = $riskUsers.Count
        RiskDetectionCount  = $riskDetections.Count
    }
    $summary | Export-Csv -LiteralPath $OutputPath -NoTypeInformation -Encoding UTF8 -NoClobber -ErrorAction Stop
    Import-Csv -LiteralPath $OutputPath -ErrorAction Stop
}
finally {
    try {
        if (Get-MgContext) { Disconnect-MgGraph -ErrorAction Stop | Out-Null }
    }
    finally {
        Remove-Variable -Name Credential, Secret -ErrorAction SilentlyContinue
    }
}
