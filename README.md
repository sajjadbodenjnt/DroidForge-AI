# DroidForge Android Build Engine (Termux)

A Termux-first bootstrap and build toolkit for compiling Android Gradle projects on Android ARM64 devices.

## Quick install

Run in Termux:

```bash
curl -fsSL https://raw.githubusercontent.com/sajjadbodenjnt/DroidForge-AI/main/install.sh | bash
```

Then reload the shell and check the environment:

```bash
source ~/.bashrc
droidforge doctor
```

Build an existing Android project:

```bash
droidforge build ~/downloads/MyAndroidProject
```

The APK is reported with its path and SHA-256 checksum.

## What this repository provides

- Termux package bootstrap (JDK, Gradle, Git, CMake, Ninja, Clang and utilities).
- Android SDK discovery and environment configuration.
- SDK/Build Tools/NDK diagnostics.
- Gradle project build orchestration.
- APK discovery, package metadata inspection and signature verification when tools are available.
- A GitHub Actions workflow for repository script validation.

## Important platform reality

This repository does **not** commit multi-gigabyte Android SDK/NDK archives. The installer prepares Termux tools and discovers an SDK already installed on the device. SDK platforms and Build Tools must be installed from a compatible SDK source and accepted under their licenses.

Official Android SDK command-line tools and many NDK host binaries are distributed for desktop Linux (glibc/x86_64). They are not automatically executable on Android/Termux (Bionic/ARM64). A successful Java/Gradle build does not prove native NDK/CMake builds work. `droidforge doctor` reports these limitations instead of pretending they are fixed.

## Commands

- `droidforge doctor` — inspect JDK, Gradle, SDK, Build Tools, NDK and Termux.
- `droidforge build [project-dir]` — run `assembleDebug` (default).
- `droidforge build [project-dir] --release` — run `assembleRelease`.
- `droidforge build [project-dir] --task <gradle-task>` — run a specific Gradle task.
- `droidforge env` — print configured environment.
- `droidforge help` — show help.

## Expected device

- Termux on Android ARM64/aarch64.
- Recommended 8 GB RAM or more.
- Sufficient storage for Gradle caches, Android platforms and project dependencies.
- Internet is needed for initial package/dependency downloads. Gradle can work offline only after all required dependencies have been cached.

## Security

Only build source projects you trust. Gradle build scripts and plugins execute code on your device. Review imported projects before building.

## Status

This is a build-engine bootstrap foundation. It must be validated against the exact Android SDK/NDK layout on the target phone. Do not treat a CI shell-script pass as proof of a successful on-device APK build.
