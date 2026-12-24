<div align="center">

# bettea-note

**A locally encrypted, distraction-free journal and note-taking desktop application.**

[![License](https://img.shields.io/badge/license-MIT-black?style=flat-square)](https://github.com/baanbhaba/bettea-note)
[![Platform](https://img.shields.io/badge/platform-Linux%20%7C%20Windows%20%7C%20macOS-black?style=flat-square)](https://github.com/baanbhaba/bettea-note/releases)

</div>

---

## Overview

`bettea-note` (executable `note` / `note-gui`) is a cross-platform PyQt5 desktop application for local journaling and thought capture. Entries are stored locally in an encrypted binary vault using a key derived from the host machine's hardware/OS identifier, with optional passcode locking, calendar date filtering, tag/text search, pinned entries, Zen Focus mode, and 14 built-in themes.

---

## Tech Stack & Dependencies

- **Language:** Python 3 (`#!/usr/bin/env python3`)
- **GUI Framework:** `PyQt5` (`QtWidgets`, `QtGui`, `QtCore`)
- **Standard Library:** `sys`, `os`, `json`, `hashlib`, `base64`, `datetime`, `pathlib`, `platform` (plus `winreg` on Windows, `subprocess` on macOS, and `getpass`/`socket`/`uuid` as fallback)
- **Bundled Font:** `JetBrainsMonoNerdFont-Regular.ttf` (loaded at startup via `QFontDatabase`)

---

## Directory Structure

```text
bettea-note/
├── bin/
│   └── note                                  # Main PyQt5 application (single-file entry point)
├── assets/
│   ├── note.png                              # Application icon
│   └── fonts/
│       └── JetBrainsMonoNerdFont-Regular.ttf # Bundled Nerd Font for UI & icons
├── desktop/
│   └── note.desktop                          # Freedesktop desktop entry
├── installer/
│   ├── install.sh                            # Linux/macOS user-local installer (~/.local)
│   ├── uninstall.sh                          # Linux/macOS uninstaller (~/.local)
│   └── install.bat                           # Windows installer (%USERPROFILE%\.local\bin)
├── pkg/
│   └── aur/
│       ├── PKGBUILD                          # Arch Linux AUR package definition (bettea-note-bin)
│       └── .SRCINFO                          # AUR package metadata
├── PKGBUILD                                  # Root Arch Linux PKGBUILD (bettea-note-bin)
├── .SRCINFO                                  # Root AUR package metadata
└── README.md
```

---

## Architecture & Key Components

All application logic lives in [`bin/note`](bin/note):

- **Cross-Platform Storage (`get_app_data_dir`, `get_app_config_dir`)**
  - **Linux / Android (Termux):** Data in `~/.local/share/note/.note_data`, config in `~/.config/note/config.json`
  - **macOS:** Data in `~/Library/Application Support/Note/.note_data`, config in `~/Library/Preferences/Note/config.json`
  - **Windows:** Data in `%APPDATA%\Note\.note_data`, config in `%LOCALAPPDATA%\Note\config.json` (falling back to `%APPDATA%`)
- **Machine-Key Encryption (`_machine_key`, `_keystream`, `encrypt_data`, `decrypt_data`)**
  - Derives a 32-byte SHA-256 key from `_APP_SALT` combined with the platform machine identifier (`MachineGuid` registry key on Windows, `IOPlatformUUID` via `ioreg` on macOS, `/etc/machine-id` or `/var/lib/dbus/machine-id` on Linux, or `user@host::uuid.getnode()` as fallback).
  - Encrypts the JSON-serialized entries list with a 16-byte random salt and a SHA-256 counter keystream.
- **UI & State Controller (`NoteApp`)**
  - Uses a `QStackedWidget` with three views:
    1. **Lock Screen (`init_lock_screen`):** Hyprlock-style clock/date display and passcode input with drop shadow and shake animation (`trigger_shake_animation`). Shown on startup only when a `pin` is configured in `config.json`.
    2. **Main Workspace (`init_main_workspace`):** Resizable `QSplitter` with a sidebar (settings/lock buttons, search bar filtering by title/content/tags, `QCalendarWidget` with entry date highlights, and entry list with pin badges) and an editor area (metadata bar, word count & reading time, Pin, Zen Focus toggle, delete button, title, tags, and content `QTextEdit`).
    3. **Settings & Themes Gallery (`init_settings_page`):** Displays note/pin/word statistics, optional vault passcode configuration (`handle_save_pin`, `handle_remove_pin`), and a filterable 3-column grid (`All`, `Dark`, `Light`) of `MotionThemeCard` previews.
  - **Autosave:** Debounced `QTimer` (800 ms) triggers `save_vault()` after edits, and `closeEvent` flushes any pending save on exit.
- **Theming (`THEME_META`, `generate_stylesheet`, `MotionThemeCard`)**
  - 14 themes: `Void (Dark)`, `Graphite (Dark)`, `Aurora (Dark)`, `Sakura (Dark)`, `Matrix (Dark)`, `Crimson (Dark)`, `Cobalt (Dark)`, `Noir (Dark)`, `Amber Coast (Light)`, `Snowfield (Light)`, `Blush (Light)`, `Sage (Light)`, `Slate Blue (Light)`, and `VHS Amber`.

---

## Setup, Run & Installation

### Run Directly from Source

Ensure `Python 3` and `PyQt5` are installed, then run:

```bash
python3 bin/note
```

### Linux / macOS Installer

Installs `note` and `note-gui` to `~/.local/bin`, icons to `~/.local/share/icons`, fonts to `~/.local/share/fonts`, and the desktop entry to `~/.local/share/applications/note.desktop`:

```bash
./installer/install.sh
```

To uninstall (preserves your vault data):

```bash
./installer/uninstall.sh
```

### Windows Installer

Copies `bin/note` to `%USERPROFILE%\.local\bin\note.py` and creates `%USERPROFILE%\.local\bin\note.cmd`:

```cmd
installer\install.bat
```

Ensure `%USERPROFILE%\.local\bin` is in your system `PATH`.

### Arch Linux (AUR)

The repository includes `PKGBUILD` and `pkg/aur/PKGBUILD` for `bettea-note-bin` (v3.7.0), which installs `/usr/bin/note` (with `note-gui` and `bettea-note` symlinks), icon, and desktop entry:

```bash
yay -S bettea-note-bin
```

---

## License

MIT © [baanbhaba](https://github.com/baanbhaba)
