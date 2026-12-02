# Android SDK and NDK on Termux

## SDK layout

DroidForge looks for an SDK directory containing at least:

```
$ANDROID_HOME/
  platforms/android-XX/
  build-tools/XX.X.X/
  platform-tools/        (recommended)
  ndk/<version>/         (only for native builds)
```

Set the path in `~/.droidforge/env.sh`:

```bash
export ANDROID_HOME="$HOME/android-sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
```

The build command writes the project's `local.properties` with this SDK path.

## Critical compatibility warning

Android's official command-line SDK tools and NDK packages commonly include Linux host executables built for glibc and/or x86_64. Termux runs Android's Bionic libc on the phone's ARM64 CPU. These are different execution environments. Downloading or extracting an official SDK/NDK archive into Termux does not make its binaries executable.

In particular, an NDK compiler path such as:

`$ANDROID_HOME/ndk/<version>/toolchains/llvm/prebuilt/linux-x86_64/bin/clang`

is not proof that it can run on Android. The NDK package may have no Android/ARM64 host prebuilt at all. Never create fake symlinks to a nonexistent compiler.

## What may work locally

- Pure Java/Kotlin Gradle tasks, if the installed Gradle, JDK, Android Gradle Plugin, SDK platform and Build Tools are compatible with Termux.
- Projects that do not invoke incompatible host tools.
- C/C++ compilation using Termux Clang for Termux-native binaries; this is not automatically equivalent to Android NDK cross-compilation.

## What may fail locally

- Android Gradle Plugin tasks that launch Linux-only SDK tools.
- AAPT2, D8/R8, zipalign, apksigner or emulator tools if the selected binary is not executable on Android.
- NDK/CMake Android builds requiring the official Linux host toolchain.
- Flutter/React Native/Capacitor projects whose toolchains require unsupported host binaries.

## Reliable fallback

For projects that cannot compile on-device, build on a Linux x86_64 runner (for example GitHub Actions) with the official Android SDK/NDK. The source project can still be edited and managed in Termux, while the runner creates the APK. This requires internet and a configured GitHub repository/workflow.

DroidForge must report the actual failure and never label an unverified build as successful.
