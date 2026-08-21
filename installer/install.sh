#!/usr/bin/env bash
# ==============================================================================
# Note - Automated Linux User & System Installer
# ==============================================================================
set -e

APP_NAME="note"
DISPLAY_NAME="Note"
PREFIX="${HOME}/.local"
BIN_DIR="${PREFIX}/bin"
APP_DIR="${PREFIX}/share/applications"
ICON_DIR="${PREFIX}/share/icons"
HICOLOR_DIR="${PREFIX}/share/icons/hicolor/512x512/apps"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

echo "Installing ${DISPLAY_NAME}..."

# 1. Create target directories
FONT_DIR="${PREFIX}/share/fonts"
mkdir -p "${BIN_DIR}" "${APP_DIR}" "${ICON_DIR}" "${HICOLOR_DIR}" "${FONT_DIR}"

# 2. Install executable binary
if [ -f "${ROOT_DIR}/bin/note" ]; then
    install -m 755 "${ROOT_DIR}/bin/note" "${BIN_DIR}/note"
    install -m 755 "${ROOT_DIR}/bin/note" "${BIN_DIR}/note-gui"
else
    echo "Error: Could not find ${ROOT_DIR}/bin/note"
    exit 1
fi

# 3. Install icons and bundled fonts
if [ -f "${ROOT_DIR}/assets/note.png" ]; then
    install -m 644 "${ROOT_DIR}/assets/note.png" "${ICON_DIR}/note.png"
    install -m 644 "${ROOT_DIR}/assets/note.png" "${HICOLOR_DIR}/note.png"
fi

if [ -d "${ROOT_DIR}/assets/fonts" ]; then
    cp -r "${ROOT_DIR}/assets/fonts/"* "${FONT_DIR}/" 2>/dev/null || true
    command -v fc-cache >/dev/null 2>&1 && fc-cache -f "${FONT_DIR}" || true
fi

# 4. Install Desktop Entry
cat << DESKTOP_EOF > "${APP_DIR}/note.desktop"
[Desktop Entry]
Version=1.0
Type=Application
Name=Note
GenericName=Journal & Markdown Editor
Comment=Encrypted Local Thought Journal & Knowledge Vault
Exec=${BIN_DIR}/note
Icon=note
Categories=Utility;TextEditor;Office;
Keywords=journal;notes;markdown;vim;thoughts;
Terminal=false
StartupNotify=true
StartupWMClass=Note
DESKTOP_EOF
chmod 644 "${APP_DIR}/note.desktop"

# 5. Update Desktop and Icon caches if available
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "${APP_DIR}" || true
command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache "${PREFIX}/share/icons/hicolor" || true

echo "✅ ${DISPLAY_NAME} installed successfully!"
echo "   • Executable: ${BIN_DIR}/note"
echo "   • Launcher:   ${APP_DIR}/note.desktop"
echo "   • Icon:       ${ICON_DIR}/note.png"
echo ""
echo "Launch with: note"
