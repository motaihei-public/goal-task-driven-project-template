param(
    [Parameter(Mandatory = $true)]
    [string]$DestinationPath,

    [Parameter(Mandatory = $true)]
    [string]$ProjectName
)

$ErrorActionPreference = "Stop"

function Fail([string]$Message) {
    Write-Error $Message
    exit 1
}

if ([string]::IsNullOrWhiteSpace($DestinationPath)) {
    Fail "DestinationPath is required."
}

if ([string]::IsNullOrWhiteSpace($ProjectName)) {
    Fail "ProjectName is required."
}

if ($ProjectName -notmatch '^[A-Za-z0-9]+$') {
    Fail "ProjectName must contain ASCII letters and numbers only. Hyphen, underscore, spaces, and full-width characters are not allowed."
}

function ConvertTo-KebabCase([string]$Value) {
    $withWordBoundaries = [regex]::Replace($Value, '([A-Z]+)([A-Z][a-z])', '$1-$2')
    $withWordBoundaries = [regex]::Replace($withWordBoundaries, '([a-z0-9])([A-Z])', '$1-$2')
    return $withWordBoundaries.ToLowerInvariant()
}

$projectSlug = ConvertTo-KebabCase $ProjectName
$packageRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$templateRoot = Join-Path $packageRoot "templates\project"

if (-not (Test-Path -LiteralPath $templateRoot)) {
    Fail "Template root was not found: $templateRoot"
}

$resolvedDestination = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($DestinationPath)
if (-not (Test-Path -LiteralPath $resolvedDestination)) {
    New-Item -ItemType Directory -Path $resolvedDestination | Out-Null
}

$projectRoot = Join-Path $resolvedDestination $projectSlug
if (Test-Path -LiteralPath $projectRoot) {
    $existing = Get-ChildItem -LiteralPath $projectRoot -Force -ErrorAction SilentlyContinue
    if ($existing) {
        Fail "Project root already exists and is not empty: $projectRoot"
    }
} else {
    New-Item -ItemType Directory -Path $projectRoot | Out-Null
}

$createdDate = Get-Date -Format "yyyy-MM-dd"

Get-ChildItem -LiteralPath $templateRoot -Force | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination $projectRoot -Recurse -Force
}

$textExtensions = @(
    ".md", ".txt", ".ps1", ".cmd", ".yaml", ".yml", ".gitignore"
)

$files = Get-ChildItem -LiteralPath $projectRoot -Recurse -File -Force
foreach ($file in $files) {
    if ($textExtensions -contains $file.Extension -or $file.Name -eq ".gitignore" -or $file.Name -eq ".gitattributes") {
        $content = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8
        $content = $content.Replace("{{PROJECT_NAME}}", $ProjectName)
        $content = $content.Replace("{{PROJECT_SLUG}}", $projectSlug)
        $content = $content.Replace("{{CREATED_DATE}}", $createdDate)
        Set-Content -LiteralPath $file.FullName -Value $content -Encoding UTF8 -NoNewline
    }
}

$git = Get-Command git -ErrorAction SilentlyContinue
if (-not $git) {
    Fail "git command was not found. Install Git or add it to PATH, then rerun."
}

Push-Location $projectRoot
try {
    git init | Out-Host
    git add . | Out-Host
    git commit -m "chore: initialize goal-task project template" | Out-Host
} catch {
    Write-Warning "Initial commit failed, but git repository was initialized: $($_.Exception.Message)"
    Write-Warning "You can configure git user.name/user.email and commit later."
} finally {
    Pop-Location
}

Write-Host "Created project: $projectRoot"
exit 0
