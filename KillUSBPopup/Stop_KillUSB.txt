@echo off
powershell.exe -NoProfile -Command "Get-CimInstance Win32_Process -Filter \"Name='powershell.exe' AND CommandLine LIKE '%kill_zip_popup.ps1%'\" | Invoke-CimMethod -MethodName Terminate"
