#!/usr/bin/env bash
# nsal-check.sh: mechanical checks only. It does not establish legal compliance.
# Usage:
#   nsal-check.sh notice <project-dir>   check LICENSE notice fields
#   nsal-check.sh links <repo-dir>       check relative Markdown links
#   nsal-check.sh dupes <project-dir>    flag several license files
#   nsal-check.sh checksum <file> <sha256>
#   nsal-check.sh spdx <expression>      accept only LicenseRef-NSAL-<n>.<n> (custom reference)
#   nsal-check.sh all <repo-dir>
set -u
fail=0
err() { echo "FAIL: $*"; fail=1; }
warn() { echo "WARN: $*"; }
ok() { echo "ok: $*"; }

cmd_notice() {
  d=${1:?dir}
  f="$d/LICENSE"; [ -f "$f" ] || f="$d/LICENSE.md"
  [ -f "$f" ] || { err "no LICENSE in $d"; return; }
  n="$d/NOTICE"; [ -f "$n" ] || n="$f"
  ver=$(grep -oiE 'Nova Source Available License[^.]*version [0-9]+\.[0-9]+|NSAL\)? ?version [0-9]+\.[0-9]+|Version [0-9]+\.[0-9]+' "$f" | head -1)
  [ -n "$ver" ] && ok "version reference: $ver" || err "no version reference in $f"
  holder=$(grep -hE '^[[:space:]]*Copyright \(c\)' "$f" "$d/NOTICE" "$d/README.md" 2>/dev/null | head -1)
  if [ -z "$holder" ]; then err "no copyright line"; 
  elif echo "$holder" | grep -q '\[COPYRIGHT HOLDER\]\|\[YEAR\]'; then err "copyright line still has placeholders: $holder"
  else ok "copyright line: $holder"; fi
  contact=$(grep -hiE 'commercial licensing (contact|inquir)' "$d"/LICENSE* "$d"/README.md "$d"/NOTICE 2>/dev/null | head -1)
  [ -n "$contact" ] && ok "contact line present" || warn "no commercial contact line"
  if echo "$contact" | grep -q '\[CONTACT\]\|\[PROJECT'; then err "contact is a placeholder"; fi
  if grep -rqs 'osh@novamail.store' "$d"/README.md "$d"/NOTICE 2>/dev/null && ! echo "$holder" | grep -q 'Nova Inc'; then
    err "Nova contact used but copyright holder is not Nova Inc."
  fi
  grep -qiE 'OSI[- ]approved' "$d/README.md" 2>/dev/null && ! grep -qiE 'not (an )?(OSI|an OSI)|not OSI' "$d/README.md" && err "README mentions OSI approval without a denial"
  return 0
}
cmd_links() {
  d=${1:?dir}; bad=0
  while IFS= read -r f; do
    dir=$(dirname "$f")
    for l in $(grep -oE '\]\([^)#:[:space:]]+(#[^)]*)?\)' "$f" | sed 's/^](//;s/)$//;s/#.*//'); do
      [ -z "$l" ] && continue
      [ -e "$dir/$l" ] || { echo "FAIL: $f: broken link $l"; bad=1; }
    done
  done < <(find "$d" -name '*.md' -not -path '*/.git/*')
  [ $bad = 0 ] && ok "links resolve" || fail=1
}
cmd_dupes() {
  d=${1:?dir}
  n=$(find "$d" -maxdepth 1 -iname 'LICENSE*' -o -maxdepth 1 -iname 'COPYING*' | grep -vi 'COMMERCIAL-LICENSE' | wc -l)
  [ "$n" -le 1 ] && ok "license files at root: $n" || err "multiple license files at root: $n"
}
cmd_checksum() {
  f=${1:?file}; want=${2:?sha256}
  got=$(sha256sum "$f" | cut -d' ' -f1)
  [ "$got" = "$want" ] && ok "checksum matches (integrity only, not authenticity)" || err "checksum mismatch: got $got"
}
cmd_spdx() {
  e=${1:?expr}
  echo "$e" | grep -qE '^LicenseRef-NSAL-[0-9]+\.[0-9]+$' && ok "custom reference form ok; this is not an official SPDX identifier" || err "not a valid NSAL custom reference: $e"
}
case "${1:-}" in
  notice) cmd_notice "${2:-}";;
  links) cmd_links "${2:-}";;
  dupes) cmd_dupes "${2:-}";;
  checksum) cmd_checksum "${2:-}" "${3:-}";;
  spdx) cmd_spdx "${2:-}";;
  all) cmd_links "${2:-}"; cmd_dupes "${2:-}";;
  *) echo "usage: see header"; exit 2;;
esac
exit $fail
