#!/usr/bin/env bash
set -e

PREFIX="${HOME}/.local"
echo "🗑️  Uninstalling Note..."

rm -f "${PREFIX}/bin/note"
rm -f "${PREFIX}/bin/note-gui"
rm -f "${PREFIX}/share/applications/note.desktop"
rm -f "${PREFIX}/share/icons/note.png"
rm -f "${PREFIX}/share/icons/hicolor/512x512/apps/note.png"

command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "${PREFIX}/share/applications" || true
command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache "${PREFIX}/share/icons/hicolor" || true

echo "✅ Note uninstalled."
echo "Note: Your data in ~/.local/share/.note_data was preserved."
