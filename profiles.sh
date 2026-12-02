#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail

profile="${1:-help}"
if [[ -z "${PREFIX:-}" || ! "$PREFIX" == *com.termux* ]]; then
  echo "Run this script inside Termux." >&2
  exit 1
fi

install_group() {
  local title="$1"; shift
  echo
  echo "== $title =="
  local p
  for p in "$@"; do
    echo "-- $p"
    pkg install -y "$p" || echo "WARNING: package '$p' unavailable in current Termux repositories; skipped."
  done
}

case "$profile" in
  android)
    install_group "Android / Gradle basics" openjdk-21 gradle git curl wget unzip zip cmake ninja clang make pkg-config aapt aapt2
    ;;
  web)
    install_group "Web development" nodejs-lts npm yarn
    ;;
  python)
    install_group "Python development" python python-pip rust
    ;;
  native)
    install_group "Native C/C++ development" clang cmake ninja make pkg-config binutils
    ;;
  all)
    install_group "Android / Gradle basics" openjdk-21 gradle git curl wget unzip zip cmake ninja clang make pkg-config aapt aapt2
    install_group "Web development" nodejs-lts npm yarn
    install_group "Python development" python python-pip rust
    install_group "Native C/C++ development" binutils
    ;;
  help|-h|--help)
    cat <<'EOF'
Usage: bash ~/.droidforge/profiles.sh <profile>
Profiles:
  android  Android Gradle and native build utilities
  web      Node.js tools for web projects
  python   Python and pip
  native   C/C++ compiler and build tools
  all      Attempt all profiles (uses more storage)
Note: package availability varies by Termux repository and architecture.
EOF
    ;;
  *) echo "Unknown profile: $profile" >&2; exit 2 ;;
esac
