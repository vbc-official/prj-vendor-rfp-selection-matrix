<#
.SYNOPSIS
PowerShell runner for standalone skill repository prj-vendor-rfp-selection-matrix.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/prj-vendor-rfp-selection-matrix'
)

$ErrorActionPreference = 'Stop'
$SkillId = '439'
$SkillSlug = 'prj-vendor-rfp-selection-matrix'
$RepoUrl = 'https://github.com/vbc-official/prj-vendor-rfp-selection-matrix.git'

$RequiredInputs = @(
    @{ Field = 'Business & Technical Requirements'; Detail = 'Must-have functional capabilities, integrations, and scale needs.' },
    @{ Field = 'Budget & Contract Horizon'; Detail = 'Target annual budget, 3-year TCO ceiling, and desired contract term.' },
    @{ Field = 'Compliance & Security Gates'; Detail = 'SOC 2, GDPR/HIPAA, SSO/SAML, SLA uptime, and data residency rules.' },
    @{ Field = 'Evaluation Committee'; Detail = 'Stakeholders from Ops, IT/Security, Finance, and End-Users.' }
)
$Checklist = @(
    'Locked Weighted Scoring Matrix (criteria, weights totaling 100%, 1-5 scoring anchors).',
    'Standardized RFP Questionnaire & Demo Workflow Script.',
    '3-Year TCO Comparison Workbook.',
    'Vendor Selection Decision Memo with security/legal sign-off.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Weighted Vendor Evaluation Matrices and Procurement Due Diligence'
            Category = 'Operations, Projects & Leadership'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
