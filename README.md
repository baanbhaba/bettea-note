# 󰠮 Bettea Note

> **Encrypted Local Thought Journal & Knowledge Vault**
> Minimalist, distraction-free markdown journal with native themes, machine-key encrypted binary storage, and optional biometric/passcode lock.

---

## ✨ Features

- ⚡ **Zero-Lag Typing**: Instant UI responsiveness with debounced block-keystream autosave.
- 🔒 **Zero-Knowledge Binary Storage**: Notes are encrypted on disk using machine-specific hardware identity + internal app entropy.
- 󰌆 **Optional Passcode Lock**: Minimalist Hyprlock-inspired clock + glowing pill auth screen (configurable in Settings).
- 📌 **Note Pinning**: Pin key thoughts to the top of your feed (`󰤱 Pinned`).
- 🎨 **14 Handcrafted Aesthetic Themes**: Linear, Void, VHS Amber, Aurora, Cobalt, Sakura, Matrix, and more with instant live previews.
- 📅 **Interactive Calendar Heatmap**: Visual dates highlighting when thoughts were written.
- 🔍 **Real-time Filter**: Instant search across titles, content, and `#tags`.
- 󰈈 **Zen Focus Mode**: Strip sidebar clutter for pure deep writing.

---

## 🚀 Quick Install (One-Liner)

```bash
git clone https://github.com/baanbhaba/bettea-note.git
cd bettea-note
./install.sh
```

### Dependencies
- Python 3.9+
- PyQt5 (`pacman -S python-pyqt5` on Arch / `apt install python3-pyqt5` on Debian/Ubuntu)

---

## ⌨️ Launching

Run from anywhere in your terminal:
```bash
note
```
Or open **Note** from your desktop app launcher (Rofi, Wofi, GNOME, KDE).

---

## 🗑️ Uninstall

```bash
./uninstall.sh
```
*(Your notes at `~/.local/share/.note_data` will be safely preserved).*
