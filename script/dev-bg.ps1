<#
.SYNOPSIS
    Background Development Process Manager for Windows PowerShell.
.DESCRIPTION
    Spins up, tracks, and terminates development servers in the background without terminal clutter.
#>

function dev-bg {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [ValidateSet('start', 'stop', 'remove', 'list')]
        [string]$Action,

        [Parameter(Mandatory = $false, Position = 1)]
        [string]$Target
    )

    function Get-WorkspaceContext {
        param([string]$Target)
        $dir = $pwd.Path
        $name = Split-Path $pwd -Leaf

        if ($Target) {
            if (Test-Path $Target -PathType Container) {
                $dir = (Get-Item $Target).FullName
                $name = Split-Path $dir -Leaf
            } else {
                $name = $Target
            }
        }
        return @{ Name = $name; Path = $dir }
    }

    switch ($Action) {
        'start' {
            $context = Get-WorkspaceContext -Target $Target
            $name = $context.Name
            $dir = $context.Path

            if (-not (Test-Path (Join-Path $dir "package.json"))) {
                Write-Error "Error: package.json missing at destination. This is not a Node project directory."
                return
            }

            if (Get-Job -Name $name -ErrorAction SilentlyContinue) {
                Write-Warning "Job '$name' is already running."
                return
            }

            Write-Host "Launching background dev server for [$name]..." -ForegroundColor Cyan
            Start-Job -Name $name -ArgumentList $dir -ScriptBlock {
                param($targetDir)
                cd $targetDir
                npm run dev
            }
            Write-Host "Success: Background server running under job name '$name'." -ForegroundColor Green
        }

        'stop' {
            $context = Get-WorkspaceContext -Target $Target
            $name = $context.Name

            if (Get-Job -Name $name -ErrorAction SilentlyContinue) {
                Write-Host "Halting background execution for job [$name]..." -ForegroundColor Yellow
                Stop-Job -Name $name
            } else {
                Write-Warning "No active process configuration identified for '$name'."
            }
        }

        'remove' {
            $context = Get-WorkspaceContext -Target $Target
            $name = $context.Name

            if (Get-Job -Name $name -ErrorAction SilentlyContinue) {
                Write-Host "Purging tracking ledger for job [$name]..." -ForegroundColor Red
                Stop-Job -Name $name -ErrorAction SilentlyContinue
                Remove-Job -Name $name
                Write-Host "Job tracking history for '$name' fully scrubbed." -ForegroundColor Green
            } else {
                Write-Warning "No session execution history records found for '$name'."
            }
        }

        'list' {
            $jobs = Get-Job | Where-Object { $_.PSJobTypeName -eq "BackgroundJob" }
            if (-not $jobs) {
                Write-Host "No background development servers are currently registered." -ForegroundColor Gray
                return
            }
            Write-Host "`nActive Background Dev Environments:" -ForegroundColor Cyan
            Write-Host "----------------------------------------------------" -ForegroundColor Cyan
            $jobs | Format-Table Id, Name, State, HasMoreData, Location
        }
    }
}