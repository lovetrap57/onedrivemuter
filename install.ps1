param(
    [string]$TaskName = "OneDriveMuter"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$scriptPath = Join-Path -Path $PSScriptRoot -ChildPath "run-on-startup.ps1"
if (-not (Test-Path -LiteralPath $scriptPath)) {
    throw "Missing script: $scriptPath"
}

$escapedScriptPath = $scriptPath.Replace('"', '""')
$arguments = "-NoProfile -NonInteractive -WindowStyle Hidden -ExecutionPolicy Bypass -File ""$escapedScriptPath"""
$launchCommand = "powershell.exe $arguments"

$action = New-ScheduledTaskAction -Execute "powershell.exe" -Argument $arguments
$trigger = New-ScheduledTaskTrigger -AtLogOn
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -StartWhenAvailable

try {
    Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false -ErrorAction SilentlyContinue
} catch {
    # Ignore if the task did not exist.
}

$installedViaTask = $false
try {
    Register-ScheduledTask `
        -TaskName $TaskName `
        -Action $action `
        -Trigger $trigger `
        -Settings $settings `
        -Description "Automatically quits OneDrive at each user login." `
        | Out-Null
    $installedViaTask = $true
} catch {
    # Fall back to user Run key when Task Scheduler registration is blocked.
    $runKeyPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"
    Set-ItemProperty -Path $runKeyPath -Name "OneDriveMuter" -Value $launchCommand -Type String
}

if ($installedViaTask) {
    Write-Host "Installed startup via Scheduled Task '$TaskName'."
} else {
    Write-Host "Scheduled Task registration was blocked; installed startup via HKCU Run key."
}
Write-Host "OneDrive will now be auto-quit every time you restart and sign in."
