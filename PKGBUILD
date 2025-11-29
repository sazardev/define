# Maintainer: sazardev <your-email@example.com>
pkgname=define
pkgver=2.0.0
pkgrel=1
pkgdesc="Advanced Offline Dictionary CLI - definitions, synonyms, antonyms, and more"
arch=('any')
url="https://github.com/sazardev/define"
license=('MIT')
depends=('bash' 'wordnet' 'coreutils' 'grep' 'sed' 'gawk')
optdepends=(
    'aspell: Spell checking support'
    'aspell-en: English spell checking'
    'aspell-es: Spanish spell checking'
    'hunspell: Advanced spell checking'
    'hunspell-en_us: US English dictionary'
)
source=("$pkgname-$pkgver.tar.gz::https://github.com/sazardev/$pkgname/archive/v$pkgver.tar.gz")
sha256sums=('SKIP')

package() {
    cd "$srcdir/$pkgname-$pkgver"
    
    # Install binary
    install -Dm755 bin/define "$pkgdir/usr/bin/define"
    
    # Install documentation
    install -Dm644 README.md "$pkgdir/usr/share/doc/$pkgname/README.md"
    install -Dm644 CHANGELOG.md "$pkgdir/usr/share/doc/$pkgname/CHANGELOG.md"
    install -Dm644 DEPENDENCIES.md "$pkgdir/usr/share/doc/$pkgname/DEPENDENCIES.md"
    
    # Install license
    install -Dm644 LICENSE "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}
