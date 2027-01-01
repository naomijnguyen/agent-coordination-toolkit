#!/usr/bin/env bash
#
# Copy the skill at the top of this repo into plugins/, where the Claude Code
# marketplace looks for it. Edit the files at the top, never the copy.
#
#   scripts/sync_plugin.sh           update the copy
#   scripts/sync_plugin.sh --check   write nothing; exit 1 if the copy differs

set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
dest="$root/plugins/5-agents-1-repo/skills/bootwitch-agents"
# Sessions stay on each computer, so only their README is packaged.
items="SKILL.md OVERVIEW.md ARCHITECTURE.md templates scripts/append_shared_note.sh scripts/start_session.sh handoffs sessions/README.md"

case "${1:-}" in
  '') ;;
  --check)
    differs=0
    for item in $items; do
      diff -qr -x .DS_Store "$root/$item" "$dest/$item" || differs=1
    done
    [ "$differs" -eq 0 ] || echo 'The plugin copy differs. Run scripts/sync_plugin.sh' >&2
    exit "$differs" ;;
  *) printf 'Usage: %s [--check]\n' "$0" >&2; exit 64 ;;
esac

rm -rf "$dest"
for item in $items; do
  mkdir -p "$(dirname -- "$dest/$item")"
  cp -R "$root/$item" "$dest/$item"
done
find "$dest" -name .DS_Store -delete
