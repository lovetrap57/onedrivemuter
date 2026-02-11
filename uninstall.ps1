param(
    [string]$TaskName = "OneDriveMuter"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false -ErrorAction SilentlyContinue
Remove-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run" -Name "OneDriveMuter" -ErrorAction SilentlyContinue
Write-Host "Removed task '$TaskName'."
