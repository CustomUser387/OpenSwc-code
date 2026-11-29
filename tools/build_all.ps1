# Reproducible end-to-end build and parity check.
#
#   powershell -ExecutionPolicy Bypass -File tools\build_all.ps1
#
# Everything below uses the toolchain staged in C:\Temp\opencode\tools. The
# project itself lives on a Cyrillic path, which is why Gradle needs the
# override already present in gradle.properties, and why apktool staging in
# rebuild_parity_apk.py happens under C:\Temp.

# Native tools write warnings to stderr; PowerShell 5.1 turns that into an
# ErrorRecord. Keep the preference permissive and rely on Invoke-Step checking
# $LASTEXITCODE explicitly.
$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent $PSScriptRoot
$tools = 'C:\Temp\opencode\tools'
$sdk = "$tools\android-sdk"
$ndk = "$sdk\ndk\27.2.12479018"
$java = 'C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot'

$env:PATH = "$tools\mingw\mingw64\bin;$env:USERPROFILE\.cargo\bin;$env:PATH"
$env:NDK_HOME = $ndk
$env:ANDROID_NDK_HOME = $ndk
$env:ANDROID_HOME = $sdk
$env:ANDROID_SDK_ROOT = $sdk
$env:JAVA_HOME = $java

function Invoke-Step {
    param([string]$Name, [scriptblock]$Body)
    Write-Host "`n=== $Name ===" -ForegroundColor Cyan
    & $Body
    if ($LASTEXITCODE -ne 0) { throw "$Name failed with exit code $LASTEXITCODE" }
}

Invoke-Step 'host tests (worldgen bridge)' {
    Push-Location "$root\native"
    try { cargo test --release } finally { Pop-Location }
}

Invoke-Step 'native libraries (arm64-v8a + armeabi-v7a)' {
    Push-Location "$root\native"
    try {
        cmd /c "cargo ndk -P 24 -t arm64-v8a -t armeabi-v7a -o ..\android\app\src\main\jniLibs build --release"
    } finally { Pop-Location }
}

Invoke-Step 'Gradle scaffold APK' {
    & "$tools\gradle\gradle-8.9\bin\gradle.bat" -p "$root\android" :app:assembleDebug --no-daemon
}

Invoke-Step 'native export parity' {
    python "$root\tools\compare_exports.py"
}

Invoke-Step 'Lua syntax (5.4.9)' {
    python "$root\tools\check_lua.py"
}

Invoke-Step 'signed parity APK from original smali' {
    python "$root\tools\rebuild_parity_apk.py" --stub-native --sign
}

Invoke-Step 'asset hashes' {
    python "$root\tools\compare_assets.py" "$root\original" "$root\build\megacraft-parity-signed.apk" --assets-only
}

Invoke-Step 'string coverage' {
    python "$root\tools\compare_strings.py"
}

Write-Host "`nAll steps completed." -ForegroundColor Green
