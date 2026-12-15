#!/usr/bin/env bash
# Retrieve the complete OpenUP reference site without adding it to Git.
set -euo pipefail

root=$(cd -- "$(dirname -- "$0")" && pwd)
cache="$root/.downloads"
name=openup_published_1.5.1.5_20121212.zip
url="https://archive.eclipse.org/epf/downloads/OpenUP/published/$name"
sha=0f49199f96186e89ac596b3cc128c20f63a332f89ab4cb5058dbdd96ed7ef09e

mkdir -p -- "$cache"
tmp=$(mktemp -d "$cache/.openup.XXXXXXXX")
trap 'rm -rf -- "$tmp"' EXIT

verify() {
  printf '%s  %s\n' "$sha" "$1" | sha256sum --check --status
}

if [[ ! -f "$cache/$name" ]] || ! verify "$cache/$name"; then
  curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' \
    --connect-timeout 15 --max-time 120 --output "$tmp/$name" "$url"
  if ! verify "$tmp/$name"; then
    printf 'OpenUP archive checksum mismatch; not extracting.\n' >&2
    exit 1
  fi
  mv -- "$tmp/$name" "$cache/$name"
fi

# Extract only after the pinned bytes have been verified.
unzip -qo "$cache/$name" -d "$cache"
printf 'OpenUP references: %s\n' "$cache/openup"

