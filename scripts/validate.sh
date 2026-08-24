#!/usr/bin/env bash
set -Eeuo pipefail

allow_placeholders=false
if [[ "${1:-}" == "--allow-placeholders" ]]; then
  allow_placeholders=true
elif [[ $# -gt 0 ]]; then
  printf 'Usage: %s [--allow-placeholders]\n' "$0" >&2
  exit 2
fi

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

command -v xmllint >/dev/null 2>&1 \
  || { printf 'xmllint is required (package: libxml2-utils)\n' >&2; exit 1; }

xmllint --noout ca_profile.xml templates/*.xml
bash -n rootfs/usr/local/bin/project-nomad-unraid

if command -v docker >/dev/null 2>&1 && docker compose version >/dev/null 2>&1; then
  APP_KEY=0123456789abcdef0123456789abcdef \
  MYSQL_ROOT_PASSWORD=0123456789abcdef0123456789abcdef \
  DB_PASSWORD=0123456789abcdef0123456789abcdef \
  NOMAD_CONFIG_PATH=/mnt/user/appdata/project-nomad \
  NOMAD_STORAGE_PATH=/mnt/user/project-nomad \
  NOMAD_PORT=8080 \
  NOMAD_DOZZLE_PORT=9999 \
  NOMAD_URL=http://192.0.2.10:8080 \
    docker compose -f rootfs/opt/project-nomad-unraid/compose.yml config --quiet
else
  printf 'Warning: Docker Compose is unavailable; skipped Compose rendering validation.\n' >&2
fi

if rg -n 'YOUR_[A-Z_]+' . \
    -g '!scripts/configure-repository.sh' \
    -g '!scripts/validate.sh'; then
  if [[ "$allow_placeholders" == "true" ]]; then
    printf 'Warning: repository identity placeholders remain (allowed for this scaffold check).\n' >&2
  else
    printf 'Repository identity placeholders remain. Run scripts/configure-repository.sh.\n' >&2
    exit 1
  fi
fi

printf 'Validation passed.\n'
