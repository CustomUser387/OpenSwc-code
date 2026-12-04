#!/usr/bin/env python3
"""Rebuild a runnable APK from the apktool-decoded tree.

This is the parity path: it keeps the original DEX (smali), manifest and
resources, so the Java launcher behaves exactly like the original. Use
`--stub-native` to swap in the Rust libraries built by tools/build_native.ps1
and verify that the JNI surface is sufficient for the app to start.

aapt2 cannot open directories whose path contains Cyrillic characters, so all
work happens in an ASCII-only staging directory under C:\\Temp\\opencode and the
finished APK is copied back into the project.

Usage:
    python tools/rebuild_parity_apk.py [--stub-native] [--sign]
"""

import argparse
import os
import shutil
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
APKTOOL = r"C:\Temp\opencode\tools\apktool.jar"
SOURCE = os.path.join(ROOT, "recovered", "apktool")
BUILD = os.path.join(ROOT, "build")
OUTPUT = os.path.join(BUILD, "megacraft-parity.apk")
SIGNED = os.path.join(BUILD, "megacraft-parity-signed.apk")
BUILD_TOOLS = r"C:\Temp\opencode\tools\android-sdk\build-tools\35.0.0"
KEYSTORE = os.path.join(BUILD, "parity-debug.jks")
STUB_LIBS = os.path.join(ROOT, "android", "app", "src", "main", "jniLibs")

STAGE = r"C:\Temp\opencode\megacraft-parity"
STAGE_SRC = os.path.join(STAGE, "src")
STAGE_APK = os.path.join(STAGE, "parity.apk")
STAGE_SIGNED = os.path.join(STAGE, "parity-signed.apk")
STAGE_KEYSTORE = os.path.join(STAGE, "parity-debug.jks")


def run(command: list[str]) -> None:
    print("+", " ".join(command), flush=True)
    subprocess.run(command, check=True)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--stub-native", action="store_true")
    parser.add_argument("--sign", action="store_true")
    args = parser.parse_args()

    os.makedirs(BUILD, exist_ok=True)
    os.makedirs(STAGE, exist_ok=True)
    if os.path.isdir(STAGE_SRC):
        shutil.rmtree(STAGE_SRC)
    shutil.copytree(SOURCE, STAGE_SRC)

    if args.stub_native:
        for abi in ("arm64-v8a", "armeabi-v7a"):
            source = os.path.join(STUB_LIBS, abi, "libmegacraftpe.so")
            target = os.path.join(STAGE_SRC, "lib", abi, "libmegacraftpe.so")
            if not os.path.isfile(source):
                print(f"missing stub library: {source}", file=sys.stderr)
                return 2
            shutil.copy2(source, target)
            print(f"replaced native library for {abi}", flush=True)

    if os.path.isfile(STAGE_APK):
        os.remove(STAGE_APK)
    run(["java", "-jar", APKTOOL, "b", "-o", STAGE_APK, STAGE_SRC])
    shutil.copy2(STAGE_APK, OUTPUT)

    if args.sign:
        if not os.path.isfile(STAGE_KEYSTORE):
            keytool = r"C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot\bin\keytool.exe"
            run([
                keytool, "-genkeypair", "-keyalg", "RSA", "-keysize", "2048",
                "-keystore", STAGE_KEYSTORE, "-alias", "parity",
                "-storepass", "android", "-keypass", "android",
                "-dname", "CN=MegaCraft parity rebuild", "-validity", "3650",
            ])
        apksigner = os.path.join(BUILD_TOOLS, "apksigner.bat")
        if os.path.isfile(STAGE_SIGNED):
            os.remove(STAGE_SIGNED)
        run([apksigner, "sign", "--ks", STAGE_KEYSTORE, "--ks-pass", "pass:android",
             "--key-pass", "pass:android", "--out", STAGE_SIGNED, STAGE_APK])
        shutil.copy2(STAGE_SIGNED, SIGNED)
        shutil.copy2(STAGE_KEYSTORE, KEYSTORE)
        print(f"signed APK: {SIGNED}", flush=True)
    else:
        print(f"unsigned APK: {OUTPUT}", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
