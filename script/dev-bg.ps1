function dev-bg {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [ValidateSet('start', 'stop', 'remove', 'list')]
        [string]$Action,

        [Parameter(Mandatory = $false, Position = 1)]
        [string]$Target
    )

    # 1. Helper: Resolve Project Context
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

    # 2. Helper: Locate Hidden Window Processes via Command Line
    function Get-DevBgProcesses {
        $processes = Get-CimInstance Win32_Process -Filter "Name = 'powershell.exe' or Name = 'pwsh.exe'" -ErrorAction SilentlyContinue
        $devBgProcesses = @()

        foreach ($proc in $processes) {
            if ($proc.CommandLine -match "devbg_id='([^']+)'") {
                $devBgProcesses += [PSCustomObject]@{
                    Id       = $proc.ProcessId
                    Name     = $Matches[1]
                    Location = "Background Process"
                    State    = "Running"
                }
            }
        }
        return $devBgProcesses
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

            $activeProcs = Get-DevBgProcesses
            if ($activeProcs | Where-Object { $_.Name -eq $name }) {
                Write-Warning "Background environment '$name' is already running."
                return
            }

            Write-Host "Launching background dev server for [$name]..." -ForegroundColor Cyan
            
            # Formulating the script payload strictly without inner variable dependencies
            $psi = New-Object System.Diagnostics.ProcessStartInfo
            $psi.FileName = if ($PSVersionTable.PSVersion.Major -ge 6) { "pwsh.exe" } else { "powershell.exe" }
            $psi.Arguments = "-NoExit -Command `" `$global:devbg_id='$name'; npm run dev `""
            
            # Using native OS working directory assignment instead of cd commands
            $psi.WorkingDirectory = $dir
            $psi.WindowStyle = [System.Diagnostics.ProcessWindowStyle]::Hidden
            $psi.CreateNoWindow = $true

            [System.Diagnostics.Process]::Start($psi) | Out-Null
            
            Start-Sleep -Milliseconds 1200
            $verifyProcs = Get-DevBgProcesses
            if ($verifyProcs | Where-Object { $_.Name -eq $name }) {
                Write-Host "Success: Background server running cleanly as an independent process." -ForegroundColor Green
            } else {
                Write-Error "Process initialized but failed to sustain execution. Verify 'npm run dev' manually in this directory."
            }
        }

        'stop' {
            $context = Get-WorkspaceContext -Target $Target
            $name = $context.Name

            $activeProcs = Get-DevBgProcesses
            $targetProc = $activeProcs | Where-Object { $_.Name -eq $name }

            if ($targetProc) {
                Write-Host "Halting background execution for [$name]..." -ForegroundColor Yellow
                taskkill /PID $($targetProc.Id) /T /F | Out-Null
                Write-Host "Background environment '$name' stopped." -ForegroundColor Green
            } else {
                Write-Warning "No active background environment identified for '$name'."
            }
        }

        'remove' {
            $context = Get-WorkspaceContext -Target $Target
            $name = $context.Name

            $activeProcs = Get-DevBgProcesses
            $targetProc = $activeProcs | Where-Object { $_.Name -eq $name }

            if ($targetProc) {
                Write-Host "Purging environment for [$name]..." -ForegroundColor Red
                taskkill /PID $($targetProc.Id) /T /F | Out-Null
                Write-Host "Environment '$name' fully removed from system ledger." -ForegroundColor Green
            } else {
                Write-Warning "No active background environment identified for '$name'."
            }
        }

        'list' {
            $activeProcs = Get-DevBgProcesses
            if (-not $activeProcs) {
                Write-Host "No background development servers are currently registered." -ForegroundColor Gray
                return
            }
            Write-Host "`nActive Background Dev Environments:" -ForegroundColor Cyan
            Write-Host "----------------------------------------------------" -ForegroundColor Cyan
            $activeProcs | Format-Table Id, Name, State, Location
        }
    }
}