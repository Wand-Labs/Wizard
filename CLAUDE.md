# Wizard

The Flutter Android app for one Wand app meta. See `README.md`.

## Cloud sessions

- In a Claude Code cloud session, `.claude/cloud-setup.sh` installs Flutter and the packages. It runs by itself when this is the session's only repository. With several repositories it doesn't: run `bash .claude/cloud-setup.sh` once first. It downloads a large file, so allow a few minutes.
- Check every change with `flutter analyze` and `flutter test`.
- There is no Android SDK there, so APKs can't be built. Build them with the "Build APK" workflow on GitHub.
