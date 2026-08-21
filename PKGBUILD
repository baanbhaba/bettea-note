# Maintainer: baanbhaba <baanbhaba@users.noreply.github.com>
pkgname=bettea-note-bin
pkgver=3.0.0
pkgrel=1
pkgdesc="Encrypted Local Thought Journal & Knowledge Vault with Dynamic Theming"
arch=('any')
url="https://github.com/baanbhaba/bettea-note"
license=('MIT')
depends=('python' 'python-pyqt5')
provides=('note' 'note-gui' 'bettea-note')
conflicts=('note-git')

package() {
    install -Dm755 "${srcdir}/bin/note" "${pkgdir}/usr/bin/note"
    ln -s /usr/bin/note "${pkgdir}/usr/bin/note-gui"
    ln -s /usr/bin/note "${pkgdir}/usr/bin/bettea-note"
    install -Dm644 "${srcdir}/assets/note.png" "${pkgdir}/usr/share/icons/hicolor/512x512/apps/note.png"
    install -Dm644 "${srcdir}/assets/fonts/JetBrainsMonoNerdFont-Regular.ttf" "${pkgdir}/usr/share/fonts/TTF/JetBrainsMonoNerdFont-Regular.ttf"
    install -Dm644 "${srcdir}/desktop/note.desktop" "${pkgdir}/usr/share/applications/note.desktop"
}
