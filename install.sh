#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail

REPO_URL="https://github.com/sajjadbodenjnt/DroidForge-AI.git"
INSTALL_DIR="$HOME/.droidforge"
BIN_DIR="$PREFIX/bin"
ENV_FILE="$INSTALL_DIR/env.sh"

if [[ -z "${PREFIX:-}" || ! "$PREFIX" == *com.termux* ]]; then
  echo "ERROR: Run this installer inside the Termux app."
  exit 1
fi

echo "== DroidForge Android Build Engine installer =="
pkg update -y

required=(git curl wget unzip zip coreutils findutils grep sed gawk procps openjdk-21 gradle cmake ninja clang make pkg-config)
for package in "${required[@]}"; do
  echo "-- Installing/checking $package"
  pkg install -y "$package"
done

# These packages vary by Termux repository/version; install when available.
optional=(aapt aapt2 apksigner zipalign)
for package in "${optional[@]}"; do
  if pkg install -y "$package"; then
    echo "-- Optional package ready: $package"
  else
    echo "-- Optional package unavailable: $package (will be reported by doctor)"
  fi
done

mkdir -p "$INSTALL_DIR" "$BIN_DIR"
if command -v git >/dev/null 2>&1; then
  if [[ -d "$INSTALL_DIR/.git" ]]; then
    git -C "$INSTALL_DIR" pull --ff-only
  else
    rm -rf "$INSTALL_DIR"
    git clone --depth 1 "$REPO_URL" "$INSTALL_DIR"
  fi
fi

chmod +x "$INSTALL_DIR/droidforge" "$INSTALL_DIR/install.sh"
ln -sf "$INSTALL_DIR/droidforge" "$BIN_DIR/droidforge"

cat > "$ENV_FILE" <<'ENVEOF'
# DroidForge Android SDK environment.
export ANDROID_HOME="${ANDROID_HOME:-$HOME/android-sdk}"
export ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$ANDROID_HOME}"
export PATH="$ANDROID_HOME/platform-tools:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/tools/bin:$PATH"
# Termux's native aapt2 can be selected by Gradle when present.
if command -v aapt2 >/dev/null 2>&1; then
  export ANDROID_AAPT2_OVERRIDE="$(command -v aapt2)"
fi
ENVEOF

for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
  if [[ -f "$rc" ]] && ! grep -q 'source "$HOME/.droidforge/env.sh"' "$rc"; then
    printf '\n# DroidForge Build Engine\n[ -f "$HOME/.droidforge/env.sh" ] && source "$HOME/.droidforge/env.sh"\n' >> "$rc"
  fi
done

# Make the environment available in this installer process too.
# shellcheck disable=SC1090
source "$ENV_FILE"

echo
echo "Installation complete."
echo "Next:"
echo "  source ~/.bashrc"
echo "  droidforge doctor"
echo
echo "SDK path currently configured as: $ANDROID_HOME"
echo "If your SDK is elsewhere, set ANDROID_HOME in ~/.droidforge/env.sh."
