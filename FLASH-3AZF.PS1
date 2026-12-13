# FLASH 3AZF - ULTIMATE MENU - BY 3zoof3
# Discord: 3zoof3

function Show-Menu {
    Clear-Host
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host "   FLASH 3AZF - ULTIMATE" -ForegroundColor Yellow
    Write-Host "   Discord: 3zoof3" -ForegroundColor Green
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host "1 - المعالج CPU - اداء كامل"
    Write-Host "2 - الرامات RAM - تنظيف كامل"
    Write-Host "3 - كرت الشاشة GPU - اعلى FPS"
    Write-Host "4 - النت والبنج - بنج ثابت"
    Write-Host "5 - الماوس - ايم ثابت"
    Write-Host "6 - الويندوز - تخفيف كامل"
    Write-Host "7 - كل حاجة ULTIMATE"
    Write-Host "0 - خروج"
    Write-Host "==========================================" -ForegroundColor Cyan
}

function Do-CPU {
    Write-Host "بظبط المعالج..." -ForegroundColor Green
    powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 2>$null
    powercfg /setactive e9a42b02-d5df-448d-aa00-03f14749eb61
    powercfg /change standby-timeout-ac 0
    powercfg /change monitor-timeout-ac 0
    bcdedit /set useplatformclock true 2>$null
    bcdedit /set disabledynamictick yes 2>$null
    Write-Host "تم المعالج!" -ForegroundColor Green
}

function Do-RAM {
    Write-Host "بنضف الرامات..." -ForegroundColor Green
    Remove-Item "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item "C:\Windows\Prefetch\*" -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item "$env:LOCALAPPDATA\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
    Clear-RecycleBin -Force -ErrorAction SilentlyContinue
    # اقفل برامج البداية اللي بتاكل رامات
    Get-CimInstance Win32_StartupCommand | Where-Object { $_.Name -match "OneDrive|Teams|Spotify" } | ForEach-Object {
        Remove-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run" -Name $_.Name -ErrorAction SilentlyContinue
    }
    Write-Host "تم الرامات!" -ForegroundColor Green
}

function Do-GPU {
    Write-Host "بظبط كرت الشاشة..." -ForegroundColor Green
    Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" -Name "HwSchMode" -Value 2 -Force -ErrorAction SilentlyContinue
    New-Item -Path "HKCU:\Software\Microsoft\GameBar" -Force | Out-Null
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\GameBar" -Name "AllowAutoGameMode" -Value 1 -Force
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\GameBar" -Name "AutoGameModeEnabled" -Value 1 -Force
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR" -Name "AppCaptureEnabled" -Value 0 -Force
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR" -Name "GameDVR_Enabled" -Value 0 -Force
    Write-Host "تم كرت الشاشة!" -ForegroundColor Green
}

function Do-NET {
    Write-Host "بظبط النت..." -ForegroundColor Green
    ipconfig /flushdns | Out-Null
    ipconfig /release | Out-Null
    ipconfig /renew | Out-Null
    netsh interface tcp set global autotuninglevel=highlyrestricted 2>$null
    netsh winsock reset 2>$null
    Write-Host "تم النت! اعمل ريستارت" -ForegroundColor Green
}

function Do-MOUSE {
    Write-Host "بظبط الماوس..." -ForegroundColor Green
    Set-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name "MouseSpeed" -Value "0" -Force
    Set-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name "