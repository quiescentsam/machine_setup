# laptop_setup

Install scripts for setting up a new macOS laptop. Each area is a subfolder with
its own script; `setup.sh` runs them all in order.

## Shortcuts

| Shortcut | Action |
|----------|--------|
| `Cmd+Shift+P` then "Developer: Reload Window" | Reload the VS Code/Cursor window — needed after installing extensions or changing `PATH`/env vars so the editor picks them up |

## Layout

| Path | Purpose |
|------|---------|
| [setup.sh](setup.sh) | Runs every step below, in order |
| [android/install-android-studio.sh](android/install-android-studio.sh) | Installs Android Studio (Android SDK + adb) |
| [apps/install-redis-insight.sh](apps/install-redis-insight.sh) | Installs Redis Insight (Redis GUI) |
| [apps/install-t3-code.sh](apps/install-t3-code.sh) | Installs T3 Code (GUI for AI code agents) |
| [ide/install-vscode.sh](ide/install-vscode.sh) | Installs/updates Visual Studio Code |
| [ide/install-vscode-extensions.sh](ide/install-vscode-extensions.sh) | Installs/updates the VS Code extensions in [ide/extensions.txt](ide/extensions.txt) |
| [ide/install-vscode-settings.sh](ide/install-vscode-settings.sh) | Merges the settings in [ide/settings.json](ide/settings.json) into VS Code's user settings.json |
| [dev_tools/install-rust.sh](dev_tools/install-rust.sh) | Installs/updates the Rust toolchain (rustup + cargo + rustc) |
| [dev_tools/install-bun.sh](dev_tools/install-bun.sh) | Installs Bun (JS/TS runtime + package manager) |

## Usage

```bash
# Everything
bash laptop_setup/setup.sh

# One step
bash laptop_setup/android/install-android-studio.sh
bash laptop_setup/apps/install-redis-insight.sh
bash laptop_setup/apps/install-t3-code.sh
bash laptop_setup/ide/install-vscode.sh
bash laptop_setup/ide/install-vscode-extensions.sh
bash laptop_setup/ide/install-vscode-settings.sh
bash laptop_setup/dev_tools/install-rust.sh
bash laptop_setup/dev_tools/install-bun.sh
```

All scripts are idempotent, so they can be re-run safely. They target macOS
and need Homebrew.

## Android Studio

`android/install-android-studio.sh`:

1. Installs the `android-studio` Homebrew cask (skipped if already installed).
2. Adds `ANDROID_HOME`, `ANDROID_SDK_ROOT`, and `platform-tools`, `emulator`,
   and `cmdline-tools` to `PATH` in `~/.zshrc`, inside a marked block.
3. Launches Android Studio if the SDK is missing. Finish the setup wizard
   (choose **Standard** and accept the licenses). The script waits for the SDK.
4. Makes sure `adb` is present, then runs `adb version` to verify.

Resulting SDK location: `~/Library/Android/sdk`.

After the script finishes, open a new terminal or run `source ~/.zshrc`.
