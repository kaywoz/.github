#!/usr/bin/env bash
# sync-block.sh SOURCE TARGET NAME
# Replaces everything between these two lines in TARGET with the contents of SOURCE:
#   <!-- shared:NAME begin (synced from kaywoz/.github, edit it there) -->
#   <!-- shared:NAME end -->
# Exit 0 = changed or unchanged, 3 = markers missing (target skipped), other = error.
set -euo pipefail

src="$1"; target="$2"; name="$3"
begin="<!-- shared:${name} begin (synced from kaywoz/.github, edit it there) -->"
end="<!-- shared:${name} end -->"

[ -f "$src" ] || { echo "source missing: $src" >&2; exit 1; }
[ -f "$target" ] || { echo "target missing: $target" >&2; exit 3; }
if [ "$(grep -cxF -- "$begin" "$target")" != 1 ] || [ "$(grep -cxF -- "$end" "$target")" != 1 ]; then
  echo "markers for '$name' missing or duplicated in $target; skipped" >&2
  exit 3
fi

tmp="$(mktemp)"
awk -v b="$begin" -v e="$end" -v src="$src" '
  $0 == b { print; while ((getline line < src) > 0) print line; skip = 1; next }
  $0 == e { skip = 0 }
  !skip
' "$target" >"$tmp"
mv "$tmp" "$target"
