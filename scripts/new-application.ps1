[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Company,

    [Parameter(Mandatory = $true)]
    [string]$Role,

    [ValidateSet('en', 'da')]
    [string]$Language = 'en',

    [ValidateSet('backend-engineering', 'frontend-engineering', 'platform-infra', 'data-engineering', 'data-analytics', 'data-science', 'machine-learning', 'communicator-teacher', 'general')]
    [string]$Track = 'general',

    [string]$Date = (Get-Date -Format 'yyyy-MM-dd'),

    [string]$Deadline,

    [string]$Status = 'draft',

    [string]$JobAdPath
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Convert-ToAsciiSlug {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Text
    )

    $working = $Text.Trim()
    if ([string]::IsNullOrWhiteSpace($working)) {
        throw 'Slug input cannot be empty.'
    }

    $replacements = @(
        @(([string][char]0x00E6), 'ae'),
        @(([string][char]0x00C6), 'Ae'),
        @(([string][char]0x00F8), 'oe'),
        @(([string][char]0x00D8), 'Oe'),
        @(([string][char]0x00E5), 'aa'),
        @(([string][char]0x00C5), 'Aa'),
        @('&', 'and'),
        @('+', 'plus')
    )

    foreach ($replacement in $replacements) {
        $working = $working.Replace($replacement[0], $replacement[1])
    }

    $decomposed = $working.Normalize([Text.NormalizationForm]::FormD)
    $builder = New-Object System.Text.StringBuilder

    foreach ($char in $decomposed.ToCharArray()) {
        $category = [Globalization.CharUnicodeInfo]::GetUnicodeCategory($char)
        if ($category -ne [Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$builder.Append($char)
        }
    }

    $ascii = $builder.ToString().Normalize([Text.NormalizationForm]::FormC)
    $ascii = [regex]::Replace($ascii, '[^A-Za-z0-9]+', '-')
    $ascii = [regex]::Replace($ascii, '-{2,}', '-').Trim('-')

    if ([string]::IsNullOrWhiteSpace($ascii)) {
        throw "Could not create a folder-safe slug from '$Text'."
    }

    return $ascii
}

try {
    [void][datetime]::ParseExact($Date, 'yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture)
}
catch {
    throw "Date must use the format yyyy-MM-dd. Received: $Date"
}

if ($Deadline) {
    try {
        [void][datetime]::ParseExact($Deadline, 'yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture)
    }
    catch {
        throw "Deadline must use the format yyyy-MM-dd. Received: $Deadline"
    }
    $deadlineValue = $Deadline
}
else {
    $deadlineValue = '[VERIFY]'
}

$workspaceRoot = Split-Path -Parent $PSScriptRoot
$year = $Date.Substring(0, 4)
$companySlug = Convert-ToAsciiSlug -Text $Company
$roleSlug = Convert-ToAsciiSlug -Text $Role
$relativeAppPath = Join-Path (Join-Path (Join-Path 'data' 'applications') $year) "${Date}_${companySlug}_${roleSlug}"
$applicationRoot = Join-Path $workspaceRoot $relativeAppPath

if (Test-Path -LiteralPath $applicationRoot) {
    throw "Application folder already exists: $applicationRoot"
}

$requiredTemplatePaths = @(
    (Join-Path $workspaceRoot "templates\cv\baselines\${Language}_main.tex"),
    (Join-Path $workspaceRoot "templates\cover-letter\baselines\${Language}_main.tex"),
    (Join-Path $workspaceRoot 'templates\cv\bubblecv.sty'),
    (Join-Path $workspaceRoot 'templates\cv\resources')
)

foreach ($path in $requiredTemplatePaths) {
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Required template path is missing: $path"
    }
}

$subfolders = @('job-ad', 'notes', 'cv', 'cover-letter', 'exports', 'meta')
foreach ($folder in $subfolders) {
    New-Item -ItemType Directory -Path (Join-Path $applicationRoot $folder) -Force | Out-Null
}

$cvTemplate = Join-Path $workspaceRoot "templates\cv\baselines\${Language}_main.tex"
$coverLetterTemplate = Join-Path $workspaceRoot "templates\cover-letter\baselines\${Language}_main.tex"
$cvRoot = Join-Path $applicationRoot 'cv'

Copy-Item -LiteralPath (Join-Path $workspaceRoot 'templates\cv\bubblecv.sty') -Destination (Join-Path $cvRoot 'bubblecv.sty')
Copy-Item -LiteralPath (Join-Path $workspaceRoot 'templates\cv\resources') -Destination (Join-Path $cvRoot 'resources') -Recurse
Copy-Item -LiteralPath $cvTemplate -Destination (Join-Path $cvRoot 'main.tex')
Copy-Item -LiteralPath $coverLetterTemplate -Destination (Join-Path $applicationRoot 'cover-letter\main.tex')

$jobAdDestination = Join-Path $applicationRoot 'job-ad\original.txt'
if ($JobAdPath) {
    if (-not (Test-Path -LiteralPath $JobAdPath -PathType Leaf)) {
        throw "Job ad source file does not exist: $JobAdPath"
    }

    $jobAdExtension = [IO.Path]::GetExtension($JobAdPath)
    if ([string]::IsNullOrWhiteSpace($jobAdExtension)) {
        $jobAdDestination = Join-Path $applicationRoot 'job-ad\original'
    }
    else {
        $jobAdDestination = Join-Path $applicationRoot ("job-ad\original" + $jobAdExtension)
    }

    Copy-Item -LiteralPath $JobAdPath -Destination $jobAdDestination
}
else {
    @"
Paste the job ad here or replace this file with the original source.

Company: $Company
Role: $Role
Language: $Language
Track: $Track
"@ | Set-Content -LiteralPath $jobAdDestination -Encoding UTF8
}

@"
# Job Ad — $Company $Role

- **Company:** $Company
- **Role:** $Role
- **Team:** [ADD DETAIL]
- **Location:** [ADD DETAIL]
- **Type:** [ADD DETAIL]
- **Seniority:** [ADD DETAIL]
- **Industry:** [ADD DETAIL]
- **Deadline:** $deadlineValue
- **Language:** $Language
- **Contact:** [ADD DETAIL]
- **Submission:** [ADD DETAIL]

## Domain context

[ADD DETAIL]

## Focus areas (responsibilities)

- [ADD KEY RESPONSIBILITY]
- [ADD KEY RESPONSIBILITY]
- [ADD KEY RESPONSIBILITY]

## Requirements

- [ADD KEY REQUIREMENT]
- [ADD KEY REQUIREMENT]
- [ADD KEY REQUIREMENT]

## What they offer

- [ADD DETAIL]

## Submission rules

- [ADD DETAIL]
"@ | Set-Content -LiteralPath (Join-Path $applicationRoot 'job-ad\ad.md') -Encoding UTF8

@"
# Requirements

## Extracted requirements

- [Add key requirement]
- [Add key requirement]
- [Add key requirement]

## Keywords

- [Add keyword]
- [Add keyword]
- [Add keyword]

## Risks or gaps to verify

- [VERIFY]
"@ | Set-Content -LiteralPath (Join-Path $applicationRoot 'notes\requirements.md') -Encoding UTF8

@"
# Tailoring Notes

## Chosen angle

- Track: $Track
- Language: $Language

## Main proof points

- [Add proof point]
- [Add proof point]
- [Add proof point]

## Optional sections to include

- [Add section]

## Public GitHub material to consider

- [Add public repo or write none]
"@ | Set-Content -LiteralPath (Join-Path $applicationRoot 'notes\tailoring.md') -Encoding UTF8

@"
# Application Metadata

- Date: $Date
- Deadline: $deadlineValue
- Company: $Company
- Role: $Role
- Language: $Language
- Track: $Track
- Status: $Status

## Files

- Job ad: $(Split-Path -Leaf $jobAdDestination)
- CV: cv/main.tex
- Cover letter: cover-letter/main.tex

## Main evidence used

- [Add source material]
- [Add source material]

## Notes

- Created with scripts/new-application.ps1
"@ | Set-Content -LiteralPath (Join-Path $applicationRoot 'meta\application.md') -Encoding UTF8

$applicationJson = [ordered]@{
    date = $Date
    deadline = if ($Deadline) { $Deadline } else { $null }
    company = $Company
    role = $Role
    language = $Language
    track = $Track
    status = $Status
    root = $relativeAppPath.Replace('\', '/')
    job_ad_file = ('job-ad/' + (Split-Path -Leaf $jobAdDestination))
    cv_file = 'cv/main.tex'
    cover_letter_file = 'cover-letter/main.tex'
}

$applicationJson |
    ConvertTo-Json -Depth 4 |
    Set-Content -LiteralPath (Join-Path $applicationRoot 'meta\application.json') -Encoding UTF8

@"
# Exports

Store compiled PDFs and final submission files here.
"@ | Set-Content -LiteralPath (Join-Path $applicationRoot 'exports\README.md') -Encoding UTF8

Write-Host "Created application folder:" -ForegroundColor Green
Write-Host $applicationRoot
