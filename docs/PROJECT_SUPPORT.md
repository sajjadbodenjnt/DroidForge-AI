# Project types and build requirements

DroidForge is a Termux build orchestrator, not a universal compiler. The required toolchain depends on the project.

| Project type | Typical toolchain | Termux status |
|---|---|---|
| Native Android Kotlin/Java | JDK, Gradle, Android SDK, AGP | Conditional; depends on SDK host-tool compatibility |
| Android NDK C/C++ | Android SDK, NDK, CMake, Ninja | Usually needs a compatible Linux build host |
| Flutter Android | Flutter SDK, Dart, JDK, Android SDK | Not guaranteed on-device; Linux runner recommended |
| React Native Android | Node.js, npm, JDK, Gradle, Android SDK | JS work may run locally; Android packaging conditional |
| Ionic / Capacitor Android | Node.js, npm, JDK, Gradle, Android SDK | Web build may run locally; Android packaging conditional |
| Web apps | Node.js or Python tooling | Often possible in Termux |
| Python scripts | Python and pip | Often possible in Termux; APK packaging needs extra framework/toolchain |
| C/C++ command-line programs | Clang, CMake, Ninja | Often possible for Android/Termux-native binaries |

## Build-engine rule

Always inspect the project's files and Gradle tasks first. Never assume that the presence of a language runtime means a complete Android APK toolchain is installed.

For Android APK builds, verify:
1. JDK version.
2. Gradle wrapper version.
3. Android Gradle Plugin compatibility.
4. SDK platform.
5. Build Tools.
6. Required NDK version and host compiler, if native code is used.
7. Whether all invoked binaries actually execute on the device.

If any required item is missing or incompatible, stop with a specific diagnostic and suggest a compatible remote Linux build instead of producing a fake APK.
