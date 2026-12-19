#!/usr/bin/env bash
# Fetch original OMG files, then use them offline. Never add .downloads to Git.
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
dest="$root/.downloads"
usage() { printf 'Usage: %s [--check]\n' "${0##*/}" >&2; }

if [[ ${1:-} == --check && $# == 1 ]]; then
  if [[ ! -d $dest ]]; then
    printf 'No local CWM files. Run %s without --check first.\n' "${0##*/}" >&2
    exit 1
  fi
  (cd -- "$dest" && sha256sum --check "$root/SHA256SUMS")
  exit
fi
if (( $# )); then usage; exit 2; fi

mkdir -p -- "$dest"
tmp=''
trap 'if [[ -n $tmp ]]; then rm -f -- "$tmp"; fi' EXIT
while IFS=$'\t' read -r name url; do
  expected="$(awk -v name="$name" '$2 == name {print $1}' "$root/SHA256SUMS")"
  if [[ ! $expected =~ ^[a-f0-9]{64}$ || $name == */* || $url != https://www.omg.org/spec/CWM/* ]]; then
    printf 'Invalid manifest entry: %s\n' "$name" >&2
    exit 1
  fi
  if [[ -f $dest/$name ]] && (cd -- "$dest" && printf '%s  %s\n' "$expected" "$name" | sha256sum --check --status); then
    continue
  fi
  tmp="$(mktemp "$dest/.cwm-part.XXXXXX")"
  # OMG returns HTTP 403 for the bare Mozilla/5.0 user agent.
  curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' \
    --user-agent 'Academy-CWM/1.0' --connect-timeout 15 --max-time 90 --retry 2 --output "$tmp" "$url" || {
      status=$?
      printf 'Failed to fetch %s from %s\n' "$name" "$url" >&2
      exit "$status"
    }
  if ! printf '%s  %s\n' "$expected" "$tmp" | sha256sum --check --status; then
    printf 'SHA-256 mismatch: %s. Check the OMG source before updating the manifest.\n' "$name" >&2
    exit 1
  fi
  mv -- "$tmp" "$dest/$name"
  tmp=''
done < "$root/sources.tsv"
(cd -- "$dest" && sha256sum --check "$root/SHA256SUMS")
