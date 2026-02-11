# OneDrive Muter

Automatically quits OneDrive every time you restart and sign in.

## One-time setup

Open PowerShell in this folder and run:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

That installs a Scheduled Task named `OneDriveMuter` that runs hidden at each login.
If Task Scheduler creation is blocked by permissions, it automatically falls back to a per-user `Run` startup entry.

## Remove it

```powershell
powershell -ExecutionPolicy Bypass -File .\uninstall.ps1
```

## Notes

- This runs silently with no manual interaction after setup.
- It waits briefly at login, then force-stops OneDrive processes.
- It also removes the user-level OneDrive auto-start entry in the `Run` registry key.
