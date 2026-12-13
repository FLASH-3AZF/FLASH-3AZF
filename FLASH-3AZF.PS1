# FLASH 3AZF - BY 3zoof3
# Discord: 3zoof3

function Show-Menu {
    Clear-Host
    Write-Host "=== FLASH 3AZF - ULTIMATE ===" -ForegroundColor Cyan
    Write-Host "Discord: 3zoof3" -ForegroundColor Yellow
    Write-Host "1 - المعالج"
    Write-Host "2 - الرامات"
    Write-Host "3 - كرت الشاشة"
    Write-Host "4 - النت"
    Write-Host "5 - الماوس"
    Write-Host "6 - الويندوز"
    Write-Host "7 - كل حاجة"
    Write-Host "0 - خروج"
}

function Do-CPU {
    Write-Host "بظبط المعالج..." -ForegroundColor Green
    powercfg /setactive e9a42b02-d5df-448d-aa00-03f14749eb61
    bcdedit /set useplatformclock true 2>$null
    Write-Host "تم المعالج!" -ForegroundColor Green
}

function Do-RAM {
    Write-Host "بنضف الرامات..." -ForegroundColor Green
    Remove-Item "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
    Clear-RecycleBin -Force -ErrorAction SilentlyContinue
    Write-Host "تم الرامات!" -ForegroundColor Green
}

function Do-GPU {
    Write-Host "بظبط كرت الشاشة..." -ForegroundColor Green
    $p = "HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers"
    Set-ItemProperty -Path $p -Name "HwSchMode" -Value 2 -Force -ErrorAction SilentlyContinue
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR" -Name "AppCaptureEnabled" -Value 0 -Force
    Write-Host "تم كرت الشاشة!" -ForegroundColor Green
}

function Do-NET {
    Write-Host "بظبط النت..." -ForegroundColor Green
    ipconfig /flushdns | Out-Null
    Write-Host "تم النت!" -ForegroundColor Green
}

function Do-MOUSE {
    Write-Host "بظبط الماوس..." -ForegroundColor Green
    $m = "HKCU:\Control Panel\Mouse"
    Set-ItemProperty -Path $m -Name "MouseSpeed" -Value "0" -Force
    Set-ItemProperty -Path $m -Name "MouseThreshold1" -Value "0" -Force
    Set-ItemProperty -Path $m -Name "MouseThreshold2" -Value "0" -Force
    Write-Host "تم الماوس!" -ForegroundColor Green
}

function Do-WINDOWS {
    Write-Host "بخفف الويندوز..." -ForegroundColor Green
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Name "EnableTransparency" -Value 0 -Force
    Write-Host "تم الويندوز!" -ForegroundColor Green
}

do {
    Show-Menu
    $c = Read-Host "اختار رقم"
    if ($c -eq "1") { Do-CPU; Pause }
    if ($c -eq "2") { Do-RAM; Pause }
    if ($c -eq "3") { Do-GPU; Pause }
    if ($c -eq "4") { Do-NET; Pause }
    if ($c -eq "5") { Do-MOUSE; Pause }
    if ($c -eq "6") { Do-WINDOWS; Pause }
    if ($c -eq "7") { Do-CPU; Do-RAM; Do-GPU; Do-NET; Do-MOUSE; Do-WINDOWS; Write-Host "خلص! جهازك بقى FLASH 3AZF" -ForegroundColor Yellow; Pause }
} while ($c -ne "0")
