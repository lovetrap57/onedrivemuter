Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# Allow Windows startup to settle so OneDrive has time to launch.
Start-Sleep -Seconds 20

$targetProcesses = @(
    "OneDrive",
    "OneDriveStandaloneUpdater"
)

for ($attempt = 1; $attempt -le 12; $attempt++) {
    $stoppedAny = $false

    foreach ($name in $targetProcesses) {
        $procs = Get-Process -Name $name -ErrorAction SilentlyContinue
        if ($null -ne $procs) {
            $procs | Stop-Process -Force -ErrorAction SilentlyContinue
            $stoppedAny = $true
        }
    }

    # Disable user-level OneDrive auto-start to reduce relaunch chances.
    $runKeyPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"
    Remove-ItemProperty -Path $runKeyPath -Name "OneDrive" -ErrorAction SilentlyContinue

    if (-not $stoppedAny) {
        break
    }

    Start-Sleep -Seconds 5
}
