# 1. Messaggio di benvenuto figo
Write-Host "################################" -ForegroundColor Cyan
Write-Host "#     MATE PERFORMANCE TOOL    #" -ForegroundColor Magenta
Write-Host "################################" -ForegroundColor Cyan

# 2. PUNTO DI RIPRISTINO (Fondamentale!)
Write-Host "Creazione punto di ripristino per sicurezza..." -ForegroundColor Yellow
Checkpoint-Computer -Description "MateTweak_Backup" -RestorePointType "MODIFY_SETTINGS"

# 3. OTTIMIZZAZIONE INPUT DELAY
Write-Host "Riduzione Input Delay in corso..." -ForegroundColor Green
# Tweaks registro per velocità mouse e tastiera
Set-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name "MouseSpeed" -Value 0
Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" -Name "MouseDataQueueSize" -Value 20

# 4. BOOST FPS (Piano Energetico)
Write-Host "Attivazione Modalità Ultimate Performance..." -ForegroundColor Green
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61

# 5. PULIZIA SISTEMA (Cache e Temp)
Write-Host "Pulizia file temporanei..." -ForegroundColor Green
Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue

Write-Host "OTTIMIZZAZIONE COMPLETATA! Riavvia il PC per i cambiamenti." -ForegroundColor Cyan