param(
    [string]$TvIp = $env:TV_IP
)

$ErrorActionPreference = "Stop"

Set-Location $PSScriptRoot

if (-not $TvIp) {
    $TvIp = Read-Host "Enter TV IP:Port (e.g. 192.168.1.50:5555)"
}

Write-Host "Building release APK..." -ForegroundColor Cyan
.\gradlew.bat assembleRelease

Write-Host "Connecting to TV ($TvIp)..." -ForegroundColor Cyan
adb connect $TvIp

Write-Host "Installing APK on TV..." -ForegroundColor Cyan
adb install -r ".\app\build\outputs\apk\release\app-release.apk"

Write-Host "Launching Noraini Lounge..." -ForegroundColor Green
adb shell monkey -p dev.plume -c android.intent.category.LAUNCHER 1
