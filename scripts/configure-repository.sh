#!/usr/bin/env bash
set -Eeuo pipefail

if [[ $# -ne 2 ]]; then
  printf 'Usage: %s GITHUB_OWNER REPOSITORY_NAME\n' "$0" >&2
  exit 2
fi

owner="$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')"
repository="$(printf '%s' "$2" | tr '[:upper:]' '[:lower:]')"

[[ "$owner" =~ ^[a-z0-9]([a-z0-9-]{0,37}[a-z0-9])?$ ]] \
  || { printf 'Invalid GitHub owner: %s\n' "$owner" >&2; exit 2; }
[[ "$owner" != *--* ]] \
  || { printf 'GitHub owners cannot contain consecutive hyphens: %s\n' "$owner" >&2; exit 2; }
[[ "$repository" =~ ^[a-z0-9._-]+$ ]] \
  || { printf 'Invalid repository name: %s\n' "$repository" >&2; exit 2; }

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

while IFS= read -r -d '' file; do
  sed -i.bak \
    -e "s/YOUR_GITHUB_USERNAME/${owner}/g" \
    -e "s/YOUR_REPOSITORY_NAME/${repository}/g" \
    "$file"
  rm -f "${file}.bak"
done < <(find "$repo_root" -type f \
  ! -path '*/.git/*' \
  ! -name 'configure-repository.sh' \
  -print0)

printf 'Configured repository references for https://github.com/%s/%s\n' "$owner" "$repository"
printf 'Next: review the changes and run ./scripts/validate.sh\n'
