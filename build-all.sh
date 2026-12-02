
#!/usr/bin/env bash

set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PKGBUILDS_DIR="$ROOT_DIR/PKGBUILDs"

if [[ "$EUID" -eq 0 ]]; then
    echo "Erro: não executes este script como root."
    echo "Executa-o com o teu utilizador normal."
    exit 1
fi

# Ordem de construção baseada nas dependências dos pacotes.
PACKAGES=(
    cutefish-icon-theme
    lzfse
    cutefish-toolkit
    cutefish-framework
    cutefish-ghostty-vt
    cutefish-qt-plugins
    cutefish-core
    cutefish-compositor
    cutefish-disk-utility
    cutefish-filemanager
    cutefish-preview
    cutefish-system-monitor
    cutefish-clock
    cutefish-terminal
    xdg-desktop-portal-cutefish
    cutefish-settings
)

echo "=========================================="
echo "       Cutefish Arch Linux Builder"
echo "=========================================="
echo

for package in "${PACKAGES[@]}"; do
    PKG_DIR="$PKGBUILDS_DIR/$package"

    if [[ ! -f "$PKG_DIR/PKGBUILD" ]]; then
        echo "ERRO: PKGBUILD não encontrado: $package"
        exit 1
    fi

    echo
    echo "=========================================="
    echo " A construir: $package"
    echo "=========================================="

    (
        cd "$PKG_DIR"
        makepkg --cleanbuild --syncdeps --install
    )

    echo
    echo "Concluído: $package"
done

echo
echo "=========================================="
echo " Todos os pacotes foram construídos!"
echo "=========================================="

