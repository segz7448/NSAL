#!/usr/bin/env bash
# nsal-check.sh: mechanical checks only. It does not establish legal compliance.
# Usage:
#   nsal-check.sh notice <project-dir>      notice holder, year, contact, version, placement
#   nsal-check.sh version <project-dir>     version references in the project agree
#   nsal-check.sh links <dir>               relative Markdown links resolve
#   nsal-check.sh dupes <project-dir>       several license files at the root
#   nsal-check.sh checksum <file> <sha256>  compare a file to a recorded SHA-256
#   nsal-check.sh spdx <expression>         accept only LicenseRef-NSAL-<n>.<n> (custom, not official SPDX)
#   nsal-check.sh required <repo-dir>       required legal documents exist
#   nsal-check.sh stale <repo-dir>          RC2 referenced as current where RC3 is required
#   nsal-check.sh contact-scope <repo-dir>  Nova contact appears only where Nova is the holder
#   nsal-check.sh grants <license-file>     no unintended MIT/Apache/GPL style commercial grant words
#   nsal-check.sh records <repo-dir>        recorded RC3 (root LICENSE, rc3/LICENSE) and RC2 (versions/rc2/LICENSE) checksums match
#   nsal-check.sh all <repo-dir>            every repository check above
# Exit status is 0 when every check passed, 1 when any failed, 2 on bad usage.
set -u
fail=0
err() { echo "FAIL: $*"; fail=1; }
warn() { echo "WARN: $*"; }
ok() { echo "ok: $*"; }
NOVA_CONTACT='osh@novamail.store'
PLACEHOLDER='\[[A-Z][A-Z ,'"'"'A-Z]*\]'

license_file() { # print the root license file path or nothing
  for n in LICENSE LICENSE.md LICENSE.txt; do [ -f "$1/$n" ] && { echo "$1/$n"; return; }; done
}

cmd_notice() {
  d=${1:?dir}
  f=$(license_file "$d"); [ -n "$f" ] || { err "no LICENSE in $d"; return; }
  # Notice sources in priority order. The LICENSE file is read last, and only for a
  # concrete notice, so a template placeholder in the universal text is never mistaken for the holder.
  line=""; src=""
  for s in "$d/NOTICE" "$d/README.md" "$f"; do
    [ -f "$s" ] || continue
    l=$(grep -hE '^[[:space:]]*Copyright \(c\)' "$s" 2>/dev/null | grep -vE "$PLACEHOLDER" | head -1)
    if [ -n "$l" ]; then line=$l; src=$s; break; fi
  done
  if [ -z "$line" ]; then
    if grep -hE '^[[:space:]]*Copyright \(c\)' "$d/NOTICE" "$d/README.md" "$f" 2>/dev/null | grep -qE "$PLACEHOLDER"; then
      err "copyright line has placeholders and no concrete notice exists"
    else err "no copyright notice in NOTICE, README or LICENSE"; fi
    holder=""; year=""
  else
    year=$(echo "$line" | sed -E 's/^[[:space:]]*Copyright \(c\) *([0-9]{4}([-, ]+[0-9]{4})*).*/\1/')
    holder=$(echo "$line" | sed -E 's/^[[:space:]]*Copyright \(c\) *[0-9]{4}([-, ]+[0-9]{4})* *//')
    echo "$year" | grep -qE '^[0-9]{4}' || year=""
    first=${year:0:4}
    if [ -z "$year" ]; then err "copyright year missing or not four digits: $line"
    elif [ "$first" -lt 1990 ] || [ "$first" -gt 2100 ]; then err "copyright year out of range: $first"
    else ok "year $year"; fi
    if [ -z "$holder" ]; then err "copyright holder missing: $line"; else ok "holder: $holder (from $src)"; fi
  fi
  # contact
  cl=""
  for s in "$d/NOTICE" "$d/README.md" "$f"; do
    [ -f "$s" ] || continue
    l=$(grep -hiE 'commercial licensing contact' "$s" 2>/dev/null | grep -vE "$PLACEHOLDER" | head -1)
    [ -n "$l" ] && { cl=$l; break; }
  done
  if [ -z "$cl" ]; then
    if grep -hiE 'commercial licensing contact' "$d/NOTICE" "$d/README.md" "$f" 2>/dev/null | grep -qE "$PLACEHOLDER"; then err "commercial contact is a placeholder"
    else err "no commercial licensing contact line"; fi
  else
    em=$(echo "$cl" | grep -oE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' | head -1)
    if [ -z "$em" ]; then warn "contact has no email address: $cl"; else ok "contact: $em"; fi
    if echo "$cl" | grep -q "$NOVA_CONTACT" && ! echo "$holder" | grep -qi 'Nova Inc'; then
      err "Nova's contact is used but the copyright holder is not Nova Inc."
    fi
  fi
  # notice placement: a concrete notice must exist outside the universal LICENSE text
  if [ -n "$line" ] && [ "$src" = "$f" ] && [ ! -f "$d/NOTICE" ] && ! grep -qE '^[[:space:]]*Copyright \(c\)' "$d/README.md" 2>/dev/null; then
    warn "notice found only inside LICENSE; put it in NOTICE or README and in file headers"
  fi
  if [ -z "$line" ] && [ ! -f "$d/NOTICE" ]; then err "required notice missing (no NOTICE and no README notice)"; fi
  cmd_version "$d"
  if [ -f "$d/README.md" ] && grep -qiE 'OSI[- ]approved' "$d/README.md" && ! grep -qiE 'not (an )?(OSI|open source)|not OSI|no official' "$d/README.md"; then
    err "README mentions OSI approval without a denial"
  fi
  return 0
}

cmd_version() {
  d=${1:?dir}
  f=$(license_file "$d"); [ -n "$f" ] || return 0
  lv=$(head -5 "$f" | grep -oiE 'version [0-9]+\.[0-9]+' | head -1 | grep -oE '[0-9]+\.[0-9]+')
  [ -n "$lv" ] || { err "no version reference at top of $f"; return; }
  ok "license text version: $lv"
  bad=0
  for s in "$d/NOTICE" "$d/README.md"; do
    [ -f "$s" ] || continue
    for v in $(grep -hoiE '(NSAL|Nova Source Available License[^.]*)[ )]*version [0-9]+\.[0-9]+' "$s" | grep -oE '[0-9]+\.[0-9]+' | sort -u); do
      [ "$v" = "$lv" ] || { err "$s says version $v but LICENSE says $lv"; bad=1; }
    done
  done
  [ $bad = 0 ] && ok "version references agree"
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
  done < <(find "$d" -name '*.md' -not -path '*/.git/*' -not -path '*/tests/*')
  [ $bad = 0 ] && ok "links resolve" || fail=1
}

cmd_dupes() {
  d=${1:?dir}
  n=$(find "$d" -maxdepth 1 \( -iname 'LICENSE*' -o -iname 'COPYING*' \) -not -iname 'COMMERCIAL-LICENSE*' | wc -l)
  [ "$n" -le 1 ] && ok "license files at root: $n" || err "multiple license files at root: $n"
}

cmd_checksum() {
  f=${1:?file}; want=${2:?sha256}
  [ -f "$f" ] || { err "no such file $f"; return; }
  got=$(sha256sum "$f" | cut -d' ' -f1)
  [ "$got" = "$want" ] && ok "checksum matches for $f (integrity only, not authenticity)" || err "checksum mismatch for $f: got $got"
}

cmd_spdx() {
  e=${1:?expr}
  echo "$e" | grep -qE '^LicenseRef-NSAL-[0-9]+\.[0-9]+$' && ok "custom reference form ok; this is not an official SPDX identifier" || err "not a valid NSAL custom reference: $e"
}

cmd_required() {
  d=${1:?dir}; miss=0
  for f in LICENSE README.md COMMERCIAL-LICENSE.md CONTRIBUTING.md CLA.md FAQ.md ADOPTION.md VERSIONING.md GOVERNANCE.md SECURITY.md CHANGELOG.md CODE_OF_CONDUCT.md NOTICE COPYRIGHT-AND-ATTRIBUTION.md REDISTRIBUTION-GUIDE.md PATENT-POLICY.md TRADEMARK-POLICY.md COMPLIANCE-GUIDE.md rc3/LICENSE versions/rc2/LICENSE legal/LEGAL-REVIEW.md legal/LEGAL-DECISIONS.md legal/DRAFTING-DEFECTS.md legal/RELEASE-READINESS.md legal/RISK-REGISTER.md legal/AUDIT-PACKAGE.md legal/COMPARATIVE-ANALYSIS.md legal/SCENARIOS-RC3.md legal/RC2-TO-RC3.md docs/commercial-use-matrix.md docs/adoption-standard.md docs/contributor-rights.md docs/copyright-ownership.md docs/legal-architecture.md docs/enforcement-model.md docs/international-considerations.md docs/release-integrity.md docs/security-standard.md .github/CODEOWNERS tools/nsal-check.sh; do
    [ -f "$d/$f" ] || { echo "FAIL: missing required file $f"; miss=1; }
  done
  [ $miss = 0 ] && ok "required legal documents present" || fail=1
}

cmd_stale() {
  d=${1:?dir}; bad=0
  for f in README.md FAQ.md ADOPTION.md COMMERCIAL-LICENSE.md templates rc3; do
    [ -e "$d/$f" ] || continue
    while IFS= read -r l; do
      echo "$l" | grep -qiE 'baseline|historical|versions/rc2|root `?LICENSE|superseded|rc2 to rc3|RC2-TO-RC3' && continue
      echo "FAIL: stale RC2 reference where RC3 is required: $l"; bad=1
    done < <(grep -rniE '\brc ?2\b|release candidate 2' "$d/$f" 2>/dev/null)
  done
  [ $bad = 0 ] && ok "no stale RC2 references in current documents" || fail=1
}

cmd_contact_scope() {
  d=${1:?dir}; bad=0
  # Files that must never carry Nova's contact: the universal license text and adopter templates/examples.
  for f in rc3/LICENSE versions/rc2/LICENSE templates/copyright-notice.txt templates/adoption-notice.txt examples/basic-project/LICENSE examples/independent-adoption/README.md; do
    [ -f "$d/$f" ] && grep -q "$NOVA_CONTACT" "$d/$f" && { echo "FAIL: Nova contact in $f"; bad=1; }
  done
  # The rc2 historical file is allowed to be silent about it; the root LICENSE may not name it either.
  [ -f "$d/LICENSE" ] && grep -q "$NOVA_CONTACT" "$d/LICENSE" && { echo "FAIL: Nova contact in LICENSE"; bad=1; }
  [ $bad = 0 ] && ok "Nova contact absent from universal text, templates and adopter examples" || fail=1
}

cmd_grants() {
  f=${1:?file}
  [ -f "$f" ] || { err "no such file $f"; return; }
  bad=0
  for p in 'sublicense, and/or sell' 'without restriction' 'irrevocable' 'perpetual' 'GNU General' 'copyleft' 'MIT OR Apache' 'Apache-2.0 OR' 'free of charge, to any person'; do
    grep -qiF "$p" "$f" && { echo "FAIL: $f contains phrase associated with a broad third-party grant: $p"; bad=1; }
  done
  grep -qiE 'no (right to )?Commercial Use is granted|Commercial Agreement' "$f" || { echo "FAIL: $f has no commercial agreement requirement"; bad=1; }
  [ $bad = 0 ] && ok "no broad commercial permission words in $f (a word check, not a legal review)" || fail=1
}

cmd_records() {
  d=${1:?dir}
  r2=$(grep -E '\(rc2, not a release' "$d/CHANGELOG.md" | grep -oE '[0-9a-f]{64}' | head -1)
  r3=$(grep -E 'RC3 candidate LICENSE SHA-256' "$d/CHANGELOG.md" | grep -oE '[0-9a-f]{64}' | head -1)
  [ -n "$r2" ] && cmd_checksum "$d/versions/rc2/LICENSE" "$r2" || err "no recorded RC2 checksum in CHANGELOG.md"
  [ -n "$r3" ] && cmd_checksum "$d/LICENSE" "$r3" || err "no recorded RC3 checksum in CHANGELOG.md"
  [ -n "$r3" ] && cmd_checksum "$d/rc3/LICENSE" "$r3"
}

cmd_all() {
  d=${1:?dir}
  cmd_required "$d"; cmd_links "$d"; cmd_dupes "$d"; cmd_stale "$d"; cmd_contact_scope "$d"
  cmd_grants "$d/rc3/LICENSE"; cmd_records "$d"
  cmd_version "$d"
  head -3 "$d/rc3/LICENSE" | grep -q 'RC3' || err "rc3/LICENSE does not say RC3"
  head -3 "$d/LICENSE" | grep -q 'RC3' || err "root LICENSE does not say RC3"
  cmp -s "$d/LICENSE" "$d/rc3/LICENSE" || err "root LICENSE differs from rc3/LICENSE"
}

case "${1:-}" in
  notice) cmd_notice "${2:-}";;
  version) cmd_version "${2:-}";;
  links) cmd_links "${2:-}";;
  dupes) cmd_dupes "${2:-}";;
  checksum) cmd_checksum "${2:-}" "${3:-}";;
  spdx) cmd_spdx "${2:-}";;
  required) cmd_required "${2:-}";;
  stale) cmd_stale "${2:-}";;
  contact-scope) cmd_contact_scope "${2:-}";;
  grants) cmd_grants "${2:-}";;
  records) cmd_records "${2:-}";;
  all) cmd_all "${2:-}";;
  *) sed -n '2,17p' "$0"; exit 2;;
esac
exit $fail
