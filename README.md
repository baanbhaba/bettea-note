<div align="center">

# bettea-note

**A distraction-free, locally encrypted journal and markdown workspace.**

[![GitHub Release](https://img.shields.io/github/v/release/baanbhaba/bettea-note?style=flat-square&color=black)](https://github.com/baanbhaba/bettea-note/releases/latest)
[![Platform](https://img.shields.io/badge/platform-Linux%20%7C%20Windows%20%7C%20macOS-black?style=flat-square)](https://github.com/baanbhaba/bettea-note/releases)
[![License](https://img.shields.io/badge/license-MIT-black?style=flat-square)](LICENSE)

</div>

---

### Highlights

- **Local Machine Key Encryption**: Automatically derives hardware entropy per device. No third-party accounts, no telemetry, no cloud sync lock-in.
- **Optional Hyprlock-Style Gate**: Instant zero-friction access by default, with an optional passcode lock for shared machines.
- **13 Calibrated Palettes**: Switch instantly between precision dark and light themes (*Void, Graphite, Aurora, Sakura, Matrix, Crimson, Cobalt, Noir, Amber Coast, Snowfield, Blush, Sage, Solaris*).
- **Calendar & Tag Indexing**: Filter thoughts by calendar dates, search queries, or instant `#tags`.
- **Zero Latency**: Built with native Qt widgets, debounced auto-saving, and bundled Nerd Fonts.

---

### Installation

#### Standalone Binaries (Zero Dependencies)

Download the pre-compiled executable for your platform from the [latest release](https://github.com/baanbhaba/bettea-note/releases/latest):

| Platform | Download | Format |
| :--- | :--- | :--- |
| **Linux** | [`bettea-note-linux-x86_64`](https://github.com/baanbhaba/bettea-note/releases/latest/download/bettea-note-linux-x86_64) | Standalone ELF Executable |
| **Windows** | [`bettea-note-windows-x64.exe`](https://github.com/baanbhaba/bettea-note/releases/latest/download/bettea-note-windows-x64.exe) | Portable Windows Executable |
| **macOS** | [`bettea-note-macos.zip`](https://github.com/baanbhaba/bettea-note/releases/latest/download/bettea-note-macos.zip) | Native `.app` Bundle |

#### Linux / macOS (From Source)

```bash
git clone https://github.com/baanbhaba/bettea-note.git
cd bettea-note
./installer/install.sh
```

#### Windows (From Source)

```cmd
git clone https://github.com/baanbhaba/bettea-note.git
cd bettea-note
installer\install.bat
```

#### Arch Linux (AUR)

```bash
yay -S bettea-note-bin
```

---

### Storage Architecture

Data is stored locally and encrypted using a keystream derived from your machine's hardware ID:

- **Linux**: `~/.local/share/note/.note_data`
- **macOS**: `~/Library/Application Support/Note/.note_data`
- **Windows**: `%APPDATA%\Note\.note_data`

Configs and active theme settings are persisted in standard XDG / LocalAppData directories.

---

### Uninstallation

```bash
./installer/uninstall.sh
```

---

### License

[MIT](LICENSE) © [baanbhaba](https://github.com/baanbhaba)
