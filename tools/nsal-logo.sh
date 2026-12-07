#!/usr/bin/env bash
# nsal-logo.sh: insert, carry and check the NOVA INC. logo that NSAL Section 11.4 requires.
# Mechanical only. It does not establish legal compliance.
# Usage:
#   nsal-logo.sh insert <README.md>   put the logo block first under the "## License" heading (adds the
#                                     section if missing) and create NSAL-CREDITS.md beside the README
#   nsal-logo.sh check <project-dir>  README has the logo first under "## License" (exact source, alt text,
#                                     width 168 or more, not hidden); NSAL-CREDITS.md exists and carries it;
#                                     every other Markdown, HTML or text file that names the Nova Source
#                                     Available License also carries it
#   nsal-logo.sh snippet <html|markdown|text>  print the logo for a website, About or credits screen
# Exit status: 0 ok, 1 check failed, 2 bad usage.
set -u
URL='https://raw.githubusercontent.com/segz7448/NSAL/main/assets/nova-inc-logo.svg'
ALT='NOVA INC. (animated logo)'
LOGO_HOME='https://license.novamail.store/'
BLOCK='<p><a href="'"$LOGO_HOME"'"><img src="'"$URL"'" alt="'"$ALT"'" width="168" height="36"></a></p>'
CREDITS_BODY='# NSAL credits and logo notice

'"$BLOCK"'

This software is licensed under the Nova Source Available License (NSAL) version 1.0. NSAL Section 11.4 requires everyone who uses, copies, modifies, distributes, hosts or ships it, or who copies the license text, to show the animated NOVA INC. logo above wherever they present the software, its license or its documentation (README License section, website, package page, and any about or credits screen), and to keep the logo and this file with every copy, modification and distribution. Do not remove, alter, hide or replace them.

The logo shows only that this software uses NSAL. It does not mean Nova Inc. owns, approves or endorses this software, and it gives Nova Inc. no right in it. The logo is a mark of Nova Inc. Trademarked; clearance completed and publicly verified. Nothing here promises that the condition can be enforced.
'
cmd_insert() {
  f=${1:?README path}
  [ -f "$f" ] || { echo "FAIL: no such file $f"; return 1; }
  if grep -qxF "## License" "$f"; then
    first=$(awk '/^## License$/{s=1;next} /^## /{s=0} s&&NF{print;exit}' "$f")
    if [ "$first" = "$BLOCK" ]; then echo "ok: logo already first under ## License in $f"
    else
      grep -qF "$URL" "$f" && echo "note: the logo appears elsewhere in $f; adding it first under ## License"
      awk -v b="$BLOCK" '{print} /^## License$/ && !d {print ""; print b; d=1}' "$f" > "$f.tmp" && mv "$f.tmp" "$f"
      echo "ok: logo block inserted in $f"
    fi
  else
    printf '\n## License\n\n%s\n' "$BLOCK" >> "$f"; echo "ok: logo block inserted in $f"
  fi
  c="$(dirname "$f")/NSAL-CREDITS.md"
  if [ -f "$c" ] && grep -qF "$URL" "$c"; then echo "ok: $c already carries the logo"
  else printf '%s' "$CREDITS_BODY" > "$c"; echo "ok: wrote $c (keep it with every copy of the software)"; fi
}
cmd_check() {
  d=${1:?project dir}; bad=0; r="$d/README.md"
  [ -f "$r" ] || { echo "FAIL: no README.md in $d"; return 1; }
  grep -qxF "## License" "$r" || { echo "FAIL: README.md has no ## License section"; bad=1; }
  first=$(awk '/^## License$/{s=1;next} /^## /{s=0} s&&NF{print;exit}' "$r")
  echo "$first" | grep -qF "$URL" || { echo "FAIL: the logo is not the first content under the README ## License heading"; bad=1; }
  echo "$first" | grep -qF "alt=\"$ALT\"" || { echo "FAIL: the logo image does not carry the required alt text"; bad=1; }
  w=$(echo "$first" | grep -oE 'width="[0-9]+"' | grep -oE '[0-9]+' | head -1)
  { [ -n "$w" ] && [ "$w" -ge 168 ]; } || { echo "FAIL: the logo width is missing or below 168 pixels"; bad=1; }
  echo "$first" | grep -qiE 'display: *none|hidden|<details' && { echo "FAIL: the logo is hidden"; bad=1; }
  c="$d/NSAL-CREDITS.md"
  if [ ! -f "$c" ]; then echo "FAIL: NSAL-CREDITS.md (logo notice file) is missing"; bad=1
  else grep -qF "$URL" "$c" || { echo "FAIL: NSAL-CREDITS.md does not carry the logo"; bad=1; }; fi
  while IFS= read -r f; do
    [ "$f" = "$r" ] && continue
    grep -qF "$URL" "$f" || { echo "FAIL: $f presents NSAL but does not carry the logo"; bad=1; }
  done < <(grep -rlE 'Nova Source Available License' "$d" \( --include='*.md' --include='*.html' --include='*.htm' --include='*.txt' \) --exclude-dir=.git --exclude-dir=legal --exclude-dir=decisions --exclude-dir=tests --exclude-dir=versions --exclude-dir=rc3 --exclude-dir=rc4 --exclude=CHANGELOG.md --exclude=NSAL-CREDITS.md 2>/dev/null)
  if [ $bad = 0 ]; then echo "ok: required NSAL logo present"; return 0; fi
  return 1
}
cmd_snippet() {
  case "${1:-}" in
    html) echo "$BLOCK";;
    markdown) echo "[![${ALT}](${URL})](${LOGO_HOME})";;
    text) echo "NOVA INC. ${URL}";;
    *) echo "usage: nsal-logo.sh snippet html|markdown|text" >&2; return 2;;
  esac
}
case "${1:-}" in
  insert) cmd_insert "${2:-}";;
  check) cmd_check "${2:-}";;
  snippet) cmd_snippet "${2:-}";;
  *) sed -n '2,14p' "$0"; exit 2;;
esac
