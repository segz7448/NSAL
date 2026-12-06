#!/usr/bin/env bash
# nsal-check.sh: mechanical checks only. It does not establish legal compliance.
# Usage:
#   nsal-check.sh notice <project-dir>      notice holder, year, contact, version, placement
#   nsal-check.sh version <project-dir>     version references in the project agree
#   nsal-check.sh links <dir>               relative Markdown links resolve
#   nsal-check.sh dupes <project-dir>       several license files at the root
#   nsal-check.sh checksum <file> <sha256>  compare a file to a recorded SHA-256
#   nsal-check.sh obsolete <repo-dir>       no removed certification or registry wording in any file
#   nsal-check.sh required <repo-dir>       required legal documents exist
#   nsal-check.sh stale <repo-dir>          RC2 referenced as current where RC5 is required
#   nsal-check.sh contact-scope <repo-dir>  Nova contact appears only where Nova is the holder
#   nsal-check.sh grants <license-file>     no unintended MIT/Apache/GPL style commercial grant words
#   nsal-check.sh records <repo-dir>        recorded NSAL 1.0 (root LICENSE), RC5 (rc5/LICENSE, historical), RC4 (rc4/LICENSE, historical), RC3 (rc3/LICENSE, historical) and RC2 (versions/rc2/LICENSE) checksums match
#   nsal-check.sh identity <repo-dir>       exact name, version and status per file, no NASL identity, no MIT OR Apache, no removed certification wording
#   nsal-check.sh claims <repo-dir>         no final-release claim in documents and no statement that legal review is pending
#   nsal-check.sh cla <repo-dir>            CLA is marked in force for new submissions, no automatic assignment, relicensing grant disclosed, acceptance check wired, no claim that contributors have accepted
#   nsal-check.sh registers <repo-dir>      defect and decision register counts, ids, R3-13 everywhere, scenario and gate counts agree
#   nsal-check.sh pinned <repo-dir>         legal/CHECKSUMS.txt matches the files and the CHANGELOG records
#   nsal-check.sh workflow <repo-dir>       CI workflow safety: least privilege, no suppressed failures, pinned actions, required steps, YAML parses
#   nsal-check.sh anchors <repo-dir>        Markdown links with #anchors point to a real heading
#   nsal-check.sh historical <repo-dir>     historical documents are labelled historical; duplicate SECURITY files match
#   nsal-check.sh canonical <repo-dir>      README names the root LICENSE as the canonical NSAL 1.0 text; rc5/LICENSE is the preserved candidate
#   nsal-check.sh staleci <repo-dir>        no stale "not committed, not pushed, not run in CI" wording; publication section present
#   nsal-check.sh inventory <repo-dir>      audit inventory equals the actual file list (no missing, duplicate or invented path; counts agree)
#   nsal-check.sh statusclaims <repo-dir>   D12 records the trademark status and is DECIDED by owner instruction; D1 to D14 list closing evidence
#   nsal-check.sh review3 <repo-dir>        decision range D0 to D16, D14 RC2 versus RC3, branch inventory, current verification, required check
#   nsal-check.sh support <repo-dir>        support and enforcement framework: 14 sections, attribution table, examples A to E, no invented contact, deadline or promise
#   nsal-check.sh occurrence <repo-dir>     occurrence register and per-file treatment match the tree; every defect id is cross-referenced (tools/occurrence-register.py verify)
#   nsal-check.sh releasestatus <repo-dir>  no current governance or readiness document says no tag or release exists (nsal-1.0 is published) unless the line is marked historical
#   nsal-check.sh stalestatus <repo-dir>    no live document calls a decided or closed item (DD-8, DD-10, R3-n, D0 to D16, governing law) open or pending
#   nsal-check.sh currentwording <repo-dir> no pre-decision wording (text silent, no mechanism, no category decided) as current; decided rows agree with LICENSE, NOTICE, D14 and 11.1
#   nsal-check.sh template <repo-dir>       templates/commercial-agreement.txt is a marked draft and states Sections 3.2 to 3.4, 7.1 patent permission, 9.8, 12.3
#   nsal-check.sh brand <repo-dir>          NOVA INC. logo asset, README placements, adoption snippet, no registration claims
#   nsal-check.sh ownership <repo-dir>      ownership evidence record COMPLETED, verification register complete and consistent, no invented registration number, README website and no-transfer statement
#   nsal-check.sh all [repo-dir]            every repository check above (repo-dir defaults to the current directory)
#   Live GitHub verification of the recorded CI run, job and commit runs only with NSAL_ONLINE=1; without it the output says so.
# Exit status is 0 when every check passed, 1 when any failed, 2 on bad usage.
set -u
BANNED='\bO[S]I\b|SP[D]X|Open Source Init[i]ative|LicenseRe[f]|open[s]ource[.]org'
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

cmd_required() {
  d=${1:?dir}; miss=0
  for f in legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md legal/OWNER-DECISIONS-PENDING.md legal/AUDIT-1.md legal/AUDIT-2.md legal/VERIFICATION-EVIDENCE-REGISTER.md legal/RECTIFICATION-REPORT.md examples/fork-and-attribution/README.md LICENSE README.md COMMERCIAL-LICENSE.md CONTRIBUTING.md CLA.md FAQ.md ADOPTION.md VERSIONING.md GOVERNANCE.md SECURITY.md CHANGELOG.md CODE_OF_CONDUCT.md NOTICE COPYRIGHT-AND-ATTRIBUTION.md REDISTRIBUTION-GUIDE.md PATENT-POLICY.md TRADEMARK-POLICY.md COMPLIANCE-GUIDE.md rc3/LICENSE rc4/LICENSE versions/rc2/LICENSE legal/LEGAL-REVIEW.md legal/LEGAL-DECISIONS.md legal/DRAFTING-DEFECTS.md legal/RELEASE-READINESS.md legal/RISK-REGISTER.md legal/AUDIT-PACKAGE.md legal/COMPARATIVE-ANALYSIS.md legal/SCENARIOS-RC3.md legal/RC2-TO-RC3.md legal/RC3-TO-RC4.md templates/readme-license-section.md templates/NSAL-CREDITS.md NSAL-CREDITS.md tools/nsal-logo.sh docs/commercial-use-matrix.md docs/adoption-standard.md docs/contributor-rights.md docs/copyright-ownership.md docs/legal-architecture.md docs/enforcement-model.md docs/international-considerations.md docs/release-integrity.md docs/security-standard.md .github/CODEOWNERS .github/workflows/documentation-check.yml .github/workflows/cla-acceptance.yml tools/nsal-check.sh tools/cla-record-check.py tools/cla-acceptance-check.sh tests/run-tests.sh legal/FULL-REPOSITORY-AUDIT.md legal/CHECKSUMS.txt legal/COMMERCIAL-BOUNDARY-ANALYSIS.md legal/INTEROPERABILITY-AND-REDISTRIBUTION.md legal/CONTRIBUTION-ANALYSIS.md legal/TRADEMARK-RESEARCH.md legal/THIRD-PARTY-LICENSES.md legal/LICENSE-COMPATIBILITY.md legal/OWNERSHIP-EVIDENCE.md docs/cla-acceptance-process.md templates/cla-acceptance-record.md templates/cla-acceptance-record.schema.json templates/maintainer-merge-checklist.md templates/copyright-notice.txt templates/adoption-notice.txt templates/commercial-request.txt templates/release-checklist.md examples/basic-project/LICENSE examples/independent-adoption/README.md examples/commercial-request/README.md examples/use-cases.md decisions/0001-keep-rc2-license-text.md decisions/0002-mit-and-apache-drafting-foundations.md decisions/0003-rc3-draft-location.md; do
    [ -f "$d/$f" ] || { echo "FAIL: missing required file $f"; miss=1; }
  done
  [ $miss = 0 ] && ok "required legal documents present" || fail=1
}

cmd_stale() {
  d=${1:?dir}; bad=0
  for f in README.md FAQ.md ADOPTION.md COMMERCIAL-LICENSE.md templates rc3 rc4; do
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
  for f in rc3/LICENSE rc4/LICENSE versions/rc2/LICENSE templates/copyright-notice.txt templates/adoption-notice.txt examples/basic-project/LICENSE examples/independent-adoption/README.md; do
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
  r4=$(grep -E 'RC4 candidate LICENSE SHA-256' "$d/CHANGELOG.md" | grep -oE '[0-9a-f]{64}' | head -1)
  r5=$(grep -E 'RC5 candidate LICENSE SHA-256' "$d/CHANGELOG.md" | grep -oE '[0-9a-f]{64}' | head -1)
  [ -n "$r2" ] && cmd_checksum "$d/versions/rc2/LICENSE" "$r2" || err "no recorded RC2 checksum in CHANGELOG.md"
  [ -n "$r3" ] && cmd_checksum "$d/rc3/LICENSE" "$r3" || err "no recorded RC3 checksum in CHANGELOG.md"
  [ -n "$r4" ] && cmd_checksum "$d/rc4/LICENSE" "$r4" || err "no recorded RC4 checksum in CHANGELOG.md"
  r10=$(grep -E 'NSAL 1\.0 LICENSE SHA-256' "$d/CHANGELOG.md" | grep -oE '[0-9a-f]{64}' | head -1)
  [ -n "$r5" ] && cmd_checksum "$d/rc5/LICENSE" "$r5" || err "no recorded RC5 checksum in CHANGELOG.md"
  [ -n "$r10" ] && cmd_checksum "$d/LICENSE" "$r10" || err "no recorded NSAL 1.0 checksum in CHANGELOG.md"
}


NEG="\\b(not|no|never|neither|nor|without|none|cannot|unless|until)\\b|n't"

cmd_identity() {
  d=${1:?dir}; bad=0
  for f in LICENSE rc5/LICENSE rc4/LICENSE rc3/LICENSE; do
    [ -f "$d/$f" ] || { echo "FAIL: missing $f"; bad=1; continue; }
    lab=RC5; [ "$f" = rc4/LICENSE ] && lab=RC4; [ "$f" = rc3/LICENSE ] && lab=RC3
    if [ "$f" = LICENSE ]; then
      [ "$(head -1 "$d/$f")" = "Nova Source Available License (NSAL)" ] || { echo "FAIL: $f first line is not the exact official name"; bad=1; }
      [ "$(sed -n '2p' "$d/$f")" = "Version 1.0" ] || { echo "FAIL: LICENSE line 2 is not exactly Version 1.0"; bad=1; }
      head -8 "$d/$f" | tr '\n' ' ' | grep -qi 'final stable release' || { echo "FAIL: LICENSE does not say it is the final stable release"; bad=1; }
      head -8 "$d/$f" | tr '\n' ' ' | grep -qiE 'release candidate|pending legal review' && { echo "FAIL: LICENSE still describes itself as a candidate or pending review"; bad=1; }
      head -8 "$d/$f" | tr '\n' ' ' | grep -qi 'completed project milestone' || { echo "FAIL: LICENSE does not record the legal review milestone"; bad=1; }
      grep -qiE "$BANNED" "$d/$f" && { echo "FAIL: $f still carries removed certification wording"; bad=1; }
      grep -qiE 'NASL|Nova All-purpose' "$d/$f" && { echo "FAIL: $f carries NASL identity"; bad=1; }
      grep -qiE 'MIT OR Apache|Apache-2\.0 OR|MIT AND Apache|OR MIT' "$d/$f" && { echo "FAIL: $f offers a dual MIT or Apache option"; bad=1; }
      continue
    fi
    [ "$(head -1 "$d/$f")" = "Nova Source Available License (NSAL)" ] || { echo "FAIL: $f first line is not the exact official name"; bad=1; }
    sed -n '2p' "$d/$f" | grep -q "Version 1.0 $lab" || { echo "FAIL: $f line 2 does not state Version 1.0 $lab"; bad=1; }
    case "$f" in
      rc5/LICENSE)
        sed -n '2p' "$d/$f" | grep -qi 'pending' && { echo "FAIL: $f describes legal review as pending"; bad=1; }
        head -8 "$d/$f" | tr '\n' ' ' | grep -qi 'not a final stable release' || { echo "FAIL: $f does not say it is not a final stable release"; bad=1; }
        head -8 "$d/$f" | tr '\n' ' ' | grep -qi 'completed project milestone' || { echo "FAIL: $f does not record the legal review milestone"; bad=1; }
        grep -qiE "$BANNED" "$d/$f" && { echo "FAIL: $f still carries removed certification wording"; bad=1; };;
      *) head -8 "$d/$f" | grep -qi 'pending legal review' || { echo "FAIL: $f (preserved history) no longer carries its original pending legal review wording"; bad=1; };;
    esac
    grep -qiE 'NASL|Nova All-purpose' "$d/$f" && { echo "FAIL: $f carries NASL identity"; bad=1; }
    grep -qiE 'MIT OR Apache|Apache-2\.0 OR|MIT AND Apache|OR MIT' "$d/$f" && { echo "FAIL: $f offers a dual MIT or Apache option"; bad=1; }
  done
  [ -f "$d/versions/rc2/LICENSE" ] && { head -1 "$d/versions/rc2/LICENSE" | grep -q 'Nova Source Available License' || { echo "FAIL: versions/rc2/LICENSE first line changed"; bad=1; }; }
  [ $bad = 0 ] && ok "license identity: official name, version and status per file, RC5 free of removed certification wording, RC4 and RC3 preserved, no NASL or dual option" || fail=1
}

cmd_claims() {
  d=${1:?dir}; bad=0
  while IFS= read -r f; do
    case "$f" in */tests/*|*/.git/*|*/versions/*|*/rc3/*|*/rc4/*|*/CHANGELOG.md|*/legal/RC2-TO-RC3.md|*/legal/GAP-ANALYSIS.md|*/legal/BASELINE-REPORT.md|*/legal/SCENARIOS*.md|*/legal/COMPARATIVE-ANALYSIS.md|*/legal/DRAFTING-DEFECTS.md|*/legal/*HISTORICAL.md|*/legal/FINAL-AUDIT-REPORT.md|*/legal/AUDIT-*.md|*/tools/*) continue;; esac
    while IFS= read -r l; do
      echo "$l" | grep -qiE "$NEG|historical|was |earlier|RC4" && continue
      echo "FAIL: $f: RC3, RC4 or RC5 described as official or final: $l"; bad=1
    done < <(grep -hiE 'RC[345][^.|]*\b(is|as) (an |the )?((official|final) ){1,2}(release|version)' "$f" 2>/dev/null)
    while IFS= read -r l; do
      echo "$l" | grep -qiE "historical|RC4 era|earlier|was |before|rc3|rc4|decision|waived|\(D[0-9]" && continue
      echo "FAIL: $f: legal review described as pending, not done or required: $l"; bad=1
    done < <(grep -hiE '(legal review|attorney review|lawyer review)[^.|]{0,40}(is|are|remains?) (still )?(pending|not done|incomplete|required|awaiting)|pending legal review|awaiting (legal|attorney) (review|approval)|not (been )?legally reviewed|has not been reviewed by a lawyer' "$f" 2>/dev/null)
  done < <(find "$d" -type f \( -name '*.md' -o -name '*.txt' \) -not -path '*/.git/*')
  [ $bad = 0 ] && ok "no final-release claim and no statement that legal review is pending" || fail=1
}

cmd_obsolete() {
  d=${1:?dir}; bad=0
  while IFS= read -r f; do
    rel=${f#$d/}
    grep -qiE "$BANNED" "$f" 2>/dev/null && { echo "FAIL: $rel carries removed certification wording"; bad=1; }
  done < <(find "$d" -type f -not -path '*/.git/*')
  [ $bad = 0 ] && ok "obsolete: no removed certification or registry wording in any file (patterns are written without spelling the names)" || fail=1
}

cmd_cla() {
  d=${1:?dir}; bad=0; f="$d/CLA.md"
  [ -f "$f" ] || { echo "FAIL: CLA.md missing"; fail=1; return; }
  head -12 "$f" | grep -qi 'in force for new submissions' || { echo "FAIL: CLA.md is not marked in force for new submissions near the top"; bad=1; }
  grep -qi 'no acceptance record exists' "$f" || { echo "FAIL: CLA.md does not state that no acceptance record exists yet"; bad=1; }
  grep -qiE 'not a copyright assignment|\*\*license\*\*, not a copyright assignment' "$f" || { echo "FAIL: CLA.md does not say it is not a copyright assignment"; bad=1; }
  grep -qiE 'no ownership transfers|You keep ownership' "$f" || { echo "FAIL: CLA.md does not state that ownership stays with the contributor"; bad=1; }
  grep -qiE 'commercial agreements' "$f" || { echo "FAIL: CLA.md does not disclose the commercial relicensing grant"; bad=1; }
  grep -q 'sublicensing the Contribution as part of the project' "$f" || { echo "FAIL: CLA.md no longer keeps the Section 3(c) commercial relicensing permission of Nova Inc."; bad=1; }
  grep -q 'Acceptance must occur at the time the contribution is submitted' "$f" || { echo "FAIL: CLA.md lacks the owner-approved acceptance-at-submission wording"; bad=1; }
  grep -q 'ten percent (10%) of the applicable eligible licensing income' "$f" && grep -q 'exactly six (6) months' "$f" || { echo "FAIL: CLA.md lacks the owner-approved voluntary pool wording (10% aggregate maximum, six months)"; bad=1; }
  grep -q 'There is no separate individual monetary cap' "$f" || { echo "FAIL: CLA.md pool lacks the no-individual-monetary-cap wording"; bad=1; }
  grep -q 'shall not be shorter than six months or longer than six months' "$f" || { echo "FAIL: CLA.md pool lacks the fixed six-month wording"; bad=1; }
  grep -q 'does not require the applicable Licensor or rights holder to establish a pool' "$f" || { echo "FAIL: CLA.md pool lacks the no-automatic-payment wording"; bad=1; }
  awk '/^## 7\./,0' "$f" | grep -qiE '(fifteen|twenty|twenty-five|thirty) percent|\b(15|20|25|30)%|per contributor|each contributor (may|shall) receive|automatic royalty is|guaranteed to receive' && { echo "FAIL: CLA.md pool section states a higher percentage, a per-contributor amount or a guaranteed payment"; bad=1; }
  grep -qiE 'Nova Inc\. owns|assigns? (all )?(right|title|copyright)|hereby assign' "$f" && { echo "FAIL: CLA.md implies assignment or Nova ownership"; bad=1; }
  while IFS= read -r l; do
    echo "FAIL: false claim that contributors have accepted the CLA: $l"; bad=1
  done < <(grep -rhiE 'all contributors have (signed|accepted)|every contributor has (signed|accepted)|contributors have (signed|accepted) the CLA|acceptance (was|has been) collected from|everyone has accepted the CLA' "$d" --include='*.md' --exclude-dir=.git --exclude-dir=tests --exclude=CHANGELOG.md)
  grep -qi 'ACTIVE for new submissions' "$d/docs/cla-acceptance-process.md" 2>/dev/null || { echo "FAIL: docs/cla-acceptance-process.md does not say the process is ACTIVE for new submissions"; bad=1; }
  grep -qi 'no acceptance record exists' "$d/docs/cla-acceptance-process.md" 2>/dev/null || { echo "FAIL: docs/cla-acceptance-process.md does not state that no acceptance record exists yet"; bad=1; }
  [ -f "$d/.github/workflows/cla-acceptance.yml" ] || { echo "FAIL: .github/workflows/cla-acceptance.yml missing (the acceptance mechanism)"; bad=1; }
  [ -f "$d/tools/cla-acceptance-check.sh" ] || { echo "FAIL: tools/cla-acceptance-check.sh missing"; bad=1; }
  grep -q 'cla-acceptance-check.sh' "$d/.github/workflows/cla-acceptance.yml" 2>/dev/null || { echo "FAIL: cla-acceptance workflow does not run the acceptance check"; bad=1; }
  grep -q 'pull_request' "$d/.github/workflows/cla-acceptance.yml" 2>/dev/null || { echo "FAIL: cla-acceptance workflow does not run on pull requests"; bad=1; }
  grep -qi 'No record exists' "$d/templates/cla-acceptance-record.md" 2>/dev/null || { echo "FAIL: acceptance record template lacks the no-record statement"; bad=1; }
  for k in record_id contributor_legal_name github_account contact_private_ref repository cla_version cla_sha256 accepted_at_utc method contribution_ref capacity scope recorded_by; do
    grep -q "\"$k\"" "$d/templates/cla-acceptance-record.schema.json" 2>/dev/null || { echo "FAIL: CLA record schema lacks field $k"; bad=1; }
  done
  [ $bad = 0 ] && ok "CLA: in force for new submissions, no assignment, relicensing disclosed, record schema complete, acceptance check wired, no acceptance record yet" || fail=1
}

cmd_registers() {
  d=${1:?dir}; bad=0; df="$d/legal/DRAFTING-DEFECTS.md"; ld="$d/legal/LEGAL-DECISIONS.md"
  for i in $(seq 1 14); do
    n=$(grep -cE "^\| DD-$i \|" "$df"); [ "$n" = 1 ] || { echo "FAIL: DD-$i appears $n times in the defect register"; bad=1; }
  done
  for i in $(seq 1 13); do
    n=$(grep -cE "^\| R3-$i \|" "$df"); [ "$n" = 1 ] || { echo "FAIL: R3-$i appears $n times in the defect register"; bad=1; }
  done
  head -1 "$df" | grep -q 'R3-13' || { echo "FAIL: defect register heading does not cover R3-13"; bad=1; }
  for f in legal/DRAFTING-DEFECTS.md docs/legal-architecture.md legal/RISK-REGISTER.md legal/LEGAL-REVIEW-RC4-HISTORICAL.md; do
    grep -q 'R3-13' "$d/$f" || { echo "FAIL: R3-13 missing from $f"; bad=1; }
  done
  addr=$(grep -E '^\| DD-[0-9]+ \|' "$df" | grep -cE '\| ADDRESSED IN DRAFT')
  said=$(grep -oiE 'of the 14 RC2 defects, [0-9]+ are ADDRESSED' "$df" | grep -oE '[0-9]+ are' | grep -oE '[0-9]+')
  [ "$addr" = "$said" ] || { echo "FAIL: defect summary says $said addressed but the table has $addr"; bad=1; }
  grep -qE '^\| (DD|R3)-[0-9]+ \|.*\| RESOLVED' "$df" && { echo "FAIL: a defect is marked resolved without evidence handling"; bad=1; }
  for i in $(seq 0 16); do
    n=$(grep -cE "^\| D$i \|" "$ld"); [ "$n" = 1 ] || { echo "FAIL: D$i appears $n times in the decision table"; bad=1; }
  done
  for i in $(seq 1 16); do
    grep -qE "^### D$i: " "$ld" || { echo "FAIL: no decision record for D$i"; bad=1; }
  done
  dec=$(grep -E '^\| D[0-9]+ \|' "$ld" | grep -c '| DECIDED')
  [ "$dec" = 17 ] || { echo "FAIL: expected exactly 17 DECIDED (D0 to D16), found $dec"; bad=1; }
  for i in $(seq 1 13); do
    grep -E "^\| R3-$i \|" "$df" | grep -q 'CLOSED BY OWNER DECISION' || { echo "FAIL: R3-$i is not CLOSED BY OWNER DECISION"; bad=1; }
  done
  sc=$(grep -cE '^\| [0-9]+ \|' "$d/legal/SCENARIOS-RC3.md"); sn=$(grep -oE 'against [0-9]+ scenarios' "$d/legal/SCENARIOS-RC3.md" | grep -oE '[0-9]+')
  [ "$sc" = "$sn" ] || { echo "FAIL: scenario file says $sn but has $sc rows"; bad=1; }
  grep -q "($sc scenarios" "$d/README.md" || { echo "FAIL: README does not state $sc scenarios"; bad=1; }
  # scenario totals: clear and not clear counted from the table must match the Result line and the README
  sf="$d/legal/SCENARIOS-RC3.md"
  nc=$(awk -F'|' '/^\| [0-9]+ \|/{c=$9; gsub(/^ +| +$/,"",c); if (c ~ /^(No|Partly)/ || c ~ /No \(R3/) n++} END{print n+0}' "$sf"); cl=$((sc-nc))
  rl=$(grep -oE 'Marked clear: [0-9]+' "$sf" | grep -oE '[0-9]+'); rn=$(grep -oE 'Marked not clear or partly clear: [0-9]+' "$sf" | grep -oE '[0-9]+')
  [ "$rl" = "$cl" ] && [ "$rn" = "$nc" ] || { echo "FAIL: scenario Result line says $rl clear and $rn not clear but the table has $cl clear and $nc not clear"; bad=1; }
  grep -q "($sc scenarios; $cl clear, $nc not clear or partly clear)" "$d/README.md" || { echo "FAIL: README does not state $cl clear and $nc not clear or partly clear scenarios as the scenario table does"; bad=1; }
  rr="$d/legal/RELEASE-READINESS.md"
  for g in A B C D E F G H I J K L; do
    grep -qE "^\| $g \|" "$rr" || { echo "FAIL: gate $g missing from release readiness"; bad=1; }
  done
  p=$(grep -E '^\| [A-L] \|' "$rr" | grep -c '| PASS'); pa=$(grep -E '^\| [A-L] \|' "$rr" | grep -c '| PARTIAL'); fa=$(grep -E '^\| [A-L] \|' "$rr" | grep -c '| FAIL')
  grep -q "$p PASS, $pa PARTIAL" "$rr" && grep -q "$fa FAIL" "$rr" || { echo "FAIL: gate summary does not match table ($p PASS, $pa PARTIAL, $fa FAIL)"; bad=1; }
  # gate rows against the decision register and the legal review status
  lr=$(grep -cE '^\| D(1|2|12) \|' "$ld")
  gate_res() { grep -E "^\| $1 \|" "$rr" | awk -F'|' '{gsub(/^ +| +$/,"",$4); print $4}'; }
  if grep -q 'COMPLETED and PASSED' "$d/legal/LEGAL-REVIEW.md" 2>/dev/null; then
    [ "$(gate_res L)" = PASS ] || { echo "FAIL: gate L is $(gate_res L) but legal/LEGAL-REVIEW.md records the review as completed and passed"; bad=1; }
  else
    [ "$(gate_res L)" != PASS ] || { echo "FAIL: gate L is PASS but legal review is not recorded as completed"; bad=1; }
  fi
  if [ "$(gate_res I)" = PASS ]; then
    grep -q 'phonemsg-01M94C6MHWA78XZWJC9FQRGTK5' "$d/docs/release-integrity.md" || { echo "FAIL: gate I is PASS but docs/release-integrity.md does not record the owner's checksum-only decision (phonemsg-01M94C6MHWA78XZWJC9FQRGTK5)"; bad=1; }
  else
    echo "FAIL: gate I (release authentication) is $(gate_res I); expected PASS: the owner accepted checksum-only integrity (phonemsg-01M94C6MHWA78XZWJC9FQRGTK5)"; bad=1
  fi
  if [ "$lr" -gt 0 ]; then
    if grep -E '^\| 5 \|' "$d/legal/OWNER-DECISIONS-PENDING.md" | head -1 | grep -q 'SETTLED: completed'; then
      [ "$(gate_res C)" = PASS ] || { echo "FAIL: gate C is $(gate_res C) but Decision 5 records ownership evidence as completed"; bad=1; }
    else
      [ "$(gate_res C)" != PASS ] || { echo "FAIL: gate C is PASS but ownership evidence is not recorded as completed (Decision 5)"; bad=1; }
    fi
    if grep -E '^\| D12 \|' "$d/legal/LEGAL-DECISIONS.md" | grep -q 'clearance completed and publicly verified'; then
      [ "$(gate_res F)" = PASS ] || { echo "FAIL: gate F is $(gate_res F) but D12 records trademark clearance as completed"; bad=1; }
    else
      [ "$(gate_res F)" != PASS ] || { echo "FAIL: gate F is PASS but trademark clearance is not recorded as completed (D12)"; bad=1; }
    fi
  fi
  while IFS= read -r l; do
    gname=$(echo "$l" | awk -F'|' '{gsub(/ /,"",$2); print $2}')
    dep=$(echo "$l" | awk -F'|' '{print $8}')
    for id in $(echo "$dep" | grep -oE '\bD([0-9]|1[0-6])\b'); do
      grep -E "^\| $id \|" "$ld" | grep -q '| DECIDED' && { echo "FAIL: gate $gname lists $id as a blocking dependency but $id is DECIDED in the register"; bad=1; }
    done
    echo "$dep" | grep -qE 'R3-[0-9]+|DD-[0-9]+' && { echo "FAIL: gate $gname lists a closed or decided finding as a blocking dependency"; bad=1; }
  done < <(grep -E '^\| [A-L] \|' "$rr")
  for g in A B C D E F G H I J K L; do
    awk '/^## Current position by gate/{s=1;next} /^## /{s=0} s' "$rr" | grep -qE "^\| $g: " || { echo "FAIL: current position table has no row for gate $g"; bad=1; }
  done
  [ $bad = 0 ] && ok "registers: 14 DD, 13 R3 closed, D0 to D16 decided, scenario and gate counts agree, R3-13 present" || fail=1
}

cmd_pinned() {
  d=${1:?dir}; bad=0; p="$d/legal/CHECKSUMS.txt"
  [ -f "$p" ] || { echo "FAIL: legal/CHECKSUMS.txt missing"; fail=1; return; }
  while read -r sum path; do
    case "$sum" in \#*|"") continue;; esac
    [ -f "$d/$path" ] || { echo "FAIL: pinned file missing: $path"; bad=1; continue; }
    got=$(sha256sum "$d/$path" | cut -d' ' -f1)
    [ "$got" = "$sum" ] || { echo "FAIL: pinned checksum mismatch for $path"; bad=1; }
  done < "$p"
  r3=$(grep -E 'RC3 candidate LICENSE SHA-256' "$d/CHANGELOG.md" | grep -oE '[0-9a-f]{64}' | head -1)
  r2=$(grep -E '\(rc2, not a release' "$d/CHANGELOG.md" | grep -oE '[0-9a-f]{64}' | head -1)
  r4=$(grep -E 'RC4 candidate LICENSE SHA-256' "$d/CHANGELOG.md" | grep -oE '[0-9a-f]{64}' | head -1)
  grep -q "^$r3  rc3/LICENSE" "$p" || { echo "FAIL: CHANGELOG RC3 checksum differs from pinned record"; bad=1; }
  grep -q "^$r4  rc4/LICENSE" "$p" || { echo "FAIL: CHANGELOG RC4 checksum differs from pinned record"; bad=1; }
  r5=$(grep -E 'RC5 candidate LICENSE SHA-256' "$d/CHANGELOG.md" | grep -oE '[0-9a-f]{64}' | head -1)
  r10=$(grep -E 'NSAL 1\.0 LICENSE SHA-256' "$d/CHANGELOG.md" | grep -oE '[0-9a-f]{64}' | head -1)
  grep -q "^$r10  LICENSE" "$p" || { echo "FAIL: CHANGELOG NSAL 1.0 checksum differs from pinned record for LICENSE"; bad=1; }
  grep -q "^$r5  rc5/LICENSE" "$p" || { echo "FAIL: CHANGELOG RC5 checksum differs from pinned record for rc5/LICENSE"; bad=1; }
  grep -q "^$r2  versions/rc2/LICENSE" "$p" || { echo "FAIL: CHANGELOG RC2 checksum differs from pinned record"; bad=1; }
  [ $bad = 0 ] && ok "pinned checksums match the files and the CHANGELOG" || fail=1
}

cmd_workflow() {
  d=${1:?dir}; w="$d/.github/workflows/documentation-check.yml"; bad=0
  [ -f "$w" ] || { echo "FAIL: workflow missing"; fail=1; return; }
  grep -qE '^permissions:' "$w" && grep -qE '^  contents: read' "$w" || { echo "FAIL: workflow does not set read-only contents permission"; bad=1; }
  grep -qE 'continue-on-error|\|\| *true|set \+e|pull_request_target|write-all|: write' "$w" && { echo "FAIL: workflow suppresses failures or widens permissions"; bad=1; }
  while IFS= read -r l; do
    echo "$l" | grep -qE '@[0-9a-f]{40}( |$)' || { echo "FAIL: action not pinned to a full commit SHA: $l"; bad=1; }
  done < <(grep -E '^\s*-?\s*uses:' "$w")
  grep -q 'github.sha' "$w" || { echo "FAIL: workflow does not fetch the exact commit (github.sha)"; bad=1; }
  grep -qE 'github\.ref\b' "$w" && { echo "FAIL: workflow uses the mutable github.ref"; bad=1; }
  grep -qE 'test "\$\(git rev-parse HEAD\)" = "\$SHA"' "$w" || { echo "FAIL: workflow does not verify that HEAD equals the requested SHA"; bad=1; }
  grep -q 'nsal-check.sh all' "$w" || { echo "FAIL: workflow does not run nsal-check.sh all"; bad=1; }
  grep -q 'tests/run-tests.sh' "$w" || { echo "FAIL: workflow does not run tests/run-tests.sh"; bad=1; }
  grep -qE 'pull_request' "$w" || { echo "FAIL: workflow does not run on pull requests"; bad=1; }
  grep -q 'timeout-minutes' "$w" || { echo "FAIL: workflow has no timeout"; bad=1; }
  grep -qE '^\s+NSAL_ONLINE: "1"' "$w" || { echo "FAIL: workflow does not set NSAL_ONLINE=1, so CI would silently verify offline only"; bad=1; }
  grep -qE '^  actions: read' "$w" || { echo "FAIL: workflow lacks the read-only actions permission the live run and job lookup needs"; bad=1; }
  grep -q 'live GitHub state (run, job, commit) verified' "$w" || { echo "FAIL: workflow does not assert that the log reports live verification"; bad=1; }
  if python3 -c 'import yaml' 2>/dev/null; then
    python3 -c 'import sys,yaml; yaml.safe_load(open(sys.argv[1]))' "$w" 2>/dev/null || { echo "FAIL: workflow YAML does not parse"; bad=1; }
  else warn "PyYAML not available; YAML parse not checked"; fi
  [ $bad = 0 ] && ok "workflow: read-only, no suppressed failures, pinned actions, runs checks and tests" || fail=1
}

cmd_anchors() {
  d=${1:?dir}
  python3 - "$d" <<'PY' || fail=1
import os, re, sys
root = sys.argv[1]
def slug(h):
    h = re.sub(r'[`*_]', '', h.strip().lower())
    h = re.sub(r'[^\w\- ]', '', h)
    return h.replace(' ', '-')
cache = {}
def anchors(p):
    if p not in cache:
        a = set()
        if os.path.isfile(p):
            for line in open(p, encoding='utf-8'):
                m = re.match(r'#{1,6}\s+(.*)', line)
                if m: a.add(slug(m.group(1)))
        cache[p] = a
    return cache[p]
bad = 0
for dp, dn, fn in os.walk(root):
    dn[:] = [x for x in dn if x not in ('.git', 'tests')]
    for f in fn:
        if not f.endswith('.md'): continue
        p = os.path.join(dp, f)
        for m in re.finditer(r'\]\(([^)\s:]*)#([^)\s]+)\)', open(p, encoding='utf-8').read()):
            tgt, an = m.group(1), m.group(2)
            t = p if tgt == '' else os.path.normpath(os.path.join(dp, tgt))
            if t.endswith('.md') and an not in anchors(t):
                print('FAIL: %s: anchor #%s not found in %s' % (p, an, t)); bad = 1
sys.exit(bad)
PY
  [ $? = 0 ] && ok "markdown anchors resolve"
}

cmd_historical() {
  d=${1:?dir}; bad=0
  for f in legal/BASELINE-REPORT.md legal/GAP-ANALYSIS.md legal/SCENARIOS.md legal/SCENARIOS-v1.md legal/FULL-REPOSITORY-AUDIT.md decisions/0001-keep-rc2-license-text.md; do
    head -3 "$d/$f" | grep -qi 'historical' || { echo "FAIL: $f is not labelled historical"; bad=1; }
  done
  cmp -s "$d/SECURITY.md" "$d/.github/SECURITY.md" || { echo "FAIL: SECURITY.md and .github/SECURITY.md differ"; bad=1; }
  [ $bad = 0 ] && ok "historical documents labelled; duplicate SECURITY files match" || fail=1
}

cmd_consistency() {
  d=${1:?dir}; bad=0
  days=$(grep -E '^1\.13' -A2 "$d/LICENSE" | grep -oE 'up to [0-9]+ days' | grep -oE '[0-9]+' | head -1)
  [ -n "$days" ] || { echo "FAIL: cannot read the Evaluation period from LICENSE 1.13"; bad=1; days=30; }
  while IFS= read -r f; do
    case "$f" in */tests/*|*/.git/*|*/versions/*|*/CHANGELOG.md|*/legal/SCENARIOS-v1.md|*/legal/SCENARIOS.md|*/legal/RC2-TO-RC3.md|*/legal/GAP-ANALYSIS.md|*/legal/BASELINE-REPORT.md|*/tools/*) continue;; esac
    while IFS= read -r l; do
      n=$(echo "$l" | grep -oE '[0-9]+[ -]days?' | grep -oE '^[0-9]+' | head -1)
      echo "$l" | grep -qiE "$NEG|another|cure|notice|terminat|evaluat[a-z]* (period|total)? ?of $days" && continue
      [ -n "$n" ] && [ "$n" != "$days" ] && { echo "FAIL: $f: Evaluation period is $n days but LICENSE 1.13 says $days: $l"; bad=1; }
    done < <(grep -hiE '([0-9]+[ -]days?[^.|]{0,25}evaluat|evaluat[a-z]*[^.|]{0,40}[0-9]+[ -]days?)' "$f" 2>/dev/null)
    while IFS= read -r l; do
      echo "$l" | grep -qiE "$NEG|\\bif\\b|\\bonly\\b|myth|wrong|false" && continue
      echo "FAIL: $f: contradicts the commercial model (says all company use or all free activity decides): $l"; bad=1
    done < <(grep -hiE '(all|any|every) (company|corporate|business|for-profit) (use|deployment)s? (is|are) (free|permitted|allowed)|(every|any) free (activity|use|service) is Commercial Use' "$f" 2>/dev/null)
    while IFS= read -r l; do
      echo "$l" | grep -qiE "$NEG|does not|do not|never|\\bnot\\b|myth|wrong|false|incorrect|\\bno\\b" && continue
      echo "FAIL: $f: asserts that Nova owns adopters' software or projects: $l"; bad=1
    done < <(grep -hiE 'Nova( Inc\.?)? (owns|becomes the owner of|is the owner of) (every|all|any|your|the adopter|adopters|each)[^.|]{0,40}(project|software|code|work)' "$f" 2>/dev/null)
  done < <(find "$d" -type f \( -name '*.md' -o -name '*.txt' -o -name NOTICE \) -not -path '*/.git/*')
  yrs=$(grep -hE '^Copyright \(c\) [0-9]{4}' "$d/NOTICE" "$d/README.md" "$d/COPYRIGHT-AND-ATTRIBUTION.md" 2>/dev/null | grep -oE '[0-9]{4}(-[0-9]{4})?' | sort -u | wc -l)
  [ "$yrs" -le 1 ] || { echo "FAIL: copyright notices in NOTICE, README and COPYRIGHT-AND-ATTRIBUTION use different years"; bad=1; }
  holders=$(grep -hE '^Copyright \(c\) [0-9]{4}' "$d/NOTICE" "$d/README.md" "$d/COPYRIGHT-AND-ATTRIBUTION.md" 2>/dev/null | sed -E 's/^Copyright \(c\) [0-9-]+ //; s/ \(.*//' | sort -u | wc -l)
  [ "$holders" -le 1 ] || { echo "FAIL: copyright notices name different holders"; bad=1; }
  [ $bad = 0 ] && ok "consistency: Evaluation period, no contradictory commercial claims, copyright year and holder" || fail=1
}

cmd_canonical() {
  d=${1:?dir}; bad=0
  grep -qF 'Controlling text: [LICENSE](LICENSE) (NSAL 1.0, final).' "$d/README.md" || { echo "FAIL: README does not name the root LICENSE as the controlling text"; bad=1; }
  grep -qF 'The root LICENSE is the canonical source' "$d/README.md" || { echo "FAIL: README does not say the root LICENSE is the canonical source"; bad=1; }
  while IFS= read -r f; do
    case "$f" in */versions/*|*/CHANGELOG.md|*/tests/*|*/tools/*|*/legal/RC2-TO-RC3.md|*/decisions/*|*/.git/*) continue;; esac
    while IFS= read -r l; do
      echo "$l" | grep -qiE "$NEG|copy|mirror|preserved|identical|same as|compatib" && continue
      echo "FAIL: $f: rc3/LICENSE or rc4/LICENSE is described as the controlling or canonical text: $l"; bad=1
    done < <(grep -hiE '(controlling|canonical|authoritative|operative)[^.|]{0,60}rc[34]/LICENSE|rc[34]/LICENSE[^.|]{0,40}(is|as) the (controlling|canonical|authoritative|operative)' "$f" 2>/dev/null)
  done < <(find "$d" -type f \( -name '*.md' -o -name '*.txt' -o -name NOTICE \) -not -path '*/.git/*')
  grep -qE 'Take the text from `rc[345]/LICENSE`' "$d/ADOPTION.md" && { echo "FAIL: ADOPTION.md tells adopters to take the text from rc3/LICENSE instead of the root LICENSE"; bad=1; }
  grep -qE 'Take the text from the root `LICENSE`' "$d/ADOPTION.md" || { echo "FAIL: ADOPTION.md does not point adopters to the root LICENSE"; bad=1; }
  [ $bad = 0 ] && ok "canonical: README names root LICENSE as canonical; rc4/LICENSE is only a copy" || fail=1
}

cmd_staleci() {
  d=${1:?dir}; bad=0
  for f in README.md GOVERNANCE.md legal/FINAL-AUDIT-REPORT.md legal/FULL-REPOSITORY-AUDIT.md legal/RELEASE-READINESS.md legal/AUDIT-PACKAGE.md legal/LEGAL-REVIEW.md; do
    [ -f "$d/$f" ] || continue
    while IFS= read -r l; do
      echo "$l" | grep -qiE 'subsequently committed|historical' && continue
      echo "FAIL: $f: stale publication or CI wording (not committed, not pushed, not run in CI, local draft): $l"; bad=1
    done < <(grep -hiE 'not committed|not pushed|not been pushed|has not run in CI|have not run in CI|never run in CI|not run in CI|local working draft|is local until|no commit has been made|no CI\b' "$d/$f")
  done
  r="$d/legal/FINAL-AUDIT-REPORT.md"
  grep -q '^## Current verification' "$r" || { echo "FAIL: final audit report lacks the section Current verification"; bad=1; }
  grep -qE 'actions/runs/[0-9]{8,}' "$r" || { echo "FAIL: final audit report records no workflow run URL"; bad=1; }
  grep -qE '^## Earlier verification record \(historical' "$r" || { echo "FAIL: older verification record is not labelled historical"; bad=1; }
  grep -qE '^## Tests actually run \(historical' "$r" || { echo "FAIL: older test record is not labelled historical"; bad=1; }
  cur=$(awk '/^## Current verification/{s=1;next} /^## /{s=0} s' "$r")
  echo "$cur" | grep -qE '`[0-9a-f]{40}`' || { echo "FAIL: current verification records no full commit SHA"; bad=1; }
  echo "$cur" | grep -qE 'actions/runs/[0-9]{8,}' || { echo "FAIL: current verification records no workflow run URL"; bad=1; }
  echo "$cur" | grep -qE '[0-9]+ of [0-9]+' || { echo "FAIL: current verification records no test count"; bad=1; }
  echo "$cur" | grep -qi 'cannot record the CI' || { echo "FAIL: current verification does not say the report cannot record the CI of its own commit"; bad=1; }
  # The run recorded for main must sit on the same row as the recorded commit SHA (offline text check only).
  ciline=$(echo "$cur" | grep -E '^\| CI on main' | head -1)
  if true; then
    c0=$(echo "$cur" | grep -oE '`[0-9a-f]{40}`' | head -1 | tr -d '`')
    echo "$ciline" | grep -qE 'actions/runs/[0-9]{8,}' || { echo "FAIL: current verification has no 'CI on main' row with a run URL"; bad=1; }
    echo "$ciline" | grep -q "`echo "$c0" | cut -c1-7`" || { echo "FAIL: the recorded CI run on main does not name the recorded commit ${c0:0:7} on its row"; bad=1; }
    echo "$ciline" | grep -qiE 'success' || { echo "FAIL: the recorded CI run on main does not state its conclusion"; bad=1; }
    if [ "${NSAL_ONLINE:-0}" = 1 ] && command -v curl >/dev/null 2>&1; then
      rid=$(echo "$ciline" | grep -oE 'actions/runs/[0-9]+' | head -1 | grep -oE '[0-9]+$')
      if [ -n "${GITHUB_TOKEN:-}" ]; then
        hs=$(curl -s -H "Authorization: Bearer $GITHUB_TOKEN" -H "Accept: application/vnd.github+json" "https://api.github.com/repos/segz7448/NSAL/actions/runs/$rid" | python3 -c 'import sys,json;print(json.load(sys.stdin).get("head_sha",""))' 2>/dev/null)
      else
        hs=$(curl -s "https://api.github.com/repos/segz7448/NSAL/actions/runs/$rid" | python3 -c 'import sys,json;print(json.load(sys.stdin).get("head_sha",""))' 2>/dev/null)
      fi
      [ "$hs" = "$c0" ] || { echo "FAIL: GitHub says run $rid ran on ${hs:-unknown}, not on the recorded commit $c0"; bad=1; }
    else
      echo "note: run-to-commit binding checked from the report text only; set NSAL_ONLINE=1 to compare with the GitHub API (not checkable offline)"
    fi
  fi
  lsha=$(sha256sum "$d/LICENSE" | cut -d' ' -f1)
  echo "$cur" | grep -q "$lsha" || { echo "FAIL: current verification does not record the actual LICENSE SHA-256 $lsha"; bad=1; }
  csha=$(echo "$cur" | grep -oE '`[0-9a-f]{40}`' | head -1 | tr -d '`')
  if git -C "$d" rev-parse --git-dir >/dev/null 2>&1 && git -C "$d" cat-file -e "$csha^{commit}" 2>/dev/null; then
    git -C "$d" merge-base --is-ancestor "$csha" HEAD || { echo "FAIL: the verified main commit $csha is not an ancestor of HEAD"; bad=1; }
  fi
  [ $bad = 0 ] && ok "staleci: no stale commit, push or CI wording; current verification section matches the LICENSE checksum, old records labelled historical" || fail=1
}

cmd_inventory() {
  d=${1:?dir}; bad=0; a="$d/legal/FULL-REPOSITORY-AUDIT.md"
  [ -f "$a" ] || { echo "FAIL: legal/FULL-REPOSITORY-AUDIT.md missing"; fail=1; return; }
  ( cd "$d" && find . -type f -not -path './.git/*' | sed 's|^\./||' | sort ) > "${TMPDIR:-/tmp}/nsal-actual.$$"
  grep -oE '^\| `[^`]+` \|' "$a" | sed -E 's/^\| `//; s/` \|$//' | sort > "${TMPDIR:-/tmp}/nsal-listed.$$"
  dup=$(uniq -d "${TMPDIR:-/tmp}/nsal-listed.$$"); [ -z "$dup" ] || { echo "FAIL: audit inventory lists a path twice: $dup"; bad=1; }
  miss=$(comm -23 "${TMPDIR:-/tmp}/nsal-actual.$$" <(sort -u "${TMPDIR:-/tmp}/nsal-listed.$$")); [ -z "$miss" ] || { echo "FAIL: file missing from the audit inventory: $(echo $miss)"; bad=1; }
  ghost=$(comm -13 "${TMPDIR:-/tmp}/nsal-actual.$$" <(sort -u "${TMPDIR:-/tmp}/nsal-listed.$$")); [ -z "$ghost" ] || { echo "FAIL: audit inventory lists a path that does not exist: $(echo $ghost)"; bad=1; }
  n=$(wc -l < "${TMPDIR:-/tmp}/nsal-actual.$$" | tr -d ' ')
  said=$(grep -oE 'tracked in the repository at the commit this inventory describes: \*\*[0-9]+\*\*' "$a" | grep -oE '[0-9]+' | head -1)
  [ "$said" = "$n" ] || { echo "FAIL: audit says the current file count is ${said:-missing} but the repository has $n files"; bad=1; }
  rm -f "${TMPDIR:-/tmp}/nsal-actual.$$" "${TMPDIR:-/tmp}/nsal-listed.$$"
  h1=$(grep -oE '^## Tracked files at the starting commit \([0-9]+\)' "$a" | grep -oE '[0-9]+' | tail -1)
  h2=$(grep -oE '^## Files created by this pass \([0-9]+\)' "$a" | grep -oE '[0-9]+' | tail -1)
  r1=$(awk '/^## Tracked files at the starting commit/{s=1;next} /^## /{s=0} s&&/^\| `/' "$a" | wc -l | tr -d ' ')
  r2=$(awk '/^## Files created by this pass/{s=1;next} /^## /{s=0} s&&/^\| `/' "$a" | wc -l | tr -d ' ')
  [ "$h1" = "$r1" ] || { echo "FAIL: heading says $h1 starting files but the table has $r1"; bad=1; }
  [ "$h2" = "$r2" ] || { echo "FAIL: heading says $h2 created files but the table has $r2"; bad=1; }
  [ $bad = 0 ] && ok "inventory: every file listed once, none missing or invented, heading and current counts agree ($n files)" || fail=1
}

cmd_statusclaims() {
  d=${1:?dir}; bad=0; ld="$d/legal/LEGAL-DECISIONS.md"
  grep -E '^\| D12 \|' "$ld" | grep -q 'clearance completed and publicly verified' || { echo "FAIL: D12 row does not record trademark clearance as completed (trademarked; clearance completed and publicly verified)"; bad=1; }
  grep -E '^\| D12 \|' "$ld" | grep -qi 'no trademark search performed' && { echo "FAIL: D12 row says no trademark search was performed"; bad=1; }
  grep -E '^\| D12 \|' "$ld" | grep -q '| DECIDED (owner instruction' || { echo "FAIL: D12 is not DECIDED by owner instruction"; bad=1; }
  for i in $(seq 1 14); do
    sec=$(awk -v n="### D$i: " 'index($0,n)==1{s=1;next} /^### /{s=0} s' "$ld")
    echo "$sec" | grep -q 'Evidence required to close it' || { echo "FAIL: D$i has no 'Evidence required to close it' line"; bad=1; }
  done
  grep -q 'Trademarked; clearance completed and publicly verified' "$d/legal/TRADEMARK-RESEARCH.md" || { echo "FAIL: TRADEMARK-RESEARCH.md lacks the trademark status statement"; bad=1; }
  [ $bad = 0 ] && ok "statusclaims: D12 records the trademark status and is DECIDED by owner instruction; D1 to D14 each have closing evidence" || fail=1
}

cmd_stalestatus() {
  d=${1:?dir}; bad=0
  # Live documents may not call a decided or closed item open or pending. Historical records and the registers themselves are excluded.
  while IFS= read -r f; do
    rel=${f#"$d"/}
    case "$rel" in tests/*|tools/*|versions/*|decisions/*|CHANGELOG.md|legal/DRAFTING-DEFECTS.md|legal/LEGAL-DECISIONS.md|legal/BASELINE-REPORT.md|legal/GAP-ANALYSIS.md|legal/SCENARIOS.md|legal/SCENARIOS-v1.md|legal/FULL-REPOSITORY-AUDIT.md|legal/FINAL-AUDIT-REPORT.md|legal/RC2-TO-RC3.md) continue;; esac
    while IFS= read -r l; do
      echo "$l" | grep -qiE 'were open|was open|time of the|earlier pass|formerly|before the|used to' && continue
      echo "FAIL: $rel: a decided or closed item is called open or pending: $l" | cut -c1-260; bad=1
    done < <(grep -hE '(DD-8|DD-10|R3-[0-9]+|D([0-9]|1[0-6]))\b[^.|]{0,50}\b(is open|are open|still open|stays open|remains open|open owner decision|pending|undecided|not decided|still required|open[.;,]?$)|\b(open|pending|undecided|not decided)\b[^.|]{0,40}\b(DD-8|DD-10|R3-[0-9]+|D([0-9]|1[0-6]))\b|(13 R3 findings|D1 to D14|D0 to D16)[^.|]{0,40}\b(open|pending|still required|undecided)|[Gg]overning law[^.|]{0,60}\b(pending|undecided|not decided|open|required before)' "$f" 2>/dev/null)
  done < <(find "$d" -type f \( -name '*.md' -o -name '*.txt' -o -name NOTICE \) -not -path '*/.git/*')
  [ $bad = 0 ] && ok "stalestatus: no live document calls a decided or closed item open or pending" || fail=1
}

cmd_currentwording() {
  d=${1:?dir}; bad=0
  # Pre-decision wording must not stand as current in live documents. Historical records are excluded.
  while IFS= read -r f; do
    rel=${f#"$d"/}
    case "$rel" in tests/*|tools/*|versions/*|decisions/*|CHANGELOG.md|legal/BASELINE-REPORT.md|legal/GAP-ANALYSIS.md|legal/SCENARIOS.md|legal/SCENARIOS-v1.md|legal/FULL-REPOSITORY-AUDIT.md|legal/FINAL-AUDIT-REPORT.md|legal/RC2-TO-RC3.md) continue;; esac
    while IFS= read -r l; do
      echo "FAIL: $rel: pre-decision wording presented as current: $l" | cut -c1-260; bad=1
    done < <(grep -hE '[Tt]ext is silent|[Nn]o mechanism is selected|[Nn]o category has a decided status|[Cc]opier cannot tell|terms are unstated|[Pp]rovisional effect|Drafted as a proposal|nothing implemented|no file says which|counsel first\.|[Rr]ecommendation:\*\* a signed record kept privately, method chosen by the owner after counsel' "$f" 2>/dev/null)
  done < <(find "$d" -type f \( -name '*.md' -o -name '*.txt' -o -name NOTICE \) -not -path '*/.git/*')
  ld="$d/legal/LEGAL-DECISIONS.md"
  # decided rows must agree with the documents they changed
  if grep -E '^\| D9 \|' "$ld" | grep -q '| DECIDED'; then
    grep -qi 'donation' "$d/LICENSE" || { echo "FAIL: D9 is DECIDED but LICENSE has no donation paragraph"; bad=1; }
  fi
  if grep -E '^\| D14 \|' "$ld" | grep -q '| DECIDED'; then
    grep -q 'every file in this repository is Covered Software' "$d/NOTICE" || { echo "FAIL: D14 is DECIDED but NOTICE does not say every file is Covered Software"; bad=1; }
    sec=$(awk '/^### D14: /{s=1;next} /^### /{s=0} s' "$ld")
    echo "$sec" | grep -q '11.1' || { echo "FAIL: D14 record does not explain how the license text is treated under Section 11.1"; bad=1; }
  fi
  if grep -E '^\| D5 \|' "$ld" | grep -q '| DECIDED'; then
    sec=$(awk '/^### D5: /{s=1;next} /^### /{s=0} s' "$ld")
    echo "$sec" | grep -qi 'no mechanism is selected' && { echo "FAIL: D5 is DECIDED but its record says no mechanism is selected"; bad=1; }
  fi
  [ $bad = 0 ] && ok "currentwording: no pre-decision wording presented as current; decided rows agree with LICENSE, NOTICE and their records" || fail=1
}

cmd_template() {
  d=${1:?dir}; bad=0; f="$d/templates/commercial-agreement.txt"
  [ -f "$f" ] || { echo "FAIL: commercial agreement template missing (templates/commercial-agreement.txt)"; fail=1; return; }
  head -2 "$f" | grep -q 'DRAFT' && head -3 "$f" | grep -q 'NOT PART OF THE REVIEWED LICENSE TEXT' || { echo "FAIL: commercial agreement template is not marked a draft and not part of the reviewed license text"; bad=1; }
  for k in 'Authorized Representative' 'PATENT PERMISSION' 'NSAL 7.1' 'NSAL 3.2' 'NSAL 3.3' 'NSAL 3.4' 'NSAL 9.8' 'NSAL 12.3' 'unsigned draft is not a Commercial Agreement'; do
    grep -q "$k" "$f" || { echo "FAIL: commercial agreement template lacks '$k' (consistency with NSAL Sections 3, 7.1, 9.8 and 12.3)"; bad=1; }
  done
  grep -q 'Licensor or Contributor (cross-claims and counterclaims included)' "$f" || { echo "FAIL: commercial agreement template patent clause does not match NSAL 7.2 (Licensor or Contributor, cross-claims and counterclaims included)"; bad=1; }
  grep -q 'no arbitration applies' "$f" || { echo "FAIL: commercial agreement template does not state the Nova-owned courts and no-arbitration decision (D5)"; bad=1; }
  grep -q 'Delaware' "$f" || { echo "FAIL: commercial agreement template does not state the Nova-owned Delaware decision (D3, D4)"; bad=1; }
  grep -q "$NOVA_CONTACT" "$f" && { echo "FAIL: commercial agreement template names the Nova contact"; bad=1; }
  grep -qiE 'has been (legally )?reviewed|legally approved|approved by counsel' "$f" && { echo "FAIL: commercial agreement template claims legal review or approval"; bad=1; }
  [ $bad = 0 ] && ok "template: commercial agreement template is a marked draft and covers Sections 3.2 to 3.4, 7.1 patent permission, 9.8 and 12.3" || fail=1
}

cmd_review3() {
  d=${1:?dir}; bad=0
  grep -q 'D0 to D16' "$d/README.md" || { echo "FAIL: README.md does not refer to decisions D0 to D16"; bad=1; }
  grep -q 'D0 to D16' "$d/legal/AUDIT-PACKAGE.md" || { echo "FAIL: legal/AUDIT-PACKAGE.md does not refer to decisions D0 to D16"; bad=1; }
  grep -q 'versions/rc2/LICENSE' "$d/legal/LEGAL-DECISIONS.md" && grep -q 'RC2 .*Section 12' "$d/legal/LEGAL-DECISIONS.md" || { echo "FAIL: D14 does not distinguish RC3 Section 11.1 from RC2 Section 12"; bad=1; }
  grep -q 'RC2 Section 12\|its own Section 12' "$d/NOTICE" || { echo "FAIL: NOTICE does not distinguish the RC2 text (its own Section 12) from RC3 Section 11.1"; bad=1; }
  vr_args=("$d"); [ "${NSAL_ONLINE:-}" = 1 ] && vr_args+=(--online); [ -n "${NSAL_API_FIXTURE_DIR:-}" ] && vr_args+=(--fixtures "$NSAL_API_FIXTURE_DIR")
  if command -v python3 >/dev/null 2>&1; then
    vr_out=$(python3 "$(dirname "${BASH_SOURCE[0]}")/nsal-verify-record.py" "${vr_args[@]}" 2>&1) || bad=1
    echo "$vr_out" | grep -v '^ok:' || true
    VR_NOTE=$(echo "$vr_out" | grep '^ok:' || true)
  else echo "FAIL: python3 is required for the verification-record validator"; bad=1; fi
  sec14=$(awk '/^### D14: /{s=1;next} /^### /{s=0} s' "$d/legal/LEGAL-DECISIONS.md")
  echo "$sec14" | grep -q 'Operative today:\*\* NSAL 1.0' || { echo "FAIL: D14 does not state that NSAL 1.0 is operative today"; bad=1; }
  echo "$sec14" | grep -q 'What the RC3 decision originally stated' || { echo "FAIL: D14 does not preserve what the RC3 decision originally stated"; bad=1; }
  echo "$sec14" | grep -qE 'the root `LICENSE` is the NSAL RC3 text' && { echo "FAIL: D14 presents the RC3 text as the root LICENSE"; bad=1; }
  grep -q 'against the RC5 candidate' "$d/legal/RELEASE-READINESS.md" || { echo "FAIL: legal/RELEASE-READINESS.md does not identify the RC5 candidate"; bad=1; }
  grep -qE 'assessed against the RC3 candidate|Gate summary for RC3' "$d/legal/RELEASE-READINESS.md" && { echo "FAIL: legal/RELEASE-READINESS.md still assesses the RC3 candidate as current"; bad=1; }
  pd="$d/legal/OWNER-DECISIONS-PENDING.md"
  for i in 1 2; do grep -q "^| $i |.*\(PENDING OWNER DECISION\|BLOCKED\)" "$pd" 2>/dev/null || { echo "FAIL: legal/OWNER-DECISIONS-PENDING.md does not list Decision $i as PENDING OWNER DECISION or BLOCKED"; bad=1; }; done
  grep -E '^\| 3 \|' "$pd" | grep -q 'ANSWERED 2026-12-05' || { echo "FAIL: legal/OWNER-DECISIONS-PENDING.md does not record Decision 3 as answered"; bad=1; }
  grep -E '^\| 8 \|' "$pd" | grep -q 'phonemsg-01M94BX0CMBJYA99ZSQX75831Y' || { echo "FAIL: legal/OWNER-DECISIONS-PENDING.md does not record Decision 8 as answered with the owner's release authorization"; bad=1; }
  grep -q '^| 5 |.*SETTLED: completed' "$pd" 2>/dev/null || { echo "FAIL: legal/OWNER-DECISIONS-PENDING.md does not record Decision 5 (ownership evidence) as completed"; bad=1; }
  grep -q '^| 6 |.*clearance completed and publicly verified' "$pd" 2>/dev/null || { echo "FAIL: legal/OWNER-DECISIONS-PENDING.md does not record Decision 6 (trademark clearance) as completed"; bad=1; }
  grep -q 'Caleb Williams' "$d/legal/LEGAL-REVIEW.md" && grep -q 'APEX' "$d/legal/LEGAL-REVIEW.md" || { echo "FAIL: legal/LEGAL-REVIEW.md does not record the reviewer"; bad=1; }
  grep -q 'Release authentication procedure' "$d/docs/release-integrity.md" && grep -q 'NOT executed' "$d/docs/release-integrity.md" || { echo "FAIL: docs/release-integrity.md lacks the release authentication procedure marked NOT executed"; bad=1; }
  grep -qiE '(has|have) been signed|(a|the) release (was|has been) signed|signing key (was|has been) (created|generated)' "$d/docs/release-integrity.md" && { echo "FAIL: docs/release-integrity.md claims a signature or key exists"; bad=1; }
  grep -q 'Decision 3' "$d/docs/cla-acceptance-process.md" || { echo "FAIL: docs/cla-acceptance-process.md does not record Decision 3"; bad=1; }
  grep -q 'nsal-docs-sync' "$d/GOVERNANCE.md" || { echo "FAIL: GOVERNANCE.md branch inventory omits nsal-docs-sync"; bad=1; }
  grep -q 'required check `check`' "$d/GOVERNANCE.md" || { echo "FAIL: GOVERNANCE.md does not record the required status check"; bad=1; }
  [ $bad = 0 ] && ok "review3: decision range, D14 RC2 versus RC3, branch inventory, required check recorded; ${VR_NOTE:-verification record checked}" || fail=1
}

cmd_support() {
  d=${1:?dir}; bad=0; f="$d/legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md"
  [ -f "$f" ] || { echo "FAIL: legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md is missing"; fail=1; return; }
  # 14 numbered sections, each exactly once, in order
  nums=$(grep -oE '^## [0-9]+\. ' "$f" | grep -oE '[0-9]+' | tr '\n' ' ')
  [ "$nums" = "1 2 3 4 5 6 7 8 9 10 11 12 13 14 " ] || { echo "FAIL: support framework sections are '$nums', expected 1 to 14 once each in order"; bad=1; }
  head -3 "$f" | grep -qi 'not part of the license' || { echo "FAIL: support framework does not say it is not part of the license"; bad=1; }
  grep -qi 'creates no obligation under NSAL' "$f" || { echo "FAIL: support framework does not say it creates no obligation under NSAL"; bad=1; }
  for k in 'Preserve original copyright notice' 'Preserve license text or notice' 'Credit the original project owner' 'Identify modified files or versions' 'Preserve attribution in forks' 'Redistribution conditions' 'Additional notices'; do
    grep -q "^| $k |" "$f" || { echo "FAIL: support framework attribution table lacks the row '$k'"; bad=1; }
  done
  grep -q '^| Attribution issue | NASL actual requirement | NSAL actual requirement | Documentation action |$' "$f" || { echo "FAIL: support framework attribution table header is not the required four columns"; bad=1; }
  grep -qE 'commit `[0-9a-f]{40}`' "$f" || { echo "FAIL: support framework does not pin the NASL text it was read from to a full commit SHA"; bad=1; }
  for k in 'A. Original repository' 'B. A developer forks it' 'C. A modified version is redistributed' 'D. Alleged removal of required notices' 'E. False ownership claim'; do
    grep -q "\*\*$k" "$f" || { echo "FAIL: support framework lacks the example '$k'"; bad=1; }
  done
  # each NSAL section the table cites must exist in the license text
  for s in '4.1' '4.4' '4.5' '5.4' '9.1' '11.4' '11.6'; do
    grep -qE "^$(echo "$s" | sed 's/\./\\./g') " "$d/LICENSE" || { echo "FAIL: framework cites NSAL $s but LICENSE has no such clause"; bad=1; }
  done
  # no invented authority, promises or contact details
  grep -qE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[a-z]{2,}' "$f" && { echo "FAIL: support framework contains an email address (no contact may be published without the owner)"; bad=1; }
  grep -qE 'within [0-9]+ (business |working )?(days|hours)|service level agreement of|SLA of' "$f" && { echo "FAIL: support framework states a response deadline or service level"; bad=1; }
  while IFS= read -r l; do
    echo "$l" | grep -qiE 'not|no |never|does not|without|cannot|neither|nor |unless|or |gap|propos|recommend|may ' && continue
    echo "FAIL: support framework promises representation or enforcement: $l" | cut -c1-240; bad=1
  done < <(grep -iE 'nova (will|shall) (represent|enforce|sue|investigate|pay|provide a lawyer)|nova is (your|the owner.s) (lawyer|attorney|counsel)|attorney-client relationship (exists|is created)' "$f")
  grep -q '"License question" template' "$f" && grep -qi 'private vulnerability reporting' "$f" && grep -q 'Commercial authorization for Nova-owned projects' "$f" || { echo "FAIL: support framework lawyer procedure does not name the existing routes (License question issue template, README contact, private vulnerability reporting)"; bad=1; }
  grep -qiE 'operational gap|owner approval|for approval' "$f" && { echo "FAIL: support framework frames the lawyer procedure as a gap or an owner decision"; bad=1; }
  for k in 'Step 1\.' 'Step 2\.' 'Step 3\.' 'Step 4\.' 'Step 5\.' 'Step 6\.' 'Step 7\.'; do grep -qE "\*\*$k" "$f" || { echo "FAIL: support framework lawyer procedure lacks $k"; bad=1; }; done
  grep -qi 'not legal advice' "$f" || { echo "FAIL: support framework does not say it is not legal advice"; bad=1; }
  grep -q 'legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md' "$d/README.md" || { echo "FAIL: README.md does not link the support framework"; bad=1; }
  # the framework must not say a duty exists that LICENSE does not contain: the logo duty is described as a term the license contains
  grep -q 'already contain' "$f" || { echo "FAIL: framework does not describe the logo display as a term the license already contains"; bad=1; }
  grep -q "JERRY'S ORIGINAL CODE" "$f" && grep -q 'Original project owner' "$f" && grep -q 'Applicable license terms' "$f" && grep -q 'ALEX FORKS IT' "$f" || { echo "FAIL: support framework does not contain the required Jerry illustration"; bad=1; }
  grep -q 'is not automatically a criminal offence' "$f" || { echo "FAIL: support framework does not say an alleged violation is not automatically a criminal offence"; bad=1; }
  grep -q 'Subject: Official Nova License Documentation Request' "$f" && grep -q 'does not$' "$f" || { echo "FAIL: support framework lacks the example documentation request"; bad=1; }
  grep -q 'Original author: Jerry' "$f" && grep -q 'This fork contains modifications made by Alex.' "$f" || { echo "FAIL: support framework lacks the example attribution notice"; bad=1; }
  grep -q 'announces that Alex created the original project' "$f" && grep -q "does not claim Jerry's original work as Alex's own" "$f" || { echo "FAIL: support framework lacks the incorrect and correct false ownership example"; bad=1; }
  grep -q 'OWNER-DECISIONS-PENDING.md' "$f" || { echo "FAIL: support framework does not link the pending owner decisions"; bad=1; }
  grep -qiE 'nova (will|shall|always) (provide|assign|supply) (you |the owner )?(a |with a )?(lawyer|attorney|legal team)|every (adopter|license adopter) (gets|receives) a lawyer' "$f" && { echo "FAIL: support framework implies Nova supplies lawyers"; bad=1; }
  [ $bad = 0 ] && ok "support: framework has 14 sections, the attribution table, examples A to E, no invented contact or promise, and links from README" || fail=1
}

cmd_brand() {
  d=${1:?dir}; bad=0
  svg="$d/assets/nova-inc-logo.svg"
  url='https://raw.githubusercontent.com/segz7448/NSAL/main/assets/nova-inc-logo.svg'
  if [ ! -f "$svg" ]; then echo "FAIL: assets/nova-inc-logo.svg missing"; fail=1; return; fi
  python3 -c 'import xml.etree.ElementTree as ET, sys; ET.parse(sys.argv[1])' "$svg" >/dev/null 2>&1 || { echo "FAIL: assets/nova-inc-logo.svg is not well-formed XML"; bad=1; }
  grep -q '<svg' "$svg" || { echo "FAIL: assets/nova-inc-logo.svg has no svg root element"; bad=1; }
  grep -q 'NOVA INC.' "$svg" || { echo "FAIL: the logo does not name NOVA INC."; bad=1; }
  grep -q '@keyframes' "$svg" || { echo "FAIL: the logo has no animation (@keyframes missing)"; bad=1; }
  grep -qiE 'registered trademark|®|™' "$svg" && { echo "FAIL: the logo claims trademark registration"; bad=1; }
  for f in LICENSE rc4/LICENSE rc3/LICENSE versions/rc2/LICENSE; do
    grep -q '<svg' "$d/$f" && { echo "FAIL: $f contains SVG markup"; bad=1; }
  done
  r="$d/README.md"
  n=$(grep -cF "$url" "$r")
  [ "$n" -ge 2 ] || { echo "FAIL: README.md references the logo $n times, expected under the main title and under ## License"; bad=1; }
  uline=$(grep -nF "$url" "$r" | head -1 | cut -d: -f1)
  hline=$(grep -n '^## ' "$r" | head -1 | cut -d: -f1)
  if [ -z "$uline" ] || [ -z "$hline" ] || [ "$uline" -ge "$hline" ]; then
    echo "FAIL: README.md does not show the logo under the main title, before the first section"; bad=1
  fi
  grep -q '^## License$' "$r" || { echo "FAIL: README.md has no ## License section"; bad=1; }
  first=$(awk '/^## License$/{s=1;next} /^## /{s=0} s&&NF{print;exit}' "$r")
  echo "$first" | grep -qF "$url" || { echo "FAIL: the logo is not the first content under the README ## License heading"; bad=1; }
  for f in ADOPTION.md docs/adoption-standard.md; do
    grep -qF "$url" "$d/$f" || { echo "FAIL: $f lacks the copyable branding snippet"; bad=1; }
  done
  # required-logo condition (RC4 Sections 11.4 to 11.6, D16)
  for f in LICENSE rc5/LICENSE rc4/LICENSE; do
    for need in '11.4 REQUIRED LOGO' 'MUST show' 'alt text: NOVA INC. (animated logo)' 'nova-inc-logo.svg' 'MUST NOT remove, alter' 'NSAL-CREDITS.md' 'Logo Party' 'about, credits' 'material breach under Section 9.1' 'Section 9.3 applies' 'no right in' 'is not registered or cleared\|registered or cleared' '11.4 requires'; do
      grep -q -- "$need" "$d/$f" 2>/dev/null || { echo "FAIL: $f lacks required-logo wording: $need"; bad=1; }
    done
    grep -qF "$url" "$d/$f" || { echo "FAIL: $f does not give the logo source URL"; bad=1; }
    grep -qE 'breach of Section 2, 4, 5.4, 8 or 11.4' "$d/$f" || { echo "FAIL: $f Section 9.1 does not name Section 11.4"; bad=1; }
  done
  for f in ADOPTION.md docs/adoption-standard.md README.md FAQ.md TRADEMARK-POLICY.md COMPLIANCE-GUIDE.md; do
    [ -f "$d/$f" ] || continue
    grep -iE 'logo' "$d/$f" | grep -iE '\boptional\b|not a condition of the license|\bmay show\b' | grep -viE 'not optional|is not an optional' | grep -q . && { echo "FAIL: $f calls the logo optional or not a condition"; bad=1; }
  done
  grep -qiE 'Required: show and keep the NOVA INC. logo' "$d/ADOPTION.md" || { echo "FAIL: ADOPTION.md does not say the logo is required"; bad=1; }
  grep -qE '^## Brand identity \(required\)' "$d/docs/adoption-standard.md" || { echo "FAIL: docs/adoption-standard.md does not say the brand identity is required"; bad=1; }
  for f in NSAL-CREDITS.md templates/NSAL-CREDITS.md templates/adoption-notice.txt templates/copyright-notice.txt templates/readme-license-section.md examples/independent-adoption/README.md; do
    grep -qF "$url" "$d/$f" 2>/dev/null || { echo "FAIL: $f does not carry the required logo"; bad=1; }
  done
  if [ -x "$d/tools/nsal-logo.sh" ] || [ -f "$d/tools/nsal-logo.sh" ]; then
    t=$(mktemp -d)
    printf '# Demo\n\n## License\n\nLicensed under the Nova Source Available License (NSAL) version 1.0.\n' > "$t/README.md"
    if bash "$d/tools/nsal-logo.sh" check "$t" >/dev/null 2>&1; then echo "FAIL: nsal-logo.sh check passes a README without the logo"; bad=1; fi
    bash "$d/tools/nsal-logo.sh" insert "$t/README.md" >/dev/null 2>&1
    bash "$d/tools/nsal-logo.sh" check "$t" >/dev/null 2>&1 || { echo "FAIL: nsal-logo.sh insert does not produce a README that its own check accepts"; bad=1; }
    bash "$d/tools/nsal-logo.sh" insert "$t/README.md" >/dev/null 2>&1
    [ "$(grep -cF "$url" "$t/README.md")" = 1 ] || { echo "FAIL: nsal-logo.sh insert is not idempotent"; bad=1; }
    [ -f "$t/NSAL-CREDITS.md" ] || { echo "FAIL: nsal-logo.sh insert does not create NSAL-CREDITS.md"; bad=1; }
    rm -f "$t/NSAL-CREDITS.md"
    bash "$d/tools/nsal-logo.sh" check "$t" >/dev/null 2>&1 && { echo "FAIL: nsal-logo.sh check passes without NSAL-CREDITS.md"; bad=1; }
    bash "$d/tools/nsal-logo.sh" insert "$t/README.md" >/dev/null 2>&1
    printf '<html>Nova Source Available License</html>\n' > "$t/about.html"
    bash "$d/tools/nsal-logo.sh" check "$t" >/dev/null 2>&1 && { echo "FAIL: nsal-logo.sh check passes an HTML page that names NSAL without the logo"; bad=1; }
    for k in html markdown text; do bash "$d/tools/nsal-logo.sh" snippet $k | grep -qF "$url" || { echo "FAIL: nsal-logo.sh snippet $k lacks the logo"; bad=1; }; done
    rm -rf "$t"
  else echo "FAIL: tools/nsal-logo.sh missing"; bad=1; fi
  [ $bad = 0 ] && ok "brand: logo asset well-formed and animated, README placements, required-logo clause in LICENSE, rc5/LICENSE and rc4/LICENSE, required wording in docs, templates carry the logo, insert and check tool works, no registration claims" || fail=1
}
cmd_occurrence() {
  d=${1:?dir}
  if out=$(python3 "$(dirname "${BASH_SOURCE[0]}")/occurrence-register.py" verify "$d" 2>&1); then ok "occurrence: ${out#ok: }"; else echo "$out"; fail=1; fi
}
cmd_releasestatus() {
  d=${1:?dir}; bad=0
  # Current governance and readiness documents may not say no tag or no release exists unless the line is marked historical.
  for rel in GOVERNANCE.md README.md legal/RELEASE-READINESS.md docs/release-artifacts.md docs/release-integrity.md docs/contributor-rights.md; do
    f="$d/$rel"; [ -f "$f" ] || continue
    while IFS= read -r l; do
      echo "$l" | grep -qiE 'histor|superseded|before the release|pre-release|at the time|was true|were true|earlier|no release workflow|no tag or release may|creates no tag' && continue
      echo "FAIL: $rel: says no tag or release exists although nsal-1.0 is published: $l" | cut -c1-260; bad=1
    done < <(grep -hiE '(\bno tags?( or no| or|,| and) *(no )?releases?\b|\bno release or tag\b|\bno tags? exist|\b0 tags\b|\bno release exists)' "$f" 2>/dev/null)
  done
  [ $bad = 0 ] && ok "releasestatus: no current governance or readiness document says no tag or release exists" || fail=1
}
cmd_ownership() {
  d=${1:?dir}; bad=0; oe="$d/legal/OWNERSHIP-EVIDENCE.md"; reg="$d/legal/VERIFICATION-EVIDENCE-REGISTER.md"; rr="$d/legal/RECTIFICATION-REPORT.md"
  for f in "$oe" "$reg" "$rr"; do [ -f "$f" ] || { echo "FAIL: ownership status record missing: ${f#"$d"/}"; bad=1; }; done
  if [ -f "$oe" ]; then
    grep -q 'ownership verification, copyright ownership verification, public verification, independent verification, legal approval, trademark clearance and publisher and licensing authority verification are COMPLETED' "$oe" || { echo "FAIL: OWNERSHIP-EVIDENCE.md does not record the ownership verification as COMPLETED"; bad=1; }
    grep -qE 'NOT SUPPLIED|No evidence below has been supplied|Rows stay open' "$oe" && { echo "FAIL: OWNERSHIP-EVIDENCE.md presents completed ownership evidence as outstanding (NOT SUPPLIED or rows stay open)"; bad=1; }
    grep -qE '\| (Not verified|Unverified) *\|' "$oe" && { echo "FAIL: OWNERSHIP-EVIDENCE.md marks a current row Not verified or Unverified"; bad=1; }
  fi
  if [ -f "$reg" ]; then
    for h in 'Verification ID' 'Subject' 'Status' 'Verification type' 'Evidence reference' 'Verification date' 'Verifier' 'Scope' 'Related documents' 'Confidentiality' 'Notes'; do
      grep -q "| $h |" "$reg" || grep -q "| $h$" "$reg" || { echo "FAIL: verification register lacks the column $h"; bad=1; }
    done
    n=$(grep -cE '^\| VER-NSAL-[0-9]{3} \|' "$reg"); [ "$n" -ge 8 ] || { echo "FAIL: verification register has $n rows, expected at least 8"; bad=1; }
    dupid=$(grep -oE '^\| VER-NSAL-[0-9]{3}' "$reg" | sort | uniq -d); [ -z "$dupid" ] || { echo "FAIL: verification register repeats an ID: $dupid"; bad=1; }
    while IFS= read -r l; do
      echo "$l" | grep -qE '\| (COMPLETED|VERIFIED)' || { echo "FAIL: verification register row is not COMPLETED or VERIFIED: $(echo "$l" | cut -c1-60)"; bad=1; }
      echo "$l" | grep -qiE '\| *(pending|unverified|not verified|failed|open) *\|' && { echo "FAIL: verification register row carries a contradictory status: $(echo "$l" | cut -c1-60)"; bad=1; }
    done < <(grep -E '^\| VER-NSAL-[0-9]{3} \|' "$reg")
    grep -qiE 'registration (number|no\.?) *[:#]? *[0-9]{4,}|bar (number|no\.?) *[:#]? *[0-9]{3,}' "$reg" && { echo "FAIL: verification register states a registration or bar number the record does not support"; bad=1; }
  fi
  grep -q 'Official website: https://license.novamail.store' "$d/README.md" || { echo "FAIL: README lacks the official website line"; bad=1; }
  grep -q 'VERIFICATION-EVIDENCE-REGISTER.md' "$d/README.md" || { echo "FAIL: README does not link the verification evidence register"; bad=1; }
  grep -q 'transfers no ownership' "$d/README.md" || { echo "FAIL: README does not say adopting NSAL transfers no ownership"; bad=1; }
  grep -qE 'Not verified|NOT SUPPLIED' "$d/NOTICE" "$d/COPYRIGHT-AND-ATTRIBUTION.md" 2>/dev/null && { echo "FAIL: NOTICE or COPYRIGHT-AND-ATTRIBUTION presents ownership as unverified"; bad=1; }
  grep -qE 'NASL (License|text) (is|are) (part of|merged)|contrary to NSAL' "$d/NOTICE" 2>/dev/null && { echo "FAIL: NOTICE mixes NASL terms into NSAL"; bad=1; }
  [ $bad = 0 ] && ok "ownership: verification statuses are consistent (ownership record COMPLETED, register complete with no contradictory row, no invented registration number, README names the website and says adopting transfers no ownership)" || fail=1
}

cmd_all() {
  d=${1:?dir}
  cmd_required "$d"; cmd_links "$d"; cmd_dupes "$d"; cmd_stale "$d"; cmd_contact_scope "$d"
  cmd_grants "$d/rc3/LICENSE"; cmd_grants "$d/rc4/LICENSE"; cmd_grants "$d/rc5/LICENSE"; cmd_grants "$d/LICENSE"; cmd_records "$d"; cmd_pinned "$d"
  cmd_identity "$d"; cmd_claims "$d"; cmd_obsolete "$d"; cmd_cla "$d"; cmd_registers "$d"; cmd_workflow "$d"; cmd_anchors "$d"; cmd_historical "$d"; cmd_consistency "$d"; cmd_canonical "$d"; cmd_staleci "$d"; cmd_inventory "$d"; cmd_statusclaims "$d"; cmd_stalestatus "$d"; cmd_currentwording "$d"; cmd_template "$d"; cmd_review3 "$d"; cmd_support "$d"; cmd_brand "$d"; cmd_ownership "$d"; cmd_releasestatus "$d"; cmd_occurrence "$d"
  cmd_version "$d"
  head -3 "$d/rc3/LICENSE" | grep -q 'RC3' || err "rc3/LICENSE does not say RC3"
  head -3 "$d/rc4/LICENSE" | grep -q 'RC4' || err "rc4/LICENSE does not say RC4"
  head -3 "$d/rc5/LICENSE" | grep -q 'RC5' || err "rc5/LICENSE does not say RC5"
  head -3 "$d/LICENSE" | grep -qiE 'RC[0-9]|candidate' && err "root LICENSE still says it is a candidate"
  cmp -s "$d/LICENSE" "$d/rc5/LICENSE" && err "root LICENSE is identical to rc5/LICENSE, so it was not moved to Version 1.0"
}

case "${1:-}" in
  notice) cmd_notice "${2:-}";;
  version) cmd_version "${2:-}";;
  links) cmd_links "${2:-}";;
  dupes) cmd_dupes "${2:-}";;
  checksum) cmd_checksum "${2:-}" "${3:-}";;
  obsolete) cmd_obsolete "${2:-}";;
  required) cmd_required "${2:-}";;
  stale) cmd_stale "${2:-}";;
  contact-scope) cmd_contact_scope "${2:-}";;
  grants) cmd_grants "${2:-}";;
  records) cmd_records "${2:-}";;
  identity) cmd_identity "${2:-}";;
  claims) cmd_claims "${2:-}";;
  cla) cmd_cla "${2:-}";;
  registers) cmd_registers "${2:-}";;
  pinned) cmd_pinned "${2:-}";;
  workflow) cmd_workflow "${2:-}";;
  anchors) cmd_anchors "${2:-}";;
  historical) cmd_historical "${2:-}";;
  consistency) cmd_consistency "${2:-}";;
  canonical) cmd_canonical "${2:-}";;
  staleci) cmd_staleci "${2:-}";;
  inventory) cmd_inventory "${2:-}";;
  statusclaims) cmd_statusclaims "${2:-}";;
  stalestatus) cmd_stalestatus "${2:-}";;
  releasestatus) cmd_releasestatus "${2:-}";;
  occurrence) cmd_occurrence "${2:-}";;
  currentwording) cmd_currentwording "${2:-}";;
  template) cmd_template "${2:-}";;
  review3) cmd_review3 "${2:-.}";;
  support) cmd_support "${2:-}";;
  brand) cmd_brand "${2:-}";;
  ownership) cmd_ownership "${2:-}";;
  all) cmd_all "${2:-.}";;
  *) sed -n '2,/^# Exit status/p' "$0"; exit 2;;
esac
exit $fail
