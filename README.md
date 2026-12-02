# DroidForge Android Build Engine (Termux)

A Termux-first build toolkit for Android Gradle projects and related mobile/web development workflows.

## One-command install

Run inside Termux:

```bash
curl -fsSL https://raw.githubusercontent.com/sajjadbodenjnt/DroidForge-AI/main/install.sh | bash
source ~/.bashrc
droidforge doctor
```

## Build an Android project

```bash
droidforge build ~/downloads/MyAndroidProject
```

Release build:

```bash
droidforge build ~/downloads/MyAndroidProject --release
```

Run another Gradle task:

```bash
droidforge build ~/downloads/MyAndroidProject --task testDebugUnitTest
```

## Optional development profiles

```bash
droidforge-profiles web
droidforge-profiles python
droidforge-profiles native
droidforge-profiles all
```

## Included

- JDK and Gradle bootstrap.
- Git, curl/wget, archive and shell utilities.
- Termux Clang, CMake and Ninja.
- Android SDK path discovery and local.properties generation.
- SDK platform, Build Tools and NDK diagnostics.
- Gradle build orchestration for existing Android projects.
- APK discovery, SHA-256 and signature checks when the relevant tools exist.
- Optional Node.js, Python and native C/C++ development packages.
- GitHub Actions shell-script validation.

## Important: no false "universal build" claims

No single toolchain builds every kind of app. Native Android, NDK/C++, Flutter, React Native, Ionic/Capacitor, web and Python projects have different dependencies. See [Project support](docs/PROJECT_SUPPORT.md).

Official Android SDK/NDK packages often contain Linux desktop host executables (glibc and/or x86_64). Termux runs Android Bionic on ARM64. Extracting those archives does not make the host binaries runnable on the phone. See [SDK/NDK compatibility](docs/ANDROID_SDK_NDK.md).

This installer does not download multi-gigabyte SDK/NDK archives or silently claim they are working. It configures Termux tools and checks an SDK already present on the device. Some Android builds, especially NDK/CMake builds, may need a Linux x86_64 build worker such as GitHub Actions.

## Device and storage

- Termux on Android ARM64/aarch64.
- 8 GB RAM is recommended for larger Gradle builds.
- Keep several GB of free storage for Gradle caches, SDK platforms and project dependencies.
- Internet is required for first-time package and dependency downloads. Offline Gradle builds work only after dependencies have been cached.

## Security

Gradle build scripts and plugins execute code. Build only projects you trust and inspect imported sources first.

## Current verification status

The repository contains an installer, build orchestrator, diagnostics and CI syntax checks. A passing GitHub shell-script validation is **not** proof that Android SDK/NDK compilation works on your particular phone. Run `droidforge doctor` and then test with a small real Android project.
