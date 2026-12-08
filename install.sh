#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Usage: bash install.sh {claude|codex|both} [--user] [skill ...]\n'
  printf 'Run from the target project root, or add --user for user scope.\n'
}

if [[ ${1:-} == --help || ${1:-} == -h ]]; then
  usage
  exit 0
fi

client="${1:-}"
case "$client" in
  claude|codex|both) shift ;;
  *) usage >&2; exit 2 ;;
esac

base="$PWD"
if [[ ${1:-} == --user ]]; then
  base="${HOME:?Set HOME to use --user}"
  shift
fi

case "$client" in
  claude) targets=("$base/.claude/skills") ;;
  codex)  targets=("$base/.agents/skills") ;;
  both)   targets=("$base/.claude/skills" "$base/.agents/skills") ;;
esac

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

if [[ $# -eq 0 ]]; then
  shopt -s nullglob
  for manifest in "$root"/skills/*/SKILL.md; do
    folder="${manifest%/SKILL.md}"
    set -- "$@" "${folder##*/}"
  done
  if [[ $# -eq 0 ]]; then
    printf 'No skills found in %s\n' "$root/skills" >&2
    exit 1
  fi
fi

for skill in "$@"; do
  if [[ ! "$skill" =~ ^[a-z0-9][a-z0-9-]*$ || ! -f "$root/skills/$skill/SKILL.md" ]]; then
    printf 'Unknown skill: %s\n' "$skill" >&2
    exit 2
  fi
done

# Check every selected destination before installing any skills.
for target in "${targets[@]}"; do
  for skill in "$@"; do
    dest="$target/$skill"
    if [[ -e "$dest" || -L "$dest" ]]; then
      if [[ -L "$dest" || ! -d "$dest" ]] || ! diff -qr "$root/skills/$skill" "$dest" >/dev/null; then
        printf 'Existing skill differs: %s\n' "$dest" >&2
        exit 1
      fi
    fi
  done
done

for target in "${targets[@]}"; do
  mkdir -p -- "$target"
  for skill in "$@"; do
    dest="$target/$skill"
    if [[ ! -e "$dest" && ! -L "$dest" ]]; then
      mkdir -- "$dest"
      cp -R -- "$root/skills/$skill/." "$dest/"
    fi
  done
  printf 'Skills available in %s\n' "$target"
done
