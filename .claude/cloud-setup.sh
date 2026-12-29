#!/bin/bash
# Installs Flutter and the packages in a Claude Code cloud session, so the app can be analyzed and
# tested. No Android SDK: APKs are built on GitHub (.github/workflows/build-apk.yml).
# Runs at each session start (.claude/settings.json); skips what is already there.
set -euo pipefail
[ "${CLAUDE_CODE_REMOTE:-}" = true ] || exit 0
cd "$(dirname "$0")/.."

# The version pubspec.lock was made with, and its checksum from Flutter's release list.
version=3.47.9
sha256=25ed8c3c29d51a7353f2a944310b478af8214920639524b19c50a19e6c044c5a
sdk="$HOME/flutter-$version"
root() { if [ "$(id -u)" = 0 ]; then "$@"; else sudo "$@"; fi; }

if [ ! -d "$sdk" ]; then
    tmp=$(mktemp -d "$HOME/flutter-download.XXXXXX")
    trap 'rm -rf "$tmp"' EXIT
    curl -fsSL --retry 3 -o "$tmp/flutter.tar.xz" "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_$version-stable.tar.xz"
    echo "$sha256  $tmp/flutter.tar.xz" | sha256sum -c --quiet
    tar -xJf "$tmp/flutter.tar.xz" -C "$tmp" --no-same-owner
    mv "$tmp/flutter" "$sdk"
fi
root ln -sf "$sdk/bin/flutter" "$sdk/bin/dart" /usr/local/bin/

flutter pub get
echo "Ready: check a change with 'flutter analyze' and 'flutter test'."
