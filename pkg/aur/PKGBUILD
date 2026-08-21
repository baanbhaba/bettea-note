# Maintainer: baanbhaba <baanbhaba@users.noreply.github.com>
pkgname=bettea-note-bin
pkgver=3.7.0
pkgrel=1
pkgdesc="Encrypted Local Thought Journal & Knowledge Vault with Dynamic Theming"
arch=('x86_64')
url="https://github.com/baanbhaba/bettea-note"
license=('MIT')
provides=('note' 'note-gui' 'bettea-note')
conflicts=('note-git')

source_x86_64=("${pkgname}-${pkgver}::https://github.com/baanbhaba/bettea-note/releases/download/v${pkgver}/bettea-note-linux-x86_64"
               "note.png::https://raw.githubusercontent.com/baanbhaba/bettea-note/main/assets/note.png"
               "note.desktop::https://raw.githubusercontent.com/baanbhaba/bettea-note/main/desktop/note.desktop")
sha256sums_x86_64=('SKIP'
                   'SKIP'
                   'SKIP')

package() {
    install -Dm755 "${srcdir}/${pkgname}-${pkgver}" "${pkgdir}/usr/bin/note"
    ln -s /usr/bin/note "${pkgdir}/usr/bin/note-gui"
    ln -s /usr/bin/note "${pkgdir}/usr/bin/bettea-note"
    install -Dm644 "${srcdir}/note.png" "${pkgdir}/usr/share/icons/hicolor/512x512/apps/note.png"
    install -Dm644 "${srcdir}/note.desktop" "${pkgdir}/usr/share/applications/note.desktop"
}
