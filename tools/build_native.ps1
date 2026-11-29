$ErrorActionPreference = 'Stop'

$env:PATH = "C:\Temp\opencode\tools\mingw\mingw64\bin;$env:USERPROFILE\.cargo\bin;$env:PATH"
$env:ANDROID_NDK_HOME = 'C:\Temp\opencode\tools\android-sdk\ndk\27.2.12479018'
$env:NDK_HOME = $env:ANDROID_NDK_HOME
$env:ANDROID_HOME = 'C:\Temp\opencode\tools\android-sdk'

$root = Split-Path -Parent $PSScriptRoot
Push-Location (Join-Path $root 'native')
try {
    cargo ndk `
        -P 24 `
        -t arm64-v8a `
        -t armeabi-v7a `
        -o (Join-Path $root 'android\app\src\main\jniLibs') `
        build --release
}
finally {
    Pop-Location
}
