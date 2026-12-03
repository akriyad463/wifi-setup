#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

# This project builds its APK on GitHub Actions. The Linux Android SDK tools
# used by CI are not a reliable native build toolchain inside Termux/Android.
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if git -C "$REPO_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git -C "$REPO_DIR" pull --ff-only origin main
fi

printf '\nThe repository has been updated. Download the APK from the successful\n'
printf '"Build Android APK" GitHub Actions run under Artifacts (app-debug-apk):\n'
printf 'https://github.com/akriyad463/wifi-setup/actions\n'
printf '\nThe APK is not created in this Termux folder by this script.\n'
