#!/usr/bin/env bash
# karyanss clean installer
# This installer does not download or install Channel404 Manager binaries.
set -Eeuo pipefail

PREFIX="${KARYANSS_PREFIX:-/usr/local/lib/karyanss}"
BIN_DIR="${KARYANSS_BIN_DIR:-/usr/local/bin}"

fail() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }
info() { printf 'INFO: %s\n' "$*"; }

[[ ${EUID:-$(id -u)} -eq 0 ]] || fail 'Run as root.'

install -d -m 0755 "$PREFIX" "$BIN_DIR"

cat > "$BIN_DIR/karyanss" <<'EOF'
#!/usr/bin/env bash
set -u
case "${1:-info}" in
  info)
    echo 'karyanss clean installer'
    echo 'No Channel404 binary or external license validation is installed.'
    echo 'No /usr/local/bin/menu overwrite was performed.'
    echo 'Install root: /usr/local/lib/karyanss'
    ;;
  status)
    echo 'Installed files:'
    find /usr/local/lib/karyanss -maxdepth 2 -type f -printf '%p\n' 2>/dev/null || true
    ;;
  *)
    echo 'Usage: karyanss [info|status]'
    exit 2
    ;;
esac
EOF
chmod 0755 "$BIN_DIR/karyanss"

cat > "$PREFIX/README.txt" <<'EOF'
karyanss clean distribution

This package intentionally contains no Channel404 Manager binary, serial-key
checker, license API call, or proprietary menu replacement. It installs only
the karyanss command and does not modify /usr/local/bin/menu.
EOF
chmod 0644 "$PREFIX/README.txt"

info 'Clean installation completed.'
echo 'Run: karyanss info'
echo 'No Channel404 binary or external license validation was installed.'
