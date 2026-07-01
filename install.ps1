# dev-bg - One-Click Installer
# Downloads and configures dev-bg for global profile use

Write-Host "Installing dev-bg Process Manager..." -ForegroundColor Cyan

# Create scripts directory if it doesn't exist
$scriptsDir = "$env:USERPROFILE\Documents\WindowsPowerShell\Scripts"
if (!(Test-Path $scriptsDir)) {
    New-Item -Path $scriptsDir -ItemType Directory -Force | Out-Null
    Write-Host "Created scripts directory: $scriptsDir" -ForegroundColor Green
}

# Download the main script wrapper
$scriptPath = Join-Path $scriptsDir "dev-bg.ps1"
try {
    # Replace URL below with your actual repository distribution target path
    Invoke-WebRequest -Uri "https://gitlab.com/user4302_Projects/coding/powershell/dev-bg/-/raw/main/script/dev-bg.ps1" -OutFile $scriptPath -ErrorAction Stop
    Write-Host "Downloaded dev-bg.ps1 script asset successfully." -ForegroundColor Green
}
catch {
    Write-Host "Error downloading script asset: $_" -ForegroundColor Red
    exit 1
}

# Ensure profile file exists
if (!(Test-Path $PROFILE)) {
    New-Item -Path $PROFILE -ItemType File -Force | Out-Null
    Write-Host "Created new PowerShell profile: $PROFILE" -ForegroundColor Green
}

# Inject dot-sourcing load configuration block to profile if missing
$profileContent = Get-Content $PROFILE -Raw -ErrorAction SilentlyContinue
if ($profileContent -notlike "*dev-bg.ps1*") {
    $loadBlock = @"

# Background Dev Environment Process Manager Module
if (Test-Path "$scriptPath") { . "$scriptPath" }
"@
    Add-Content -Path $PROFILE -Value $loadBlock
    Write-Host "Added dev-bg loader environment to PowerShell profile." -ForegroundColor Green
} else {
    Write-Host "dev-bg mapping setup already configured in profile." -ForegroundColor Yellow
}

# Reload active profile instance
try {
    . $PROFILE
    Write-Host "Reloaded active PowerShell profile context." -ForegroundColor Green
}
catch {
    Write-Host "Warning: Could not auto-reload profile. Restart your terminal session to use 'dev-bg'." -ForegroundColor Yellow
}

Write-Host ""
Write-Host " Installation complete!" -ForegroundColor Green
Write-Host "You can now run 'dev-bg list' or 'dev-bg start' globally." -ForegroundColor Cyan