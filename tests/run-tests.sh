#!/usr/bin/env bash
# Deterministic fixtures for tools/nsal-check.sh and tools/cla-record-check.py.
# Every failing fixture must fail with the intended message, not just a nonzero status.
# Each fixture is built in a throwaway copy; the repository itself is never modified.
# Usage: bash tests/run-tests.sh [repo-dir]    (default: the repository containing this script)
set -u
repo=${1:-$(cd "$(dirname "$0")/.." && pwd)}
chk="bash $repo/tools/nsal-check.sh"
clachk="python3 $repo/tools/cla-record-check.py"
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
pass=0; failn=0
CURSHA=$(grep -E '^\| Main head verified' "$repo/legal/FINAL-AUDIT-REPORT.md" | grep -oE '[0-9a-f]{40}' | head -1); CURSH=${CURSHA:0:7}
expect() { # name expected-status command...
  name=$1; want=$2; shift 2
  out=$("$@" 2>&1); got=$?
  if [ "$got" = "$want" ]; then pass=$((pass+1)); echo "PASS: $name"; else failn=$((failn+1)); echo "TESTFAIL: $name (want $want got $got)"; echo "$out" | sed 's/^/    /'; fi
}
expect_msg() { # name regex command...: must exit 1 AND print the regex
  name=$1; pat=$2; shift 2
  out=$("$@" 2>&1); got=$?
  if [ "$got" = 1 ] && echo "$out" | grep -qE -- "$pat"; then pass=$((pass+1)); echo "PASS: $name"
  else failn=$((failn+1)); echo "TESTFAIL: $name (want exit 1 and message /$pat/, got exit $got)"; echo "$out" | sed 's/^/    /'; fi
}
mk() { # name: a fresh good adopter project
  d="$tmp/$1"; mkdir -p "$d"; cp "$repo/rc4/LICENSE" "$d/LICENSE"
  printf 'Copyright (c) 2026 Alex Rivera\nLicensed under the Nova Source Available License (NSAL) version 1.0.\nCommercial licensing contact: alex@example.com\n' > "$d/NOTICE"
  printf '# Demo\nLicensed under NSAL version 1.0.\n' > "$d/README.md"
  echo "$d"
}
rc() { # name: a fresh copy of the real repository
  d="$tmp/repo-$1"; mkdir -p "$d"; cp -r "$repo/." "$d/"; rm -rf "$d/.git"; echo "$d"
}
# ---- passing adopter fixtures
g=$(mk good);                                       expect "good adopter notice" 0 $chk notice "$g"
g2=$(mk good-nova); printf 'Copyright (c) 2026 Nova Inc.\nCommercial licensing contact: osh@novamail.store\n' > "$g2/NOTICE"; expect "Nova-owned project may use Nova contact" 0 $chk notice "$g2"
g3=$(mk range-year); sed -i 's/2026/2024-2026/' "$g3/NOTICE"; expect "year range accepted" 0 $chk notice "$g3"

expect "checksum matches" 0 $chk checksum "$g/LICENSE" "$(sha256sum "$g/LICENSE" | cut -d' ' -f1)"
printf '[a](b.md)\n' > "$g/README.md"; touch "$g/b.md"; expect "relative link resolves" 0 $chk links "$g"
# ---- failing adopter fixtures
d=$(mk no-license); rm "$d/LICENSE";                expect_msg "missing LICENSE in adopter project" 'no LICENSE in' $chk notice "$d"
d=$(mk no-holder); printf 'Copyright (c) 2026\nCommercial licensing contact: a@example.com\n' > "$d/NOTICE"; expect_msg "missing copyright holder" 'holder missing' $chk notice "$d"
d=$(mk bad-year); sed -i 's/2026/26/' "$d/NOTICE";  expect_msg "invalid year" 'year missing or not four digits' $chk notice "$d"
d=$(mk year-1066); sed -i 's/2026/1066/' "$d/NOTICE"; expect_msg "year out of range" 'year out of range' $chk notice "$d"
d=$(mk placeholder-contact); sed -i 's/alex@example.com/[CONTACT]/' "$d/NOTICE"; expect_msg "placeholder contact" 'contact is a placeholder' $chk notice "$d"
d=$(mk placeholder-holder); printf 'Copyright (c) [YEAR] [COPYRIGHT HOLDER]\nCommercial licensing contact: a@example.com\n' > "$d/NOTICE"; rm "$d/README.md"; expect_msg "placeholder holder in NOTICE" 'placeholders and no concrete notice' $chk notice "$d"
d=$(mk template-only); rm "$d/NOTICE" "$d/README.md"; expect_msg "only the LICENSE template placeholder (no real notice)" 'placeholders and no concrete notice' $chk notice "$d"
d=$(mk wrong-version); sed -i 's/version 1.0/version 2.0/' "$d/NOTICE"; expect_msg "wrong version in notice" 'says version 2.0 but LICENSE says 1.0' $chk notice "$d"
d=$(mk contradict); printf '# Demo\nLicensed under NSAL version 1.5.\n' > "$d/README.md"; expect_msg "contradictory version references" 'says version 1.5 but LICENSE says 1.0' $chk version "$d"
d=$(mk nova-contact-adopter); sed -i 's/alex@example.com/osh@novamail.store/' "$d/NOTICE"; expect_msg "Nova contact on independent adopter" "Nova's contact is used" $chk notice "$d"
d=$(mk dupes); cp "$d/LICENSE" "$d/LICENSE.md";     expect_msg "duplicate license files" 'multiple license files' $chk dupes "$d"
d=$(mk broken-link); printf '[x](missing.md)\n' > "$d/README.md"; expect_msg "broken relative link" 'broken link missing.md' $chk links "$d"
expect_msg "incorrect checksum" 'checksum mismatch' $chk checksum "$g/LICENSE" 0000000000000000000000000000000000000000000000000000000000000000


d=$(mk missing-notice); rm "$d/NOTICE"; printf '# Demo\n' > "$d/README.md"; sed -i '/Copyright (c) \[YEAR\]/d' "$d/LICENSE"; expect_msg "missing required notice" 'no copyright notice|required notice missing' $chk notice "$d"
# ---- repository-level
r=$(rc base)
expect "real repository: all checks" 0 $chk all "$r"
r=$(rc nolicense); rm "$r/LICENSE";                                  expect_msg "remove LICENSE" 'missing required file LICENSE' $chk required "$r"
r=$(rc duplicate); cp "$r/LICENSE" "$r/LICENSE.md";                   expect_msg "duplicate root LICENSE" 'multiple license files at root' $chk dupes "$r"
r=$(rc missing-doc); rm "$r/legal/RC2-TO-RC3.md";                     expect_msg "remove a required legal document" 'missing required file legal/RC2-TO-RC3.md' $chk required "$r"
r=$(rc nocheck); rm "$r/legal/CHECKSUMS.txt";                         expect_msg "remove pinned checksum file" 'legal/CHECKSUMS.txt missing|missing required file legal/CHECKSUMS.txt' $chk pinned "$r"
r=$(rc rc4-text); printf '\nextra\n' >> "$r/LICENSE"; printf '\nextra\n' >> "$r/rc4/LICENSE"; expect_msg "change RC3 text in both copies without updating checksums" 'checksum mismatch for .*/LICENSE' $chk records "$r"
r=$(rc rc4-text-pinned); printf '\nextra\n' >> "$r/LICENSE"; printf '\nextra\n' >> "$r/rc4/LICENSE"; expect_msg "changed RC3 text fails the pinned record" 'pinned checksum mismatch for LICENSE' $chk pinned "$r"
r=$(rc rc2); printf '\nextra\n' >> "$r/versions/rc2/LICENSE";       expect_msg "modify the historical RC2 baseline" 'checksum mismatch for .*versions/rc2/LICENSE' $chk records "$r"
r=$(rc rc2-pinned); printf '\nextra\n' >> "$r/versions/rc2/LICENSE"; expect_msg "modified RC2 also fails the pinned record" 'pinned checksum mismatch for versions/rc2/LICENSE' $chk pinned "$r"
r=$(rc root-differs); printf '\nextra\n' >> "$r/LICENSE";             expect_msg "root LICENSE differs from the recorded 1.0 checksum" 'checksum mismatch' $chk records "$r"
r=$(rc changelog-sum); sed -i '0,/c155e50fec071c46/s//0000000000000000/' "$r/CHANGELOG.md"; expect_msg "change the recorded RC3 checksum" 'no recorded RC4 checksum|checksum mismatch' $chk records "$r"
r=$(rc changelog-pinned); sed -i '0,/ba43cca7ace104f5/s//0000000000000000/' "$r/CHANGELOG.md"; expect_msg "CHANGELOG RC2 record differs from pinned record" 'no recorded RC2 checksum|CHANGELOG RC2 checksum differs' $chk pinned "$r"
r=$(rc pin-edit); sed -i 's/^ba43cca7/0000000b/' "$r/legal/CHECKSUMS.txt"; expect_msg "edit the pinned RC2 checksum" 'pinned checksum mismatch for versions/rc2/LICENSE' $chk pinned "$r"
r=$(rc nova-license); printf '\nContact osh@novamail.store\n' >> "$r/rc4/LICENSE"; expect_msg "Nova contact inside universal license text" 'Nova contact in rc4/LICENSE' $chk contact-scope "$r"
r=$(rc nova-template); echo 'Commercial licensing contact: osh@novamail.store' >> "$r/templates/copyright-notice.txt"; expect_msg "Nova contact in adopter template" 'Nova contact in templates/copyright-notice.txt' $chk contact-scope "$r"
r=$(rc mit-words); printf '\nPermission is granted, free of charge, to any person to sublicense, and/or sell copies.\n' >> "$r/rc4/LICENSE"; expect_msg "broad MIT-style grant words in NSAL text" 'broad third-party grant' $chk grants "$r/rc4/LICENSE"
r=$(rc no-agreement); sed -i 's/Commercial Agreement/Arrangement/g; s/no right to Commercial Use is granted/nothing is stated/' "$r/rc4/LICENSE"; expect_msg "remove the commercial agreement requirement" 'no commercial agreement requirement' $chk grants "$r/rc4/LICENSE"
W1=$(printf 'O%sI' S); W2=$(printf 'SP%sX' D); W3=$(printf 'open%s' 'source.org')
r=$(rc w1); printf '\nNSAL is an %s approved license.\n' "$W1" >> "$r/README.md"; expect_msg "removed certification wording in an operative file is rejected" 'carries removed certification wording' $chk obsolete "$r"
r=$(rc w2); printf '\nThe %s identifier is NSAL-1.0-only.\n' "$W2" >> "$r/FAQ.md"; expect_msg "second removed identifier wording in an operative file is rejected" 'carries removed certification wording' $chk obsolete "$r"
r=$(rc w2-lic); printf '\n%s identifier: none.\n' "$W2" >> "$r/LICENSE"; expect_msg "removed wording in the RC5 LICENSE is rejected" 'still carries removed certification wording' $chk identity "$r"
r=$(rc w3); printf '\nMIT text page: https://%s/license/mit\n' "$W3" >> "$r/README.md"; expect_msg "removed registry domain in an operative file is rejected" 'carries removed certification wording' $chk obsolete "$r"
r=$(rc w1-hist); printf '\n%s note.\n' "$W1" >> "$r/legal/RC4-TO-RC5.md"; expect_msg "removed wording in a historical record is rejected too" 'carries removed certification wording' $chk obsolete "$r"
r=$(rc pending-claim); printf '\nLegal review is still pending.\n' >> "$r/FAQ.md"; expect_msg "pending legal review claim is rejected" 'legal review described as pending' $chk claims "$r"
r=$(rc final); printf '\nRC5 is the official final release.\n' >> "$r/README.md"; expect_msg "RC5 described as an official final release" 'described as official or final' $chk claims "$r"
r=$(rc approved); printf '\nLegal review of the text is pending.\n' >> "$r/FAQ.md"; expect_msg "claim that legal review is pending" 'legal review described as pending' $chk claims "$r"
r=$(rc evaldays); printf '\nEvaluation is allowed for up to 90 days.\n' >> "$r/FAQ.md"; expect_msg "Evaluation period differs from LICENSE 1.13" 'Evaluation period is 90 days but LICENSE 1.13 says 30' $chk consistency "$r"
r=$(rc allfree); printf '\nAll company use is free.\n' >> "$r/FAQ.md"; expect_msg "claim that all company use is free" 'contradicts the commercial model' $chk consistency "$r"
r=$(rc allcomm); printf '\nEvery free activity is Commercial Use.\n' >> "$r/FAQ.md"; expect_msg "claim that every free activity is Commercial Use" 'contradicts the commercial model' $chk consistency "$r"
r=$(rc nova-owns-all); printf '\nNova owns every project that adopts NSAL.\n' >> "$r/FAQ.md"; expect_msg "false ownership assertion: Nova owns adopters' projects" "asserts that Nova owns adopters" $chk consistency "$r"
r=$(rc nova-owns-neg); printf '\nNova does not own every project that adopts NSAL.\n' >> "$r/FAQ.md"; expect "negated ownership sentence is allowed" 0 $chk consistency "$r"
r=$(rc cryear); sed -i '0,/^Copyright (c) 2026/s//Copyright (c) 2025/' "$r/NOTICE"; printf 'Copyright (c) 2026 Nova Inc.\n' >> "$r/COPYRIGHT-AND-ATTRIBUTION.md"; expect_msg "copyright years disagree" 'different years' $chk consistency "$r"
r=$(rc nasl); sed -i '1s/.*/Nova All-purpose Software License (NASL)/' "$r/LICENSE"; expect_msg "NASL identity in the license" 'exact official name|NASL identity' $chk identity "$r"
r=$(rc dual); printf '\nYou may choose MIT OR Apache terms.\n' >> "$r/rc4/LICENSE"; expect_msg "dual MIT or Apache option in the license" 'dual MIT or Apache option' $chk identity "$r"
r=$(rc nostatus); sed -i '2s/Version 1.0/Version 2.0/' "$r/LICENSE"; expect_msg "root license version line altered" 'line 2 is not exactly Version 1.0' $chk identity "$r"
r=$(rc rc5nostatus); sed -i '2s/RC5/1.0/' "$r/rc5/LICENSE"; expect_msg "rc5 license no longer states RC5" 'rc5/LICENSE line 2 does not state Version 1.0 RC5' $chk identity "$r"
r=$(rc rc5-copy); printf '\nextra\n' >> "$r/rc5/LICENSE"; expect_msg "rc5 copy differs from the pinned record" 'checksum mismatch' $chk records "$r"
r=$(rc stale); printf '\nThe current candidate is RC2.\n' >> "$r/README.md"; expect_msg "stale RC2 reference where RC3 required" 'stale RC2 reference' $chk stale "$r"
r=$(rc link); printf '\n[x](nope.md)\n' >> "$r/README.md";            expect_msg "broken relative link in the repository" 'broken link nope.md' $chk links "$r"
r=$(rc anchor); printf '\n[x](README.md#no-such-heading)\n' >> "$r/FAQ.md"; expect_msg "broken anchor" 'anchor #no-such-heading not found' $chk anchors "$r"
r=$(rc version); printf '\nLicensed under NSAL version 1.5.\n' >> "$r/README.md"; expect_msg "contradictory version in README" 'says version 1.5 but LICENSE says' $chk version "$r"
r=$(rc cla-warning); sed -i 's/no acceptance record exists/records exist/g' "$r/CLA.md"; expect_msg "remove the CLA no-record statement" 'does not state that no acceptance record exists' $chk cla "$r"
r=$(rc cla-keep3c); sed -i 's/sublicensing the Contribution as part of the project/sublicensing nothing/' "$r/CLA.md"; expect_msg "CLA: Section 3(c) permission removed" 'no longer keeps the Section 3\(c\) commercial relicensing permission' $chk cla "$r"
r=$(rc cla-accept); sed -i 's/Acceptance must occur at the time the contribution is submitted/Acceptance is optional/' "$r/CLA.md"; expect_msg "CLA: acceptance-at-submission wording removed" 'lacks the owner-approved acceptance-at-submission wording' $chk cla "$r"
r=$(rc cla-pool); sed -i 's/exactly six (6) months/about six months/' "$r/CLA.md"; expect_msg "CLA: pool six-month period changed" 'lacks the owner-approved voluntary pool wording' $chk cla "$r"
r=$(rc cla-pool10); sed -i 's/ten percent (10%) of the applicable eligible licensing income/twenty percent of income/' "$r/CLA.md"; expect_msg "CLA: pool 10 percent maximum changed" 'lacks the owner-approved voluntary pool wording' $chk cla "$r"
r=$(rc cla-nocap); sed -i 's/There is no separate individual monetary cap/Each contributor is capped/' "$r/CLA.md"; expect_msg "CLA: no-individual-cap wording changed" 'no-individual-monetary-cap wording' $chk cla "$r"
r=$(rc cla-fix6); sed -i 's/shall not be shorter than six months or longer than six months/may vary/' "$r/CLA.md"; expect_msg "CLA: fixed six-month wording changed" 'fixed six-month wording' $chk cla "$r"
r=$(rc cla-autopay); sed -i 's/does not require the applicable Licensor or rights holder to establish a pool/requires a pool/' "$r/CLA.md"; expect_msg "CLA: no-automatic-payment wording changed" 'no-automatic-payment wording' $chk cla "$r"
r=$(rc cla-scale); printf '\nThe pool rises to 15%% when more contributors join.\n' >> "$r/CLA.md"; expect_msg "CLA: pool scaling above 10 percent added" 'higher percentage' $chk cla "$r"
r=$(rc cla-draft); sed -i '1,12s/in force for new submissions/text/g' "$r/CLA.md"; expect_msg "remove the CLA activation marking" 'not marked in force for new submissions' $chk cla "$r"
r=$(rc cla-nowf); rm "$r/.github/workflows/cla-acceptance.yml"; expect_msg "CLA acceptance workflow missing" 'workflows/cla-acceptance.yml missing' $chk cla "$r"
r=$(rc cla-active); printf '\nAll contributors have accepted the CLA.\n' >> "$r/CONTRIBUTING.md"; expect_msg "false claim that contributors accepted" 'false claim that contributors have accepted' $chk cla "$r"
r=$(rc cla-assign); printf '\nNova Inc. owns the Contribution.\n' >> "$r/CLA.md"; expect_msg "CLA implies assignment" 'implies assignment' $chk cla "$r"
r=$(rc cla-reloc); sed -i 's/commercial agreements/other arrangements/g' "$r/CLA.md"; expect_msg "CLA relicensing grant not disclosed" 'does not disclose the commercial relicensing grant' $chk cla "$r"
r=$(rc cla-schema); sed -i 's/"scope"/"scopes"/g' "$r/templates/cla-acceptance-record.schema.json"; expect_msg "CLA record schema loses a required field" 'schema lacks field scope' $chk cla "$r"
r=$(rc r310); sed -i '/^| R3-10 |/d' "$r/legal/DRAFTING-DEFECTS.md"; expect_msg "remove R3-10 from the defect register" 'R3-10 appears 0 times' $chk registers "$r"
r=$(rc r310-head); sed -i '1s/R3-13/R3-9/' "$r/legal/DRAFTING-DEFECTS.md"; expect_msg "defect heading omits R3-13" 'heading does not cover R3-13' $chk registers "$r"
r=$(rc dd-dup); sed -i 's/^| DD-3 |/| DD-2 |/' "$r/legal/DRAFTING-DEFECTS.md"; expect_msg "duplicate defect id" 'DD-2 appears 2 times' $chk registers "$r"
r=$(rc sum); sed -i 's/Of the 14 RC2 defects, 12 are ADDRESSED/Of the 14 RC2 defects, 11 are ADDRESSED/; s/of the 14 RC2 defects, 12 are ADDRESSED/of the 14 RC2 defects, 11 are ADDRESSED/' "$r/legal/DRAFTING-DEFECTS.md"; expect_msg "defect summary count disagrees with table" 'defect summary says 11 addressed' $chk registers "$r"
r=$(rc d9); sed -i '/^### D9: /d' "$r/legal/LEGAL-DECISIONS.md"; expect_msg "decision record missing" 'no decision record for D9' $chk registers "$r"
r=$(rc d4); sed -i 's/^| D4 | Venue and jurisdiction | DECIDED/| D4 | Venue and jurisdiction | OPEN/' "$r/legal/LEGAL-DECISIONS.md"; expect_msg "a decision reopened to OPEN" 'expected exactly 17 DECIDED' $chk registers "$r"
r=$(rc scen); sed -i '/^| 56 |/d' "$r/legal/SCENARIOS-RC3.md"; expect_msg "scenario count disagrees" 'scenario file says 56 but has 55 rows' $chk registers "$r"
r=$(rc gates); sed -i 's/8 PASS, 4 PARTIAL/7 PASS, 4 PARTIAL/' "$r/legal/RELEASE-READINESS.md"; expect_msg "gate summary disagrees with the table" 'gate summary does not match table' $chk registers "$r"
r=$(rc scen-readme); sed -i 's/46 clear, 10 not clear or partly clear/43 clear, 13 not clear or partly clear/' "$r/README.md"; expect_msg "README says 13 not clear but the table has 9" 'README does not state 46 clear and 10 not clear' $chk registers "$r"
r=$(rc scen-result); sed -i 's/Marked not clear or partly clear: 10/Marked not clear or partly clear: 13/' "$r/legal/SCENARIOS-RC3.md"; expect_msg "scenario Result line disagrees with the table" 'Result line says 46 clear and 13 not clear but the table has 46 clear and 10 not clear' $chk registers "$r"
r=$(rc scen-flip); sed -i '/^| 1 |/s/| Yes | No |$/| No (R3-1) | No |/' "$r/legal/SCENARIOS-RC3.md"; expect_msg "a scenario flipped to not clear without updating totals" 'table has 45 clear and 11 not clear' $chk registers "$r"
r=$(rc stale-dd8); printf '\nDD-8 is open and needs counsel.\n' >> "$r/legal/RISK-REGISTER.md"; expect_msg "live document calls DD-8 open" 'a decided or closed item is called open or pending' $chk stalestatus "$r"
r=$(rc stale-dd10); printf '\nDD-10 is still open.\n' >> "$r/legal/RELEASE-READINESS.md"; expect_msg "release readiness calls DD-10 open" 'RELEASE-READINESS.md: a decided or closed item' $chk stalestatus "$r"
r=$(rc stale-r3); printf '\nAll 13 R3 findings are open.\n' >> "$r/legal/RELEASE-READINESS.md"; expect_msg "release readiness says R3 findings open" 'RELEASE-READINESS.md: a decided or closed item' $chk stalestatus "$r"
r=$(rc stale-r37); printf '\nGate D: R3-7 open.\n' >> "$r/legal/RELEASE-READINESS.md"; expect_msg "release readiness calls R3-7 open" 'RELEASE-READINESS.md: a decided or closed item' $chk stalestatus "$r"
r=$(rc stale-d14); printf '\nD14 (repository file license) open.\n' >> "$r/legal/RELEASE-READINESS.md"; expect_msg "release readiness calls D14 open" 'RELEASE-READINESS.md: a decided or closed item' $chk stalestatus "$r"
r=$(rc stale-d1-14); printf '\nOwner decisions D1 to D14 are still required.\n' >> "$r/legal/RELEASE-READINESS.md"; expect_msg "release readiness says D1 to D14 still required" 'RELEASE-READINESS.md: a decided or closed item' $chk stalestatus "$r"
r=$(rc stale-law); printf '\nGoverning law is pending.\n' >> "$r/README.md"; expect_msg "README calls governing law pending" 'README.md: a decided or closed item' $chk stalestatus "$r"
r=$(rc stale-d9); sed -i 's/D9 decided: Alternative A/D9 not decided/' "$r/legal/COMMERCIAL-BOUNDARY-ANALYSIS.md"; expect_msg "analysis calls D9 not decided" 'COMMERCIAL-BOUNDARY-ANALYSIS.md: a decided or closed item' $chk stalestatus "$r"
r=$(rc gate-hist); sed -i '1i # Audit' "$r/legal/FULL-REPOSITORY-AUDIT.md"; sed -i '/^> Historical snapshot/d' "$r/legal/FULL-REPOSITORY-AUDIT.md"; expect_msg "audit inventory not labelled historical" 'FULL-REPOSITORY-AUDIT.md is not labelled historical' $chk historical "$r"
r=$(rc wf-suppress); sed -i 's/^    steps:/    continue-on-error: true\n    steps:/' "$r/.github/workflows/documentation-check.yml"; expect_msg "workflow suppresses failures" 'suppresses failures' $chk workflow "$r"
r=$(rc wf-pin); sed -i 's/^    steps:/    steps:\n      - uses: actions\/checkout@v4/' "$r/.github/workflows/documentation-check.yml"; expect_msg "workflow action not pinned to a SHA" 'not pinned to a full commit SHA' $chk workflow "$r"
r=$(rc wf-perm); sed -i '/^permissions:/,/^  contents: read/d' "$r/.github/workflows/documentation-check.yml"; expect_msg "workflow loses read-only permissions" 'read-only contents permission' $chk workflow "$r"
r=$(rc wf-step); sed -i '/run-tests.sh/d' "$r/.github/workflows/documentation-check.yml"; expect_msg "workflow stops running the fixtures" 'does not run tests/run-tests.sh' $chk workflow "$r"
r=$(rc wf-yaml); printf '  bad: [unclosed\n' >> "$r/.github/workflows/documentation-check.yml"; if python3 -c 'import yaml' 2>/dev/null; then expect_msg "workflow YAML does not parse" 'YAML does not parse' $chk workflow "$r"; else echo "SKIP: workflow YAML parse (PyYAML not installed)"; fi
r=$(rc hist); sed -i '1d' "$r/legal/GAP-ANALYSIS.md"; expect_msg "historical label removed" 'legal/GAP-ANALYSIS.md is not labelled historical' $chk historical "$r"
r=$(rc sec); echo extra >> "$r/SECURITY.md"; expect_msg "duplicate SECURITY files differ" 'SECURITY.md and .github/SECURITY.md differ' $chk historical "$r"
# ---- CLA record validator
cla="$repo/CLA.md"; sum=$(sha256sum "$cla" | cut -d' ' -f1)
rec="$tmp/rec.json"
cat > "$rec" <<JSON
{"record_id":"TEST-0001","contributor_legal_name":"Test Person (fictional)","github_account":"test-person","contact_private_ref":"private-store/ref-1","repository":"example/demo","cla_version":"draft-RC3","cla_sha256":"$sum","accepted_at_utc":"2026-01-01T10:00:00Z","method":"signing-service","contribution_ref":"https://example.invalid/pull/1","capacity":"personal","scope":["project-license","maintainer-license"],"recorded_by":"test"}
JSON
expect "CLA record: complete record accepted" 0 $clachk "$rec"
expect "CLA record: checksum matches CLA file and merge time later" 0 $clachk "$rec" --cla "$cla" --merge-time 2026-02-01T00:00:00Z
mkrec() { python3 - "$rec" "$tmp/$1.json" "$2" <<'PY'
import json, sys
r = json.load(open(sys.argv[1])); exec(sys.argv[3]); json.dump(r, open(sys.argv[2], "w"))
PY
}
mkrec missing "del r['scope']";                     expect_msg "CLA record: missing scope" 'missing field: scope' $clachk "$tmp/missing.json"
mkrec empty "r['scope']=[]";                        expect_msg "CLA record: empty scope" 'missing field: scope' $clachk "$tmp/empty.json"
mkrec badscope "r['scope']=['assignment']";         expect_msg "CLA record: scope outside the allowed values" 'scope must list allowed values' $clachk "$tmp/badscope.json"
mkrec badhash "r['cla_sha256']='abc'";              expect_msg "CLA record: malformed checksum" 'cla_sha256 must be 64' $clachk "$tmp/badhash.json"
mkrec wronghash "r['cla_sha256']='0'*64";           expect_msg "CLA record: checksum does not match the CLA file" 'does not match the supplied CLA file' $clachk "$tmp/wronghash.json" --cla "$cla"
mkrec employer "r['capacity']='employer'";          expect_msg "CLA record: employer without authority evidence" 'principal_name is required' $clachk "$tmp/employer.json"
mkrec late "r['accepted_at_utc']='2026-03-01T00:00:00Z'"; expect_msg "CLA record: accepted after the merge time" 'later than the merge time' $clachk "$tmp/late.json" --merge-time 2026-02-01T00:00:00Z
mkrec badtime "r['accepted_at_utc']='yesterday'";   expect_msg "CLA record: bad time" 'accepted_at_utc' $clachk "$tmp/badtime.json"
mkrec badmethod "r['method']='pull-request-comment'"; expect_msg "CLA record: a pull request comment is not an allowed method" 'method is not an allowed value' $clachk "$tmp/badmethod.json"
mkrec extra "r['password']='x'";                    expect_msg "CLA record: unknown field rejected" 'unknown field: password' $clachk "$tmp/extra.json"
mkrec numrepo "r['repository']=5";                  expect_msg "CLA record: numeric repository" 'field repository must be a string \(got int\)' $clachk "$tmp/numrepo.json"
mkrec nummethod "r['method']=7";                    expect_msg "CLA record: numeric method" 'field method must be a string \(got int\)' $clachk "$tmp/nummethod.json"
mkrec listmethod "r['method']=['signing-service']"; expect_msg "CLA record: array where a string is expected (method)" 'field method must be a string \(got list\)' $clachk "$tmp/listmethod.json"
mkrec listcap "r['capacity']=['personal']";         expect_msg "CLA record: array where a string is expected (capacity)" 'field capacity must be a string \(got list\)' $clachk "$tmp/listcap.json"
mkrec dictname "r['contributor_legal_name']={'a':1}"; expect_msg "CLA record: object where a string is expected" 'field contributor_legal_name must be a string \(got dict\)' $clachk "$tmp/dictname.json"
mkrec boolhash "r['cla_sha256']=True";              expect_msg "CLA record: boolean checksum" 'field cla_sha256 must be a string \(got bool\)' $clachk "$tmp/boolhash.json"
mkrec numtime "r['accepted_at_utc']=20260101";      expect_msg "CLA record: numeric time" 'field accepted_at_utc must be a string \(got int\)' $clachk "$tmp/numtime.json"
mkrec nullrepo "r['repository']=None";              expect_msg "CLA record: null repository" 'field repository is null' $clachk "$tmp/nullrepo.json"
mkrec nullscope "r['scope']=None";                  expect_msg "CLA record: null scope" 'field scope is null' $clachk "$tmp/nullscope.json"
mkrec strscope "r['scope']='project-license'";      expect_msg "CLA record: scope as a string" 'scope must be an array of strings \(got str\)' $clachk "$tmp/strscope.json"
mkrec numscope "r['scope']=[1]";                    expect_msg "CLA record: scope entry that is a number" 'scope entry 0 must be a string \(got int\)' $clachk "$tmp/numscope.json"
mkrec nullscope2 "r['scope']=['project-license',None]"; expect_msg "CLA record: scope entry that is null" 'scope entry 1 must be a string \(got null\)' $clachk "$tmp/nullscope2.json"
mkrec nestscope "r['scope']=[['project-license']]"; expect_msg "CLA record: scope entry that is an array" 'scope entry 0 must be a string \(got list\)' $clachk "$tmp/nestscope.json"
mkrec emptyentry "r['scope']=['']";                 expect_msg "CLA record: empty scope entry" 'scope entry 0 is empty' $clachk "$tmp/emptyentry.json"
mkrec wsname "r['contributor_legal_name']='   '";      expect_msg "CLA record: whitespace-only legal name" 'missing field: contributor_legal_name \(whitespace only\)' $clachk "$tmp/wsname.json"
mkrec wstab "r['record_id']=' \t '";                 expect_msg "CLA record: whitespace-only record id" 'missing field: record_id' $clachk "$tmp/wstab.json"
mkrec wsscope "r['scope']=['project-license','  ']";  expect_msg "CLA record: whitespace-only scope entry" 'scope entry 1 is empty' $clachk "$tmp/wsscope.json"
mkrec wsprincipal "r['capacity']='employer'; r['principal_name']='   '; r['authority_evidence_ref']='ref-1'"; expect_msg "CLA record: whitespace-only principal_name for an employer" 'principal_name is required' $clachk "$tmp/wsprincipal.json"
mkrec wsauth "r['capacity']='client'; r['principal_name']='Acme'; r['authority_evidence_ref']='   '"; expect_msg "CLA record: whitespace-only authority_evidence_ref for a client" 'authority_evidence_ref is required' $clachk "$tmp/wsauth.json"
mkrec wspersonal "r['principal_name']='   '";         expect_msg "CLA record: whitespace-only optional principal_name" 'principal_name is whitespace only' $clachk "$tmp/wspersonal.json"
mkrec nullprincipal "r['principal_name']=None";     expect_msg "CLA record: null optional principal_name" 'field principal_name must be a string when present \(got null\)' $clachk "$tmp/nullprincipal.json"
mkrec numauth "r['authority_evidence_ref']=3";      expect_msg "CLA record: numeric authority_evidence_ref" 'field authority_evidence_ref must be a string when present \(got int\)' $clachk "$tmp/numauth.json"
expect_msg "CLA record: nonexistent CLA path" 'cannot read the --cla file' $clachk "$rec" --cla "$tmp/no-such-cla.md"
expect_msg "CLA record: CLA path is a directory" 'cannot read the --cla file' $clachk "$rec" --cla "$tmp"
expect_msg "CLA record: nonexistent CLA path in enforce mode" 'cannot read the --cla file' $clachk "$rec" --mode enforce --cla "$tmp/no-such-cla.md" --merge-time 2026-02-01T00:00:00Z
out=$($clachk "$tmp/numrepo.json" 2>&1); if echo "$out" | grep -q Traceback; then failn=$((failn+1)); echo "TESTFAIL: a wrong type produced a traceback"; else pass=$((pass+1)); echo "PASS: CLA record: wrong types never produce a traceback"; fi
mkrec reloc "r['scope']=['commercial-relicensing-as-part-of-project']"; expect_msg "CLA record: relicensing scope without the maintainer license" 'requires maintainer-license' $clachk "$tmp/reloc.json"
echo '{}' > "$tmp/emptyobj.json";                   expect_msg "CLA record: empty object (no record implies no consent)" 'missing field: record_id' $clachk "$tmp/emptyobj.json"
# ---- canonical license reference (README must name the root LICENSE)
r=$(rc canon-rc3); sed -i 's|^Controlling text: \[LICENSE\](LICENSE) (NSAL 1\.0, final)\.|Controlling text: [rc5/LICENSE](rc5/LICENSE).|' "$r/README.md"; expect_msg "README names rc5/LICENSE as controlling" 'does not name the root LICENSE as the controlling' $chk canonical "$r"
r=$(rc canon-doc); printf '\nThe canonical RC4 text is rc4/LICENSE.\n' >> "$r/FAQ.md"; expect_msg "another document calls rc4/LICENSE canonical" 'rc4/LICENSE is described as the controlling or canonical' $chk canonical "$r"
r=$(rc canon-nosrc); sed -i 's/The root LICENSE is the canonical source\.//' "$r/README.md"; expect_msg "README drops the canonical statement" 'does not say the root LICENSE is the canonical' $chk canonical "$r"
r=$(rc canon-ok); printf '\nrc4/LICENSE is a preserved byte-identical copy and is not the canonical text.\n' >> "$r/FAQ.md"; expect "copy wording about rc4/LICENSE is accepted" 0 $chk canonical "$r"
r=$(rc canon-adopt); sed -i 's|Take the text from the root `LICENSE` of this repository, the canonical NSAL 1.0 text|Take the text from `rc5/LICENSE`|' "$r/ADOPTION.md"; expect_msg "ADOPTION points adopters at rc5/LICENSE" 'ADOPTION.md tells adopters to take the text from' $chk canonical "$r"
# ---- stale commit, push and CI wording
r=$(rc ci-stale); printf '\nStatus: local working draft. Not committed, not pushed.\n' >> "$r/legal/FINAL-AUDIT-REPORT.md"; expect_msg "stale 'not committed, not pushed' wording" 'stale publication or CI wording' $chk staleci "$r"
r=$(rc ci-stale2); printf '\nThe strict pass below has not run in CI.\n' >> "$r/legal/RELEASE-READINESS.md"; expect_msg "stale 'has not run in CI' wording" 'stale publication or CI wording' $chk staleci "$r"
r=$(rc ci-nosection); sed -i 's/^## Current verification/## Publication/' "$r/legal/FINAL-AUDIT-REPORT.md"; expect_msg "audit report lacks the current verification section" 'lacks the section Current verification' $chk staleci "$r"
r=$(rc ci-nourl); sed -i 's|actions/runs/|actions/|g' "$r/legal/FINAL-AUDIT-REPORT.md"; expect_msg "audit report records no workflow run URL" 'records no workflow run URL' $chk staleci "$r"
r=$(rc cv-sha); sed -i "/^| CI on main/s/\`$CURSH\`/\`1234567\`/; /^| CI on main/s/$CURSH/1234567/g" "$r/legal/FINAL-AUDIT-REPORT.md"; expect_msg "CI run on main does not name the recorded commit" "does not name the recorded commit $CURSH" $chk staleci "$r"
r=$(rc cv-lic); sed -i 's/d55d1b8d572e04/0000000000000000/g' "$r/legal/FINAL-AUDIT-REPORT.md"; expect_msg "current verification records a wrong LICENSE checksum" 'does not record the actual LICENSE SHA-256|differs from the actual' $chk staleci "$r"
r=$(rc cv-hist); sed -i 's/^## Earlier verification record (historical/## Earlier verification record (older/' "$r/legal/FINAL-AUDIT-REPORT.md"; expect_msg "old verification record not labelled historical" 'older verification record is not labelled historical' $chk staleci "$r"
r=$(rc cv-tests); sed -i 's/^## Tests actually run (historical/## Tests actually run (/' "$r/legal/FINAL-AUDIT-REPORT.md"; expect_msg "old test record not labelled historical" 'older test record is not labelled historical' $chk staleci "$r"
r=$(rc cv-own); sed -i 's/cannot record the CI/records the CI/' "$r/legal/FINAL-AUDIT-REPORT.md"; expect_msg "current verification does not state it cannot record its own CI" 'cannot record the CI of its own commit' $chk staleci "$r"
r=$(rc cv-count); sed -i '/^| Tests/s/[0-9]\+ of [0-9]\+/some/g' "$r/legal/FINAL-AUDIT-REPORT.md"; expect_msg "current verification records no test count" 'records no test count' $chk staleci "$r"
r=$(rc gate-l); sed -i '/^| L |/s/| PASS |/| FAIL |/' "$r/legal/RELEASE-READINESS.md"; expect_msg "gate L FAIL although the review is recorded as completed" 'gate L is FAIL but legal/LEGAL-REVIEW.md records the review as completed' $chk registers "$r"
r=$(rc gate-l2); sed -i 's/COMPLETED and PASSED/RECORDED/' "$r/legal/LEGAL-REVIEW.md"; expect_msg "gate L PASS without a completed review record" 'gate L is PASS but legal review is not recorded as completed' $chk registers "$r"
r=$(rc gate-i); sed -i '/^| I |/s/| PASS |/| PARTIAL |/' "$r/legal/RELEASE-READINESS.md"; expect_msg "gate I not PASS with the checksum-only record" 'gate I .* is PARTIAL' $chk registers "$r"
r=$(rc gate-i-nocite); sed -i 's/phonemsg-01M94C6MHWA78XZWJC9FQRGTK5/phonemsg-00000000000000000000000000/' "$r/docs/release-integrity.md"; expect_msg "gate I PASS without the recorded owner decision" "does not record the owner.s checksum-only decision" $chk registers "$r"
r=$(rc gate-c); sed -i '/^| C |/s/| PASS |/| PARTIAL |/' "$r/legal/RELEASE-READINESS.md"; expect_msg "gate C not PASS although Decision 5 records ownership evidence as completed" 'gate C is PARTIAL but Decision 5 records' $chk registers "$r"
r=$(rc gate-f); sed -i '/^| F |/s/| PASS |/| PARTIAL |/' "$r/legal/RELEASE-READINESS.md"; expect_msg "gate F not PASS although D12 records clearance as completed" 'gate F is PARTIAL but D12 records' $chk registers "$r"
r=$(rc d6-open); sed -i '/^| 6 |/s/clearance completed and publicly verified/BLOCKED (not done)/' "$r/legal/OWNER-DECISIONS-PENDING.md"; expect_msg "decision 6 reopened without a new statement" 'does not record Decision 6' $chk review3 "$r"
r=$(rc rev-name); sed -i 's/Caleb Williams/an unnamed attorney/' "$r/legal/LEGAL-REVIEW.md"; expect_msg "reviewer record lost" 'does not record the reviewer' $chk review3 "$r"
r=$(rc d5-open); sed -i '/^| 5 |/s/SETTLED: completed/BLOCKED (not supplied)/' "$r/legal/OWNER-DECISIONS-PENDING.md"; expect_msg "decision 5 reopened without a new statement" 'does not record Decision 5' $chk review3 "$r"
r=$(rc gate-dep); sed -i '/^| J |/s/| none from the owner |/| D14 |/' "$r/legal/RELEASE-READINESS.md"; expect_msg "gate lists a DECIDED decision as blocking" 'gate J lists D14 as a blocking dependency but D14 is DECIDED' $chk registers "$r"
r=$(rc gate-dep2); sed -i '/^| D |/s/| none |/| R3-7 |/' "$r/legal/RELEASE-READINESS.md"; expect_msg "gate lists a closed finding as blocking" 'lists a closed or decided finding as a blocking dependency' $chk registers "$r"
r=$(rc gate-pos); sed -i '/^| H: Security/d' "$r/legal/RELEASE-READINESS.md"; expect_msg "current position table misses a gate" 'no row for gate H' $chk registers "$r"
r=$(rc cw-silent); printf '\nThe text is silent on donations.\n' >> "$r/legal/COMMERCIAL-BOUNDARY-ANALYSIS.md"; expect_msg "pre-decision wording: text is silent" 'pre-decision wording presented as current' $chk currentwording "$r"
r=$(rc cw-nomech); printf '\nNo mechanism is selected today.\n' >> "$r/legal/LEGAL-DECISIONS.md"; expect_msg "pre-decision wording: no mechanism is selected" 'pre-decision wording presented as current' $chk currentwording "$r"
r=$(rc cw-nocat); printf '\nNo category has a decided status.\n' >> "$r/legal/LEGAL-DECISIONS.md"; expect_msg "pre-decision wording: no category decided" 'pre-decision wording presented as current' $chk currentwording "$r"
r=$(rc cw-copier); printf '\nA copier cannot tell which terms apply.\n' >> "$r/README.md"; expect_msg "pre-decision wording: copier cannot tell" 'pre-decision wording presented as current' $chk currentwording "$r"
r=$(rc cw-d14); sed -i '/^### D14: /,/^### D15: /s/11\.1/the text/g' "$r/legal/LEGAL-DECISIONS.md"; expect_msg "D14 record does not explain Section 11.1" 'D14 record does not explain how the license text is treated under Section 11.1' $chk currentwording "$r"
r=$(rc cw-notice); sed -i 's/every file in this repository is Covered Software/some files are covered/' "$r/NOTICE"; expect_msg "D14 decided but NOTICE disagrees" 'D14 is DECIDED but NOTICE' $chk currentwording "$r"
r=$(rc cw-d9); sed -i 's/[Dd]onation/gift/g' "$r/LICENSE"; expect_msg "D9 decided but LICENSE has no donation paragraph" 'D9 is DECIDED but LICENSE' $chk currentwording "$r"
r=$(rc tmpl-gone); rm "$r/templates/commercial-agreement.txt"; expect_msg "commercial agreement template missing from inventory check" 'file missing from the audit inventory|audit inventory lists a path that does not exist' $chk inventory "$r"
r=$(rc tmpl-patent); sed -i '/^7\. PATENT PERMISSION/,/^8\./d' "$r/templates/commercial-agreement.txt"; expect_msg "commercial agreement template lacks patent permission" 'commercial agreement template' $chk template "$r"
r=$(rc tmpl-patent-old); sed -i 's/a Licensor or Contributor (cross-claims and counterclaims included)/the Licensor/' "$r/templates/commercial-agreement.txt"; expect_msg "commercial agreement patent clause narrower than NSAL 7.2" 'patent clause does not match NSAL 7.2' $chk template "$r"
r=$(rc tmpl-arb); sed -i 's/no arbitration applies/arbitration may apply/' "$r/templates/commercial-agreement.txt"; expect_msg "commercial agreement reopens arbitration for Nova-owned projects" 'courts and no-arbitration decision' $chk template "$r"
r=$(rc r3-range); sed -i 's/D0 to D16/D1 to D14/' "$r/README.md"; expect_msg "README omits D0 and D15" 'README.md does not refer to decisions D0 to D16' $chk review3 "$r"
r=$(rc r3-pkg); sed -i 's/D0 to D16/D1 to D14/' "$r/legal/AUDIT-PACKAGE.md"; expect_msg "audit package omits D0 and D15" 'AUDIT-PACKAGE.md does not refer' $chk review3 "$r"
r=$(rc r3-d14); sed -i 's/its own Section 12/its own clause/g; s/RC2 Section 12/RC2 clause/g' "$r/legal/LEGAL-DECISIONS.md" "$r/NOTICE"; expect_msg "D14 conflates RC2 and RC3 reproduction clauses" 'D14 does not distinguish RC3 Section 11.1 from RC2 Section 12' $chk review3 "$r"
r=$(rc r3-branch); sed -i 's/nsal-docs-sync/other-branch/g' "$r/GOVERNANCE.md"; expect_msg "branch inventory omits nsal-docs-sync" 'omits nsal-docs-sync' $chk review3 "$r"
# ---- verification record validator (tools/nsal-verify-record.py): offline fixtures, then online fixtures with a mocked GitHub API (no network)
vr="python3 $repo/tools/nsal-verify-record.py"
R=legal/FINAL-AUDIT-REPORT.md
# The record under test is the repository's own current record: nothing below hardcodes a commit, run or count, so refreshing the record never needs a test edit.
MS=$(grep -E '^\| Main head verified' "$repo/$R" | grep -oE '[0-9a-f]{40}' | head -1); SH=${MS:0:7}
RUN=$(grep -E '^\| CI on main' "$repo/$R" | grep -oE 'runs/[0-9]+' | head -1 | cut -d/ -f2)
TN=$(grep -E '^\| Tests' "$repo/$R" | grep -oE '[0-9]+ of [0-9]+' | head -1 | cut -d' ' -f1)
r=$(rc vr-valid); expect "verification record 1: valid record (offline)" 0 $vr "$r"
out=$($vr "$r" 2>&1); echo "$out" | grep -q 'live GitHub state was NOT checked' && { pass=$((pass+1)); echo "PASS: verification record: offline mode says live GitHub state was not checked"; } || { failn=$((failn+1)); echo "TESTFAIL: offline mode does not say live state was not checked"; }
r=$(rc vr-nosec); sed -i 's/^## Current verification/## Verification/' "$r/$R"; expect_msg "verification record 2: section missing" 'no current verification section' $vr "$r"
r=$(rc vr-dupsec); printf '\n## Current verification (main '"$SH"')\n\n| Item | Record |\n|---|---|\n| Tags | 0 |\n' >> "$r/$R"; expect_msg "verification record 3: duplicate current sections" 'expected exactly one' $vr "$r"
r=$(rc vr-duprow); sed -i '/^| Tags | 1 |/a | Tags | 0 |' "$r/$R"; expect_msg "verification record: duplicate row" "'Tags' more than once" $vr "$r"
r=$(rc vr-badsha); sed -i '/^| Main head verified/s/'"$MS"'/'"$SH"'/' "$r/$R"; expect_msg "verification record 4: invalid main SHA" 'not a full 40-character SHA' $vr "$r"
r=$(rc vr-nourl); sed -i '/^| CI on main/s|https://github.com/segz7448/NSAL/actions/runs/'"$RUN"'|no link|' "$r/$R"; expect_msg "verification record 5: CI URL missing" 'exactly one CI run URL' $vr "$r"
r=$(rc vr-badrun); sed -i '/^| CI on main/s|runs/'"$RUN"'|runs/abc|' "$r/$R"; expect_msg "verification record 6: invalid run id" 'exactly one CI run URL' $vr "$r"
r=$(rc vr-cihead); sed -i '/^| CI head SHA/s/'"$MS"'/7f54fc4e58a88be6ca4f6fda48c1c00df9432815/' "$r/$R"; expect_msg "verification record 7: CI head differs from main" 'ran on 7f54fc4e58a88be6ca4f6fda48c1c00df9432815, not on the recorded main' $vr "$r"
r=$(rc vr-concl); sed -i '/^| CI conclusion/s/success/failure/' "$r/$R"; expect_msg "verification record 8: conclusion failure" 'conclusion is not success' $vr "$r"
r=$(rc vr-nojob); sed -i '/^| Required job/s/`check`/build/' "$r/$R"; expect_msg "verification record 9: job check missing" 'required job `check` is not recorded' $vr "$r"
r=$(rc vr-notests); sed -i '/^| Tests/s/[0-9]\+ of [0-9]\+/some/' "$r/$R"; expect_msg "verification record 10: test count missing" 'no valid test count' $vr "$r"
r=$(rc vr-badtests); sed -i '/^| Tests/s/'"$TN of $TN"'/'"$((TN-1)) of $TN"'/' "$r/$R"; expect_msg "verification record 11: invalid test count" 'not a complete passing run' $vr "$r"
r=$(rc vr-rootsum); sed -i '/^| Root LICENSE SHA-256/s/`d55d1b8d/`0055d1b8/' "$r/$R"; expect_msg "verification record 12: wrong root checksum" 'recorded Root LICENSE SHA-256 .* differs from the actual' $vr "$r"
r=$(rc vr-rootrc3); sed -i '/^| rc3\/LICENSE SHA-256/s/7999a7ee096f6d8dccf39b70b52de7cd8193876ee1e92b7bd16be42e2667a319/d55d1b8d572e043e8395abaedd43557368bd56ff238f18b7594eda54fff6ac77/' "$r/$R"; expect_msg "verification record 13: root and RC3 recorded equal (root is RC5, they must differ)" 'root LICENSE and rc3/LICENSE checksums are equal' $vr "$r"
r=$(rc vr-rc2sum); sed -i '/^| RC2 LICENSE SHA-256/s/ba43cca7ace104f5/ffffffffffffffff/' "$r/$R"; expect_msg "verification record 14: wrong RC2 checksum" 'recorded RC2 LICENSE SHA-256 .* differs from the actual' $vr "$r"
r=$(rc vr-hist); sed -i 's/^## Current verification (main '"$SH"'\([^)]*\))/## Current verification (main '"$SH"'\1, historical)/' "$r/$R"; expect_msg "verification record 15: historical mistaken for current" 'labelled historical' $vr "$r"
r=$(rc vr-hist2); printf '\n### Historical record (main '"$SH"', wrongly kept)\n\nMain was `%s`.\n' "$MS" >> "$r/$R"; expect_msg "verification record: current record also inside a historical record" 'appears in a record labelled historical' $vr "$r"
r=$(rc vr-stale-gov); sed -i 's/main at `'"$SH"'`/main at `7f54fc4`/' "$r/GOVERNANCE.md"; expect_msg "verification record: stale main in GOVERNANCE.md" 'GOVERNANCE.md asserts main at 7f54fc4 as current' $vr "$r"
r=$(rc vr-nocl); sed -i '/^- Final verification synchronization/d' "$r/CHANGELOG.md"; expect_msg "verification record: CHANGELOG entry missing" 'exactly one .Final verification synchronization' $vr "$r"
r=$(rc vr-clrun); sed -i '/^- Final verification synchronization/s/'"$RUN"'/47398317256/' "$r/CHANGELOG.md"; expect_msg "verification record: CHANGELOG entry records another run" 'does not record CI run '"$RUN"'' $vr "$r"
r=$(rc vr-via-review3); sed -i '/^| Tests/s/'"$TN of $TN"'/'"$((TN-1)) of $TN"'/' "$r/$R"; expect_msg "review3 runs the record validator" 'not a complete passing run' $chk review3 "$r"
r=$(rc vr-nohard); grep -q '76ced11\|47416183362' "$repo/tools/nsal-check.sh" && { failn=$((failn+1)); echo "TESTFAIL: nsal-check.sh still hardcodes an old SHA or run id"; } || { pass=$((pass+1)); echo "PASS: nsal-check.sh hardcodes no SHA or run id"; }
# mocked GitHub API (shapes of the public API); NSAL_API_FIXTURE_DIR is never a network call
mkapi() { # name: fresh mock dir with a matching run, jobs and compare
  m="$tmp/api-$1"; mkdir -p "$m"
  printf '{"id":'"$RUN"',"head_sha":"%s","head_branch":"main","name":"documentation-check","status":"completed","conclusion":"success","repository":{"full_name":"segz7448/NSAL"}}' "$MS" > "$m/run.json"
  printf '{"total_count":1,"jobs":[{"name":"check","conclusion":"success"}]}' > "$m/jobs.json"
  printf '{"status":"identical","ahead_by":0}' > "$m/compare.json"
  python3 - "$repo/GOVERNANCE.md" "$m/branches.json" <<'PYEOF'
import json, re, sys
names = re.findall(r"^\| `([^`]+)` \| `[0-9a-f]{40}` \|", open(sys.argv[1], encoding="utf-8").read(), re.M)
json.dump([{"name": n} for n in names], open(sys.argv[2], "w"))
PYEOF
  echo "$m"
}
r=$(rc vr-online); m=$(mkapi ok); expect "verification record: valid record, mocked online" 0 $vr "$r" --fixtures "$m"
out=$($vr "$r" --fixtures "$m" 2>&1); echo "$out" | grep -q 'live GitHub state (run, job, commit) verified' && { pass=$((pass+1)); echo "PASS: mocked online success says it was checked"; } || { failn=$((failn+1)); echo "TESTFAIL: mocked online success is not reported as checked"; }
m=$(mkapi sha); sed -i "s/$MS/7f54fc4e58a88be6ca4f6fda48c1c00df9432815/" "$m/run.json"; expect_msg "verification record 16: online head_sha mismatch" 'ran on 7f54fc4e58a88be6ca4f6fda48c1c00df9432815, not on the recorded commit' $vr "$r" --fixtures "$m"
m=$(mkapi fail); sed -i 's/"conclusion":"success"/"conclusion":"failure"/' "$m/run.json"; expect_msg "verification record 17: online failed conclusion" 'not completed / success' $vr "$r" --fixtures "$m"
m=$(mkapi repo); sed -i 's|segz7448/NSAL|segz7448/NASL|' "$m/run.json"; expect_msg "verification record 18: online wrong repository" 'belongs to segz7448/NASL' $vr "$r" --fixtures "$m"
m=$(mkapi branch); sed -i 's/"head_branch":"main"/"head_branch":"dev"/' "$m/run.json"; expect_msg "verification record 18b: online wrong branch" 'ran on branch dev, not main' $vr "$r" --fixtures "$m"
m=$(mkapi bad); printf '{"id":'"$RUN"',"status":"completed"' > "$m/run.json"; expect_msg "verification record 19: online malformed data" 'online verification could not be completed' $vr "$r" --fixtures "$m"
m=$(mkapi inc); printf '{"id":'"$RUN"',"status":"completed"}' > "$m/run.json"; expect_msg "verification record 19b: online incomplete data" 'lacks .head_sha' $vr "$r" --fixtures "$m"
m=$(mkapi nojob); printf '{"jobs":[{"name":"build","conclusion":"success"}]}' > "$m/jobs.json"; expect_msg "verification record: online job check missing" 'no job named `check`' $vr "$r" --fixtures "$m"
m=$(mkapi jobfail); sed -i 's/"conclusion":"success"/"conclusion":"failure"/' "$m/jobs.json"; expect_msg "verification record: online job check failed" 'job `check` of run '"$RUN"' concluded failure' $vr "$r" --fixtures "$m"
m=$(mkapi stale); printf '{"status":"ahead","ahead_by":9}' > "$m/compare.json"; expect_msg "verification record: online live main far ahead (stale record)" 'record is stale' $vr "$r" --fixtures "$m"
m=$(mkapi diverged); printf '{"status":"diverged","ahead_by":1}' > "$m/compare.json"; expect_msg "verification record: online recorded commit not on main" 'not an ancestor of the live main' $vr "$r" --fixtures "$m"
m="$tmp/api-unreachable"; mkdir -p "$m"; expect_msg "verification record 20: online unreachable never succeeds" 'online verification could not be completed' $vr "$r" --fixtures "$m"
out=$($vr "$r" --fixtures "$m" 2>&1); echo "$out" | grep -q '^ok:' && { failn=$((failn+1)); echo "TESTFAIL: unreachable API printed ok"; } || { pass=$((pass+1)); echo "PASS: unreachable API never prints ok"; }
m=$(mkapi viachk); expect "nsal-check review3 online with mocked API" 0 env NSAL_ONLINE=1 NSAL_API_FIXTURE_DIR="$m" $chk review3 "$r"
m="$tmp/api-none"; mkdir -p "$m"; expect_msg "nsal-check review3 online with unreachable API fails" 'online verification could not be completed' env NSAL_ONLINE=1 NSAL_API_FIXTURE_DIR="$m" $chk review3 "$r"
r=$(rc r3-req); sed -i 's/required check `check`/required check x/' "$r/GOVERNANCE.md"; expect_msg "governance omits the required check" 'does not record the required status check' $chk review3 "$r"
# ---- verification record: workflow identity, stale and contradictory records, offline evidence, local Git history (added in the support framework pass)
r=$(rc vr-wf); sed -i '/^| CI on main/s/`documentation-check`/`other-workflow`/' "$r/$R"; expect_msg "verification record: required workflow not named" 'does not name the required workflow' $vr "$r"
m=$(mkapi wf); sed -i 's/"name":"documentation-check"/"name":"other-workflow"/' "$m/run.json"; expect_msg "verification record: online run of another workflow" 'belongs to workflow other-workflow' $vr "$r" --fixtures "$m"
m=$(mkapi noname); sed -i 's/"name":"documentation-check",//' "$m/run.json"; expect_msg "verification record: online run lacks its workflow name" "lacks 'name'" $vr "$r" --fixtures "$m"
r=$(rc vr-norow); sed -i '/^| Required job/d' "$r/$R"; expect_msg "verification record: malformed table lacks a required row" "lacks the row 'Required job'" $vr "$r"
r=$(rc vr-garble); sed -i '/^| Main head verified/s/`[0-9a-f]\{40\}`/`not-a-sha`/' "$r/$R"; expect_msg "verification record: garbled main row" 'not a full 40-character SHA' $vr "$r"
r=$(rc vr-clcount); sed -i '/^- Final verification synchronization/s/'"$TN of $TN"'/1 of 1/' "$r/CHANGELOG.md"; expect_msg "verification record: CHANGELOG records another fixture count" 'does not record .* of .* fixtures' $vr "$r"
r=$(rc vr-clsha); sed -i '/^- Final verification synchronization/s/'"$MS"'/7f54fc4e58a88be6ca4f6fda48c1c00df9432815/g' "$r/CHANGELOG.md"; expect_msg "verification record: CHANGELOG records another commit than the record" 'does not record main' $vr "$r"
r=$(rc vr-stale-run); sed -i 's/runs\/'"$RUN"'/runs\/47398317256/g' "$r/$R"; expect_msg "verification record: stale CI run id (belongs to another commit)" 'does not record CI run 47398317256' $vr "$r"
m=$(mkapi stalerun); printf '{"id":47398317256,"head_sha":"7f54fc4e58a88be6ca4f6fda48c1c00df9432815","head_branch":"main","name":"documentation-check","status":"completed","conclusion":"success","repository":{"full_name":"segz7448/NSAL"}}' > "$m/run.json"; expect_msg "verification record: online, the recorded run belongs to another commit" 'GitHub returned run 47398317256, not the recorded run|ran on 7f54fc4e58a88be6ca4f6fda48c1c00df9432815, not on the recorded commit' $vr "$r" --fixtures "$m"
e="$tmp/no-report"; mkdir -p "$e/legal"; expect_msg "verification record: report file missing" 'FINAL-AUDIT-REPORT.md is missing' $vr "$e"
expect "verification record: no arguments is a usage error" 2 $vr
r=$(rc vr-nohist); out=$($vr "$r" 2>&1); echo "$out" | grep -q 'local Git relationships were NOT checked' && { pass=$((pass+1)); echo "PASS: verification record: offline without Git history says local Git was not checked"; } || { failn=$((failn+1)); echo "TESTFAIL: offline without history overstates what it checked"; echo "$out" | sed 's/^/    /'; }
mkgit() { # name: a Git copy of the repository whose current record names the first commit of that copy
  d=$(rc "$1"); ( cd "$d" && git init -q && git config user.email t@example.invalid && git config user.name t && git add -A && git commit -q -m base )
  S=$(git -C "$d" rev-parse HEAD); n=$(git -C "$d" ls-files | wc -l | tr -d ' ')
  ( cd "$d" && grep -rlE "$MS|$SH" --include='*.md' . | xargs sed -i "s/$MS/$S/g; s/$SH/${S:0:7}/g"; sed -i "/^| Tracked files/s/[0-9]\+/$n/" "$R"; git add -A && git commit -q -m record )
  echo "$d"
}
r=$(mkgit git-ok); expect "verification record: valid record with local Git history" 0 $vr "$r"
out=$($vr "$r" 2>&1); echo "$out" | grep -q 'CHANGELOG, branch inventory structure, local Git)' && { pass=$((pass+1)); echo "PASS: verification record: with history it reports local Git as checked"; } || { failn=$((failn+1)); echo "TESTFAIL: with history local Git is not reported as checked"; echo "$out" | sed 's/^/    /'; }
r=$(mkgit git-stale); for i in 1 2 3 4; do git -C "$r" commit -q --allow-empty -m "later $i"; done; expect_msg "verification record: record is stale by local Git (HEAD far ahead of the recorded commit)" 'commits ahead of the recorded main commit; the verification record is stale' $vr "$r"
r=$(mkgit git-three); for i in 1 2; do git -C "$r" commit -q --allow-empty -m "later $i"; done; expect "verification record: record 3 commits behind is still current" 0 $vr "$r"
r=$(mkgit git-anc); S2=$(git -C "$r" commit-tree -m other "$(git -C "$r" rev-parse 'HEAD^{tree}')"); ( cd "$r" && grep -rlE "$(git rev-parse HEAD~1)" --include='*.md' . | xargs sed -i "s/$(git rev-parse HEAD~1)/$S2/g; s/$(git rev-parse HEAD~1 | cut -c1-7)/${S2:0:7}/g" ); expect_msg "verification record: recorded commit is not an ancestor of HEAD" 'is not an ancestor of HEAD' $vr "$r"
r=$(mkgit git-files); sed -i '/^| Tracked files/s/[0-9]\+/7/' "$r/$R"; expect_msg "verification record: recorded tracked file count is wrong" 'recorded tracked files 7 differ' $vr "$r"
# ---- support and enforcement framework
F=legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md
r=$(rc sf-ok);      expect "support framework: real repository passes" 0 $chk support "$r"
r=$(rc sf-missing); rm "$r/$F"; expect_msg "support framework: file missing" 'SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md is missing' $chk support "$r"
r=$(rc sf-sec);     sed -i 's/^## 10\. /## 10 /' "$r/$F"; expect_msg "support framework: section 10 heading broken" 'expected 1 to 14 once each in order' $chk support "$r"
r=$(rc sf-dupsec);  printf '\n## 14. Duplicate\n' >> "$r/$F"; expect_msg "support framework: duplicate section 14" 'expected 1 to 14 once each in order' $chk support "$r"
r=$(rc sf-row);     sed -i '/^| Credit the original project owner |/d' "$r/$F"; expect_msg "support framework: attribution row removed" "lacks the row 'Credit the original project owner'" $chk support "$r"
r=$(rc sf-hdr);     sed -i 's/^| Attribution issue | NASL actual requirement | NSAL actual requirement | Documentation action |$/| Attribution issue | NSAL | NASL |/' "$r/$F"; expect_msg "support framework: attribution table columns changed" 'four columns' $chk support "$r"
r=$(rc sf-pin);     sed -i 's/commit `[0-9a-f]\{40\}`/the latest commit/' "$r/$F"; expect_msg "support framework: NASL source not pinned" 'pin the NASL text' $chk support "$r"
r=$(rc sf-ex);      sed -i 's/\*\*E\. False ownership claim/**E. Other/' "$r/$F"; expect_msg "support framework: example E missing" "lacks the example 'E. False ownership claim'" $chk support "$r"
r=$(rc sf-mail);    printf '\nWrite to counsel@example.invalid.\n' >> "$r/$F"; expect_msg "support framework: invented contact address" 'contains an email address' $chk support "$r"
r=$(rc sf-sla);     printf '\nNova answers within 5 business days.\n' >> "$r/$F"; expect_msg "support framework: invented response deadline" 'response deadline or service level' $chk support "$r"
r=$(rc sf-promise); printf '\nNova will represent every adopter.\n' >> "$r/$F"; expect_msg "support framework: promise of representation" 'promises representation or enforcement' $chk support "$r"
r=$(rc sf-gap);     printf '\nThis is an operational gap for owner approval.\n' >> "$r/$F"; expect_msg "support framework: lawyer procedure framed as a gap or owner decision" 'frames the lawyer procedure as a gap' $chk support "$r"
r=$(rc sf-route);   sed -i 's/"License question" template/issue template/' "$r/$F"; expect_msg "support framework: existing routes not named" 'does not name the existing routes' $chk support "$r"
r=$(rc sf-step);    sed -i 's/\*\*Step 5\./**Step five./' "$r/$F"; expect_msg "support framework: procedure step missing" 'lacks Step 5' $chk support "$r"
r=$(rc sf-advice);  sed -i 's/not legal advice/for information/g' "$r/$F"; expect_msg "support framework: no legal advice disclaimer" 'not legal advice' $chk support "$r"
r=$(rc sf-readme);  sed -i 's|legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md|legal/OTHER.md|g' "$r/README.md"; expect_msg "support framework: README does not link it" 'README.md does not link the support framework' $chk support "$r"
r=$(rc sf-logo);    sed -i 's/already contain/might contain/g' "$r/$F"; expect_msg "support framework: logo duty not described as an existing license term" 'already contains' $chk support "$r"
r=$(rc sf-lic);     sed -i 's/^11\.4 /11.4x/' "$r/LICENSE"; expect_msg "support framework: cites an NSAL clause the license lacks" 'LICENSE has no such clause' $chk support "$r"
r=$(rc sf-inv);     rm "$r/$F"; expect_msg "support framework: inventory notices a missing file" 'missing required file legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md' $chk required "$r"
# ---- protected operative license files are byte-identical to the recorded blobs
r=$(rc prot-ok);    expect "protected licenses: recorded checksums match" 0 $chk records "$r"
r=$(rc prot-root);  printf '\n' >> "$r/LICENSE"; expect_msg "protected licenses: root LICENSE changed" 'checksum mismatch' $chk records "$r"
r=$(rc prot-rc4);   printf '\n' >> "$r/rc4/LICENSE"; expect_msg "protected licenses: rc4/LICENSE changed" 'checksum mismatch' $chk records "$r"
r=$(rc prot-rc2);   printf '\n' >> "$r/versions/rc2/LICENSE"; expect_msg "protected licenses: rc2 LICENSE changed" 'checksum mismatch' $chk records "$r"
# ---- brand identity
r=$(rc brand-ok);                                                 expect "real repository: brand check" 0 $chk brand "$r"
r=$(rc brand-missing); rm "$r/assets/nova-inc-logo.svg";          expect_msg "logo asset missing" 'nova-inc-logo.svg missing' $chk brand "$r"
r=$(rc brand-malformed); printf '<' >> "$r/assets/nova-inc-logo.svg"; expect_msg "logo not well-formed" 'not well-formed XML' $chk brand "$r"
r=$(rc brand-registered); printf '<!-- registered trademark -->\n' >> "$r/assets/nova-inc-logo.svg"; expect_msg "logo claims registration" 'claims trademark registration' $chk brand "$r"
r=$(rc brand-license-svg); printf '<svg></svg>\n' >> "$r/rc4/LICENSE"; expect_msg "SVG inside a license text" 'contains SVG markup' $chk brand "$r"
r=$(rc brand-nosection); sed -i 's/^## License$/## Licensing/' "$r/README.md"; expect_msg "README license section missing" 'no ## License section' $chk brand "$r"
r=$(rc brand-nosnippet); sed -i 's|https://raw.githubusercontent.com/segz7448/NSAL/main/assets/nova-inc-logo.svg|https://example.invalid/logo.svg|g' "$r/ADOPTION.md"; expect_msg "adoption snippet missing" 'ADOPTION.md lacks the copyable branding snippet' $chk brand "$r"
r=$(rc tmpl-draft); sed -i 's/NOT PART OF THE REVIEWED LICENSE TEXT/REVIEWED/' "$r/templates/commercial-agreement.txt"; expect_msg "commercial agreement template not marked draft" 'commercial agreement template' $chk template "$r"
r=$(rc tmpl-sig); sed -i 's/Authorized Representative/representative/g' "$r/templates/commercial-agreement.txt"; expect_msg "commercial agreement template lacks Authorized Representative" 'commercial agreement template' $chk template "$r"
# ---- audit inventory against the actual file list
r=$(rc inv-extra); echo x > "$r/docs/new-file.md"; expect_msg "file missing from the audit inventory" 'file missing from the audit inventory: docs/new-file.md' $chk inventory "$r"
r=$(rc inv-ghost); printf '| `docs/invented.md` | x | x | x | x | x | x | VERIFIED |\n' >> "$r/legal/FULL-REPOSITORY-AUDIT.md"; expect_msg "inventory lists a path that does not exist" 'does not exist: docs/invented.md' $chk inventory "$r"
r=$(rc inv-dup); grep -m1 '^| `README.md` |' "$r/legal/FULL-REPOSITORY-AUDIT.md" >> "$r/legal/FULL-REPOSITORY-AUDIT.md"; expect_msg "inventory lists a path twice" 'lists a path twice: README.md' $chk inventory "$r"
r=$(rc inv-count); sed -i 's/at the commit this inventory describes: \*\*[0-9]*\*\*/at the commit this inventory describes: **75**/' "$r/legal/FULL-REPOSITORY-AUDIT.md"; expect_msg "inventory current count is wrong" 'current file count is 75' $chk inventory "$r"
r=$(rc inv-head); sed -i 's/^## Files created by this pass ([0-9]*)/## Files created by this pass (99)/' "$r/legal/FULL-REPOSITORY-AUDIT.md"; expect_msg "inventory heading count is wrong" 'heading says 99 created files' $chk inventory "$r"
r=$(rc inv-removed); rm "$r/docs/security-standard.md"; expect_msg "tracked file removed but still listed" 'does not exist: docs/security-standard.md' $chk inventory "$r"
# ---- trademark status wording and decision records
r=$(rc d12-old); sed -i 's/(trademarked; clearance completed and publicly verified)/(no trademark search performed)/; s/clearance completed and publicly verified/not done/g' "$r/legal/LEGAL-DECISIONS.md"; expect_msg "D12 says no trademark search was performed" 'D12 row does not record trademark clearance' $chk statusclaims "$r"
r=$(rc d12-decided); sed -i '/^| D12 |/s/| DECIDED (owner instruction/| OPEN (owner instruction/' "$r/legal/LEGAL-DECISIONS.md"; expect_msg "D12 reopened" 'D12 is not DECIDED by owner instruction' $chk statusclaims "$r"
r=$(rc d-noevid); sed -i '/^### D5: /,/^### D6: /{/Evidence required to close it/d}' "$r/legal/LEGAL-DECISIONS.md"; expect_msg "decision record lacks closing evidence" "D5 has no 'Evidence required to close it'" $chk statusclaims "$r"
r=$(rc tm-nojur); sed -i 's/^Trademarked; clearance completed and publicly verified\./Other./' "$r/legal/TRADEMARK-RESEARCH.md"; expect_msg "trademark record lacks the jurisdiction table" 'lacks the trademark status statement' $chk statusclaims "$r"
# ---- workflow fetches the exact commit
r=$(rc wf-ref); sed -i 's/github\.sha/github.ref/' "$r/.github/workflows/documentation-check.yml"; expect_msg "workflow fetches the mutable ref" 'mutable github.ref|exact commit' $chk workflow "$r"
r=$(rc wf-noverify); sed -i '/rev-parse HEAD/d' "$r/.github/workflows/documentation-check.yml"; expect_msg "workflow does not verify HEAD equals the SHA" 'does not verify that HEAD equals' $chk workflow "$r"
r=$(rc r3-reopen); sed -i '/^| R3-7 |/s/CLOSED BY OWNER DECISION/OPEN LEGAL REVIEW/' "$r/legal/DRAFTING-DEFECTS.md"; expect_msg "R3-7 reopened" 'R3-7 is not CLOSED BY OWNER DECISION' $chk registers "$r"
# ---- register counts include R3-11 to R3-13
r=$(rc r3-missing); sed -i '/^| R3-13 |/d' "$r/legal/DRAFTING-DEFECTS.md"; expect_msg "R3-13 removed from the defect register" 'R3-13 appears 0 times' $chk registers "$r"
# ---- CLA checker: modes, output honesty, malformed and missing input, duplicates
mkrec badrepo "r['repository']='not a repo'";       expect_msg "CLA record: invalid repository name" 'repository must look like owner/name' $clachk "$tmp/badrepo.json"
mkrec badstamp "r['accepted_at_utc']='2026-13-45T99:00:00Z'"; expect_msg "CLA record: impossible timestamp" 'accepted_at_utc' $clachk "$tmp/badstamp.json"
mkrec nozone "r['accepted_at_utc']='2026-01-01T10:00:00'"; expect_msg "CLA record: timestamp without Z" 'accepted_at_utc: time must be ISO 8601 UTC' $clachk "$tmp/nozone.json"
mkrec badcap "r['capacity']='robot'";                expect_msg "CLA record: unknown capacity" 'capacity must be' $clachk "$tmp/badcap.json"
mkrec empl2 "r['capacity']='employer'; r['principal_name']='Acme'"; expect_msg "CLA record: employer without authority evidence reference" 'authority_evidence_ref is required' $clachk "$tmp/empl2.json"
printf '{not json' > "$tmp/malformed.json";          expect_msg "CLA record: malformed JSON" 'cannot read record' $clachk "$tmp/malformed.json"
expect_msg "CLA record: missing record file" 'cannot read record' $clachk "$tmp/does-not-exist.json"
printf '[1,2]' > "$tmp/list.json";                   expect_msg "CLA record: JSON that is not an object" 'record is not a JSON object' $clachk "$tmp/list.json"
expect_msg "CLA record: enforce mode without the CLA file and merge time" 'enforce mode requires --cla' $clachk "$rec" --mode enforce
expect_msg "CLA record: enforce mode without the merge time" 'enforce mode requires --merge-time' $clachk "$rec" --mode enforce --cla "$cla"
expect "CLA record: enforce mode with CLA file and merge time" 0 $clachk "$rec" --mode enforce --cla "$cla" --merge-time 2026-02-01T00:00:00Z
out=$($clachk "$rec" 2>&1); if echo "$out" | grep -q 'NOT verified: identity, consent, CLA checksum match, acceptance before merge time' && ! echo "$out" | grep -qiE 'verified identity|proves identity[^,]*accepted'; then pass=$((pass+1)); echo "PASS: CLA record: completeness-only output says what was not verified"; else failn=$((failn+1)); echo "TESTFAIL: completeness-only output does not list what was not verified"; echo "$out" | sed 's/^/    /'; fi
out=$($clachk "$rec" --cla "$cla" --merge-time 2026-02-01T00:00:00Z 2>&1); if echo "$out" | grep -q 'checked: completeness, CLA checksum match, acceptance before merge time' && echo "$out" | grep -q 'NOT verified: identity, consent'; then pass=$((pass+1)); echo "PASS: CLA record: full run still says identity and consent are not verified"; else failn=$((failn+1)); echo "TESTFAIL: full run output wrong"; echo "$out" | sed 's/^/    /'; fi
cp "$rec" "$tmp/dup.json";                           expect_msg "CLA record: duplicate record id" 'duplicate record_id TEST-0001' $clachk "$rec" --compare "$tmp/dup.json"
mkrec conflict "r['record_id']='TEST-0002'; r['cla_sha256']='1'*64"; expect_msg "CLA record: conflicting records for one contribution" 'conflicting records for the same account and contribution' $clachk "$rec" --compare "$tmp/conflict.json"
mkrec same2 "r['record_id']='TEST-0003'";            expect_msg "CLA record: second acceptance for the same contribution" 'duplicate acceptance for the same account and contribution' $clachk "$rec" --compare "$tmp/same2.json"
mkrec other2 "r['record_id']='TEST-0004'; r['contribution_ref']='https://example.invalid/pull/2'"; expect "CLA record: different contribution is not a duplicate" 0 $clachk "$rec" --compare "$tmp/other2.json"
# ---- required logo condition (RC4 Sections 11.4 to 11.6, D16)
logo="bash $repo/tools/nsal-logo.sh"
LURL='https://raw.githubusercontent.com/segz7448/NSAL/main/assets/nova-inc-logo.svg'
lg() { d="$tmp/logo-$1"; mkdir -p "$d"; printf '# Demo\n\n## License\n\n<p><img src="%s" alt="NOVA INC. (animated logo)" width="168" height="36"></p>\n\nLicensed under the Nova Source Available License (NSAL) version 1.0.\n' "$LURL" > "$d/README.md"; cp "$repo/NSAL-CREDITS.md" "$d/NSAL-CREDITS.md"; echo "$d"; }
d=$(lg ok);                                          expect "logo tool: a README with the required logo passes" 0 $logo check "$d"
d=$(lg none); printf '# Demo\n\n## License\n\nNSAL.\n' > "$d/README.md"; expect_msg "logo tool: logo missing under License" 'not the first content under the README' $logo check "$d"
d=$(lg nosection); printf '# Demo\n\n%s\n' "$(sed -n 5p "$tmp/logo-ok/README.md")" > "$d/README.md"; expect_msg "logo tool: no License section" 'no ## License section' $logo check "$d"
d=$(lg small); sed -i 's/width="168"/width="100"/' "$d/README.md"; expect_msg "logo tool: logo too small" 'below 168 pixels' $logo check "$d"
d=$(lg alt); sed -i 's/alt="NOVA INC. (animated logo)"/alt="logo"/' "$d/README.md"; expect_msg "logo tool: wrong alt text" 'required alt text' $logo check "$d"
d=$(lg hidden); sed -i 's|<p>|<p style="display: none">|' "$d/README.md"; expect_msg "logo tool: logo hidden" 'the logo is hidden' $logo check "$d"
d=$(lg details); sed -i 's|<p>|<details><p>|' "$d/README.md"; expect_msg "logo tool: logo in a collapsed section" 'the logo is hidden' $logo check "$d"
d=$(lg wrongurl); sed -i 's|https://raw.githubusercontent.com/segz7448/NSAL/main/assets/nova-inc-logo.svg|https://example.invalid/logo.svg|' "$d/README.md"; expect_msg "logo tool: logo from another source" 'not the first content under the README' $logo check "$d"
d=$(lg notfirst); printf '# Demo\n\n## License\n\nLicensed under NSAL.\n\n%s\n' "$(sed -n 5p "$tmp/logo-ok/README.md")" > "$d/README.md"; expect_msg "logo tool: logo not first under License" 'not the first content under the README' $logo check "$d"
d=$(lg otherdoc); mkdir -p "$d/docs"; printf 'This project uses the Nova Source Available License.\n' > "$d/docs/license.md"; expect_msg "logo tool: a doc presenting NSAL lacks the logo" 'presents NSAL but does not carry the logo' $logo check "$d"
d=$(lg otherdoc-ok); mkdir -p "$d/docs"; printf 'Nova Source Available License\n%s\n' "$(sed -n 5p "$tmp/logo-ok/README.md")" > "$d/docs/license.md"; expect "logo tool: a doc presenting NSAL with the logo passes" 0 $logo check "$d"
d=$(lg ins); printf '# Demo\n\n## License\n\nLicensed under NSAL.\n' > "$d/README.md"; $logo insert "$d/README.md" >/dev/null; expect "logo tool: insert makes the README pass check" 0 $logo check "$d"
$logo insert "$d/README.md" >/dev/null; if [ "$(grep -cF "$LURL" "$d/README.md")" = 1 ]; then pass=$((pass+1)); echo "PASS: logo tool: insert is idempotent"; else failn=$((failn+1)); echo "TESTFAIL: logo tool: insert is idempotent"; fi
d=$(lg ins2); printf '# Demo\n\nNo license section yet.\n' > "$d/README.md"; $logo insert "$d/README.md" >/dev/null; expect "logo tool: insert adds a License section when there is none" 0 $logo check "$d"
expect "logo tool: bad usage" 2 $logo
d=$(lg nocredits); rm "$d/NSAL-CREDITS.md"; expect_msg "logo tool: credits file missing" 'NSAL-CREDITS.md \(logo notice file\) is missing' $logo check "$d"
d=$(lg nologocredits); printf 'credits\n' > "$d/NSAL-CREDITS.md"; expect_msg "logo tool: credits file without the logo" 'NSAL-CREDITS.md does not carry the logo' $logo check "$d"
d=$(lg htmlpage); printf '<html>Nova Source Available License</html>\n' > "$d/about.html"; expect_msg "logo tool: HTML page naming NSAL without the logo" 'about.html presents NSAL but does not carry the logo' $logo check "$d"
d=$(lg txtpage); printf 'Nova Source Available License\n' > "$d/credits.txt"; expect_msg "logo tool: text page naming NSAL without the logo" 'credits.txt presents NSAL' $logo check "$d"
if $logo snippet html | grep -qF "$LURL"; then pass=$((pass+1)); echo "PASS: logo tool: html snippet"; else failn=$((failn+1)); echo "TESTFAIL: logo tool: html snippet"; fi
if $logo snippet markdown | grep -qF "$LURL"; then pass=$((pass+1)); echo "PASS: logo tool: markdown snippet"; else failn=$((failn+1)); echo "TESTFAIL: logo tool: markdown snippet"; fi
if $logo snippet text | grep -qF "$LURL"; then pass=$((pass+1)); echo "PASS: logo tool: text snippet"; else failn=$((failn+1)); echo "TESTFAIL: logo tool: text snippet"; fi
expect "logo tool: bad snippet kind" 2 $logo snippet pdf
d=$(lg insc); printf '# Demo\n\n## License\n\nNSAL.\n' > "$d/README.md"; rm "$d/NSAL-CREDITS.md"; $logo insert "$d/README.md" >/dev/null; expect "logo tool: insert creates the credits file and check passes" 0 $logo check "$d"
r=$(rc nocredits-tpl); rm "$r/templates/NSAL-CREDITS.md"; expect_msg "credits template missing" 'templates/NSAL-CREDITS.md' $chk brand "$r"
r=$(rc nocredits-root); sed -i "s|$LURL|https://example.invalid/x.svg|" "$r/NSAL-CREDITS.md"; expect_msg "repo credits file without the logo" 'NSAL-CREDITS.md does not carry the required logo' $chk brand "$r"
r=$(rc nologo-party); sed -i 's/Logo Party/Adopter/g' "$r/LICENSE" "$r/rc4/LICENSE"; expect_msg "clause narrowed to adopters" 'lacks required-logo wording: Logo Party' $chk brand "$r"
r=$(rc nologo-clause); sed -i '/^11.4 REQUIRED LOGO/,/^11.5 /{/^11.5 /!d}' "$r/LICENSE" "$r/rc4/LICENSE"; expect_msg "required-logo clause removed from LICENSE" 'lacks required-logo wording' $chk brand "$r"
r=$(rc nologo-91); sed -i 's/5.4, 8 or 11.4/5.4 or 8/' "$r/LICENSE" "$r/rc4/LICENSE"; expect_msg "Section 9.1 no longer names 11.4" 'Section 9.1 does not name Section 11.4' $chk brand "$r"
r=$(rc nologo-remove); sed -i 's/MUST NOT remove, alter/MAY remove or alter/' "$r/LICENSE" "$r/rc4/LICENSE"; expect_msg "clause no longer forbids removal" 'lacks required-logo wording: MUST NOT remove, alter' $chk brand "$r"
r=$(rc nologo-cure); sed -i 's/Section 9.3 applies/nothing applies/' "$r/LICENSE" "$r/rc4/LICENSE"; expect_msg "clause drops the cure and termination link" 'lacks required-logo wording: Section 9.3 applies' $chk brand "$r"
r=$(rc nologo-must); sed -i 's/MUST show/may show/' "$r/LICENSE" "$r/rc4/LICENSE"; expect_msg "clause is no longer mandatory" 'lacks required-logo wording: MUST show' $chk brand "$r"
r=$(rc nologo-opt); printf '\nShowing the logo is optional.\n' >> "$r/ADOPTION.md"; expect_msg "adoption doc calls the logo optional" 'ADOPTION.md calls the logo optional' $chk brand "$r"
r=$(rc nologo-opt2); sed -i 's/## Brand identity (required)/## Brand identity (optional)/' "$r/docs/adoption-standard.md"; expect_msg "adoption standard heading says optional" 'does not say the brand identity is required' $chk brand "$r"
r=$(rc nologo-notreq); sed -i 's/Required: show and keep the NOVA INC. logo/Show and keep the NOVA INC. logo/' "$r/ADOPTION.md"; expect_msg "ADOPTION step is not marked required" 'ADOPTION.md does not say the logo is required' $chk brand "$r"
r=$(rc nologo-tpl); sed -i 's|https://raw.githubusercontent.com/segz7448/NSAL/main/assets/nova-inc-logo.svg|https://example.invalid/logo.svg|' "$r/templates/adoption-notice.txt"; expect_msg "adoption notice template lacks the logo" 'templates/adoption-notice.txt does not carry the required logo' $chk brand "$r"
r=$(rc nologo-tpl2); rm "$r/templates/readme-license-section.md"; expect_msg "README license section template missing" 'missing required file templates/readme-license-section.md' $chk required "$r"
r=$(rc nologo-ex); sed -i 's|https://raw.githubusercontent.com/segz7448/NSAL/main/assets/nova-inc-logo.svg|https://example.invalid/logo.svg|' "$r/examples/independent-adoption/README.md"; expect_msg "example adoption README lacks the logo" 'examples/independent-adoption/README.md does not carry the required logo' $chk brand "$r"
r=$(rc nologo-tool); rm "$r/tools/nsal-logo.sh"; expect_msg "logo tool missing" 'tools/nsal-logo.sh missing' $chk brand "$r"
r=$(rc rc3-changed); printf '\nextra\n' >> "$r/rc3/LICENSE"; expect_msg "preserved RC3 text edited" 'checksum mismatch for .*rc3/LICENSE' $chk records "$r"
r=$(rc rc3-label); sed -i '2s/RC3/RC4/' "$r/rc3/LICENSE"; expect_msg "RC3 text relabelled" 'rc3/LICENSE line 2 does not state Version 1.0 RC3' $chk identity "$r"
r=$(rc rc4-svg); printf '<svg></svg>\n' >> "$r/LICENSE"; expect_msg "SVG inside the root LICENSE" 'LICENSE contains SVG markup' $chk brand "$r"
r=$(rc rc4-d16); sed -i '/^| D16 |/d' "$r/legal/LEGAL-DECISIONS.md"; expect_msg "decision D16 removed from the register" 'D16 appears 0 times' $chk registers "$r"
# ---- master correction pass 2026-12-05: default directory, branch inventory, workflow online mode, D14/RC4, pending decisions, release procedure, environment and API failures
expect "nsal-check.sh all with no directory argument uses the current directory (the documented command)" 0 bash -c 'cd "$0" && bash tools/nsal-check.sh all' "$(rc dflt)"
expect "nsal-check.sh usage without a command prints usage and exits 2" 2 $chk
out=$($chk 2>&1); echo "$out" | grep -q 'Live GitHub verification' && { pass=$((pass+1)); echo "PASS: usage text explains that live verification needs NSAL_ONLINE=1"; } || { failn=$((failn+1)); echo "TESTFAIL: usage text does not mention live verification"; }
r=$(rc inv-stale-main); sed -i '/^| `main` | /s/`[0-9a-f]\{40\}`/`7f54fc4e58a88be6ca4f6fda48c1c00df9432815`/' "$r/GOVERNANCE.md"; expect_msg "branch inventory: main row names a stale commit" 'branch inventory records main at 7f54fc4' $vr "$r"
r=$(rc inv-count); sed -i 's/^51 branches exist/24 branches exist/' "$r/GOVERNANCE.md"; expect_msg "branch inventory: stated count differs from the rows" 'states 24 branches but lists 51' $vr "$r"
r=$(rc inv-dup); grep -m1 '^| `directive-v2` |' "$r/GOVERNANCE.md" > "$tmp/dup-row"; sed -i '/^| `directive-v2` |/r '"$tmp/dup-row" "$r/GOVERNANCE.md"; expect_msg "branch inventory: duplicate branch row" "lists branch 'directive-v2' more than once" $vr "$r"
r=$(rc inv-nopr); sed -i '/^| `directive-v2` |/s/#2 merged/none/' "$r/GOVERNANCE.md"; expect_msg "branch inventory: branch with no pull request" "row for 'directive-v2' names no pull request" $vr "$r"
r=$(rc inv-none); sed -i 's/^## Branch inventory/## Branches/' "$r/GOVERNANCE.md"; expect_msg "branch inventory: section missing" "exactly one 'Branch inventory' section" $vr "$r"
r=$(rc inv-nomain); sed -i '/^| `main` | /d' "$r/GOVERNANCE.md"; expect_msg "branch inventory: no main row" 'no row for main' $vr "$r"
r=$(rc inv-live); m=$(mkapi liveok); expect "branch inventory: equals the live branch list (mocked API)" 0 $vr "$r" --fixtures "$m"
m=$(mkapi livenew); python3 - "$m/branches.json" <<'PYEOF'
import json, sys
d = json.load(open(sys.argv[1])); d.append({"name": "brand-new-branch"}); json.dump(d, open(sys.argv[1], "w"))
PYEOF
expect_msg "branch inventory: live branch missing from the inventory" "omits the live branch 'brand-new-branch'" $vr "$r" --fixtures "$m"
m=$(mkapi livegone); python3 - "$m/branches.json" <<'PYEOF'
import json, sys
d = [b for b in json.load(open(sys.argv[1])) if b["name"] != "directive-v2"]; json.dump(d, open(sys.argv[1], "w"))
PYEOF
expect_msg "branch inventory: listed branch no longer exists" "lists 'directive-v2', which does not exist on GitHub" $vr "$r" --fixtures "$m"
m=$(mkapi nobr); rm "$m/branches.json"; expect_msg "branch inventory: online without the branch list never succeeds" 'online verification could not be completed' $vr "$r" --fixtures "$m"
m=$(mkapi ratelimit); printf '{"message":"API rate limit exceeded for 203.0.113.1.","documentation_url":"https://docs.github.com/rest"}' > "$m/run.json"; expect_msg "online: GitHub API rate limit is reported as a failure" 'rate limit' $vr "$r" --fixtures "$m"
expect_msg "environment: invalid NSAL_MAX_COMMITS_AHEAD is rejected clearly" 'NSAL_MAX_COMMITS_AHEAD must be a non-negative whole number' env NSAL_MAX_COMMITS_AHEAD=abc python3 "$repo/tools/nsal-verify-record.py" "$r"
e="$tmp/empty-report"; mkdir -p "$e/legal"; : > "$e/legal/FINAL-AUDIT-REPORT.md"; expect_msg "empty input: an empty report has no current verification section" 'no current verification section' $vr "$e"
expect_msg "invalid file path: a repository directory that does not exist" 'FINAL-AUDIT-REPORT.md is missing' $vr "$tmp/does-not-exist"
r=$(rc wf-online); sed -i '/NSAL_ONLINE/d' "$r/.github/workflows/documentation-check.yml"; expect_msg "workflow: CI would silently verify offline (NSAL_ONLINE removed)" 'does not set NSAL_ONLINE=1' $chk workflow "$r"
r=$(rc wf-actions); sed -i '/^  actions: read/d' "$r/.github/workflows/documentation-check.yml"; expect_msg "workflow: actions read permission removed" 'lacks the read-only actions permission' $chk workflow "$r"
r=$(rc wf-assert); sed -i "s/live GitHub state (run, job, commit) verified/something else/g" "$r/.github/workflows/documentation-check.yml"; expect_msg "workflow: does not assert live verification in the log" 'does not assert that the log reports live verification' $chk workflow "$r"
r=$(rc wf-write); sed -i 's/^  actions: read/  actions: write/' "$r/.github/workflows/documentation-check.yml"; expect_msg "workflow: write permission is refused" 'suppresses failures or widens permissions' $chk workflow "$r"
r=$(rc d14-rc3); sed -i 's/the root `LICENSE` is the final NSAL 1.0 text/the root `LICENSE` is the NSAL RC3 text/' "$r/legal/LEGAL-DECISIONS.md"; expect_msg "RC3 versus RC4: D14 presents RC3 as the root LICENSE" 'D14 presents the RC3 text as the root LICENSE' $chk review3 "$r"
r=$(rc d14-op); sed -i 's/Operative today:\*\* NSAL 1.0/Operative today:** RC3/' "$r/legal/LEGAL-DECISIONS.md"; expect_msg "RC3 versus RC4: D14 does not say NSAL 1.0 is operative" 'D14 does not state that NSAL 1.0 is operative today' $chk review3 "$r"
r=$(rc d14-hist); sed -i 's/What the RC3 decision originally stated/What was said/' "$r/legal/LEGAL-DECISIONS.md"; expect_msg "RC3 versus RC4: the historical RC3 decision was erased" 'does not preserve what the RC3 decision originally stated' $chk review3 "$r"
r=$(rc rr-cand); sed -i 's/against the RC5 candidate/against the candidate/' "$r/legal/RELEASE-READINESS.md"; expect_msg "release readiness does not identify the RC5 candidate" 'does not identify the RC5 candidate' $chk review3 "$r"

# ---- CLA acceptance check (active mechanism)
r=$(rc cla-acc)
printf 'I accept the Nova Inc. Contributor License Agreement Version 1.0 (CLA.md SHA-256 %s)\n' "$(sha256sum "$r/CLA.md" | cut -d' ' -f1)" > "$tmp/body-ok.txt"
expect "CLA acceptance: valid statement passes" 0 bash "$repo/tools/cla-acceptance-check.sh" "$r" --author contributor1 --owner segz7448 --body-file "$tmp/body-ok.txt"
expect "CLA acceptance: owner pull request needs no statement" 0 bash "$repo/tools/cla-acceptance-check.sh" "$r" --author segz7448 --owner segz7448 --body-file /dev/null
expect_msg "CLA acceptance: missing statement fails" 'no CLA acceptance statement' bash "$repo/tools/cla-acceptance-check.sh" "$r" --author contributor1 --owner segz7448 --body-file /dev/null
printf 'I accept the Nova Inc. Contributor License Agreement Version 2.0 (CLA.md SHA-256 %s)\n' "$(sha256sum "$r/CLA.md" | cut -d' ' -f1)" > "$tmp/body-ver.txt"
expect_msg "CLA acceptance: wrong CLA version fails" 'does not name the current CLA version' bash "$repo/tools/cla-acceptance-check.sh" "$r" --author contributor1 --owner segz7448 --body-file "$tmp/body-ver.txt"
printf 'I accept the Nova Inc. Contributor License Agreement Version 1.0 (CLA.md SHA-256 %s)\n' "0000000000000000000000000000000000000000000000000000000000000000" > "$tmp/body-sha.txt"
expect_msg "CLA acceptance: wrong CLA checksum fails" 'does not name the current CLA.md SHA-256' bash "$repo/tools/cla-acceptance-check.sh" "$r" --author contributor1 --owner segz7448 --body-file "$tmp/body-sha.txt"
ACC="bash $repo/tools/cla-acceptance-check.sh $r --author contributor1 --owner segz7448 --body-file"
SHA=$(sha256sum "$r/CLA.md" | cut -d' ' -f1)
S="I accept the Nova Inc. Contributor License Agreement Version 1.0 (CLA.md SHA-256 $SHA)"
printf 'I have read the Nova Inc. Contributor License Agreement Version 1.0 (CLA.md SHA-256 %s)\n' "$SHA" > "$tmp/b-read.txt"
expect_msg "CLA acceptance: reading the CLA without accepting it fails" 'no CLA acceptance statement' $ACC "$tmp/b-read.txt"
printf '> %s\n' "$S" > "$tmp/b-quote.txt"
expect_msg "CLA acceptance: a quoted statement does not count" 'no CLA acceptance statement' $ACC "$tmp/b-quote.txt"
printf '%s\r\n' "$S" > "$tmp/b-crlf.txt"
expect "CLA acceptance: statement with CRLF line ending passes" 0 $ACC "$tmp/b-crlf.txt"
printf 'Thanks.\n\n%s.\n' "$S" > "$tmp/b-period.txt"
expect "CLA acceptance: statement with a trailing period among other text passes" 0 $ACC "$tmp/b-period.txt"
printf '%s and I may change my mind\n' "$S" > "$tmp/b-trail.txt"
expect_msg "CLA acceptance: extra words after the statement fail" 'not exactly the required statement' $ACC "$tmp/b-trail.txt"
printf 'I accept the Nova Inc. Contributor License Agreement Version 1.05 (CLA.md SHA-256 %s)\n' "$SHA" > "$tmp/b-v105.txt"
expect_msg "CLA acceptance: Version 1.05 is not Version 1.0" 'does not name the current CLA version' $ACC "$tmp/b-v105.txt"
printf '%s\nI do not accept the CLA.\n' "$S" > "$tmp/b-neg.txt"
expect_msg "CLA acceptance: a statement that declines acceptance is ambiguous and fails" 'ambiguous' $ACC "$tmp/b-neg.txt"
printf '%s\nI accept the Nova Inc. Contributor License Agreement Version 1.0 (CLA.md SHA-256 %s)\n' "$S" "0000000000000000000000000000000000000000000000000000000000000000" > "$tmp/b-conf.txt"
expect_msg "CLA acceptance: a second conflicting statement fails" 'not exactly the required statement' $ACC "$tmp/b-conf.txt"
expect "CLA acceptance: missing author argument exits 2" 2 bash "$repo/tools/cla-acceptance-check.sh" "$r" --body-file /dev/null
expect_msg "CLA acceptance: missing CLA.md fails" 'CLA.md missing' bash "$repo/tools/cla-acceptance-check.sh" "$tmp" --author contributor1 --owner segz7448 --body-file /dev/null
r=$(rc rr-rc3); printf '\nAssessed 2026-12-05 assessed against the RC3 candidate.\n' >> "$r/legal/RELEASE-READINESS.md"; expect_msg "release readiness still assesses RC3 as current" 'still assesses the RC3 candidate as current' $chk review3 "$r"
r=$(rc pend-missing); rm "$r/legal/OWNER-DECISIONS-PENDING.md"; expect_msg "pending decisions document missing" 'missing required file legal/OWNER-DECISIONS-PENDING.md' $chk required "$r"
r=$(rc pend-d1); sed -i '/^| 1 |/s/BLOCKED/DECIDED/g;/^| 1 |/s/PENDING OWNER DECISION/DECIDED/g' "$r/legal/OWNER-DECISIONS-PENDING.md"; expect_msg "pending decisions: a decision marked decided without the owner" 'does not list Decision 1' $chk review3 "$r"
r=$(rc pend-d3); sed -i '/^| 3 |/s/ANSWERED 2026-12-05/UNDECIDED/' "$r/legal/OWNER-DECISIONS-PENDING.md"; expect_msg "pending decisions: Decision 3 not recorded as answered" 'does not record Decision 3 as answered' $chk review3 "$r"
r=$(rc pend-d8); sed -i '/^| 8 |/s/phonemsg-01M94BX0CMBJYA99ZSQX75831Y/phonemsg-00000000000000000000000000/' "$r/legal/OWNER-DECISIONS-PENDING.md"; expect_msg "pending decisions: Decision 8 answered without the owner message" 'does not record Decision 8 as answered' $chk review3 "$r"
r=$(rc rel-proc); sed -i 's/Release authentication procedure/Release notes/; s/NOT executed/executed/' "$r/docs/release-integrity.md"; expect_msg "release authentication procedure missing or presented as executed" 'lacks the release authentication procedure' $chk review3 "$r"
r=$(rc rel-key); printf '\nA signing key was created and the release has been signed.\n' >> "$r/docs/release-integrity.md"; expect_msg "release document claims a key or signature exists" 'claims a signature or key exists' $chk review3 "$r"
r=$(rc cla-d3); sed -i 's/Decision 3/the question/g' "$r/docs/cla-acceptance-process.md"; expect_msg "CLA process document does not record Decision 3" 'does not record Decision 3' $chk review3 "$r"
r=$(rc cla-active); printf '\nThe CLA is now active and all contributors have signed it.\n' >> "$r/CLA.md"; expect_msg "CLA documentation implies the CLA is active" 'FAIL' $chk cla "$r"
r=$(rc ex-missing); rm "$r/examples/fork-and-attribution/README.md"; expect_msg "fork and attribution example missing" 'missing required file examples/fork-and-attribution/README.md' $chk required "$r"
r=$(rc sf-jerry); sed -i 's/JERRY/JANE/' "$r/legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md"; expect_msg "support framework: Jerry illustration altered" 'does not contain the required Jerry illustration' $chk support "$r"
r=$(rc sf-crime); sed -i 's/is not automatically a criminal offence/is a crime/' "$r/legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md"; expect_msg "support framework: criminal liability overstated" 'does not say an alleged violation is not automatically a criminal offence' $chk support "$r"
r=$(rc sf-tmpl); sed -i 's/Official Nova License Documentation Request/Request/' "$r/legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md"; expect_msg "support framework: request template missing" 'lacks the example documentation request' $chk support "$r"
r=$(rc sf-attr); sed -i 's/Original author: Jerry/Original author: someone/' "$r/legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md"; expect_msg "support framework: attribution example altered" 'lacks the example attribution notice' $chk support "$r"
r=$(rc sf-false); sed -i 's/announces that Alex created the original project/announces something/' "$r/legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md"; expect_msg "support framework: false ownership example altered" 'lacks the incorrect and correct false ownership example' $chk support "$r"
r=$(rc sf-decision); sed -i 's/OWNER-DECISIONS-PENDING.md/OWNER-DECISIONS.md/g' "$r/legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md"; expect_msg "support framework: pending decisions not linked" 'does not link the pending owner decisions' $chk support "$r"
r=$(rc lic-touch); printf '\n' >> "$r/rc4/LICENSE"; expect_msg "operative license edited (rc4/LICENSE): checksum no longer matches" 'checksum mismatch|differs from' $chk records "$r"
r=$(rc lic-root); printf '\n' >> "$r/LICENSE"; expect_msg "operative license edited (root LICENSE) while rc4/LICENSE is unchanged" 'checksum mismatch|differs from' $chk records "$r"
r=$(rc lic-rc2); printf '\n' >> "$r/versions/rc2/LICENSE"; expect_msg "historical RC2 license edited" 'checksum mismatch' $chk records "$r"
r=$(rc lic-missing); rm "$r/rc4/LICENSE"; expect_msg "missing license file (rc4/LICENSE)" 'missing|No such file|FAIL' $chk records "$r"
r=$(rc badckt); expect_msg "invalid checksum argument is rejected" 1 $chk checksum "$r/LICENSE" 0000
# ---- ownership and verification status (rectification pass 2026-12-06)
expect "ownership status passes on the repository" 0 $chk ownership "$repo"
r=$(rc own-ns); sed -i '0,/COMPLETED within the ownership verification/s//NOT SUPPLIED/' "$r/legal/OWNERSHIP-EVIDENCE.md"; expect_msg "ownership evidence says NOT SUPPLIED" 'presents completed ownership evidence as outstanding' $chk ownership "$r"
r=$(rc own-open); printf '\nRows stay open until evidence exists.\n' >> "$r/legal/OWNERSHIP-EVIDENCE.md"; expect_msg "ownership evidence says rows stay open" 'presents completed ownership evidence as outstanding' $chk ownership "$r"
r=$(rc own-nv); sed -i '0,/| Reference not recorded here. Verified (owner-confirmed 2026-12-05) |/s//| Not verified |/' "$r/legal/OWNERSHIP-EVIDENCE.md"; expect_msg "ownership evidence row Not verified" 'marks a current row Not verified' $chk ownership "$r"
r=$(rc own-nostat); sed -i 's/ are COMPLETED\./ are under review./' "$r/legal/OWNERSHIP-EVIDENCE.md"; expect_msg "ownership evidence drops the COMPLETED status" 'does not record the ownership verification as COMPLETED' $chk ownership "$r"
r=$(rc reg-missing); rm "$r/legal/VERIFICATION-EVIDENCE-REGISTER.md"; expect_msg "verification register missing" 'ownership status record missing: legal/VERIFICATION-EVIDENCE-REGISTER.md' $chk ownership "$r"
r=$(rc reg-pending); sed -i '0,/| VER-NSAL-004 | Legal review by a licensed attorney | COMPLETED, LEGALLY REVIEWED/s//| VER-NSAL-004 | Legal review by a licensed attorney | PENDING/' "$r/legal/VERIFICATION-EVIDENCE-REGISTER.md"; expect_msg "register row pending" 'not COMPLETED or VERIFIED' $chk ownership "$r"
r=$(rc reg-dup); sed -i 's/VER-NSAL-005/VER-NSAL-004/' "$r/legal/VERIFICATION-EVIDENCE-REGISTER.md"; expect_msg "register repeats an ID" 'repeats an ID' $chk ownership "$r"
r=$(rc reg-regno); printf '\nTrademark registration number: 9876543.\n' >> "$r/legal/VERIFICATION-EVIDENCE-REGISTER.md"; expect_msg "register invents a registration number" 'registration or bar number the record does not support' $chk ownership "$r"
r=$(rc reg-col); sed -i 's/| Verifier |/| Person |/' "$r/legal/VERIFICATION-EVIDENCE-REGISTER.md"; expect_msg "register lacks the Verifier column" 'lacks the column Verifier' $chk ownership "$r"
r=$(rc own-readme); sed -i 's/transfers no ownership/transfers ownership/' "$r/README.md"; expect_msg "README drops the no-transfer statement" 'does not say adopting NSAL transfers no ownership' $chk ownership "$r"
r=$(rc own-notice); printf '\nOwnership: Not verified.\n' >> "$r/NOTICE"; expect_msg "NOTICE says ownership not verified" 'presents ownership as unverified' $chk ownership "$r"
# ---- release status (master correction round 2, 2026-12-06)
expect "release status passes on the repository" 0 $chk releasestatus "$repo"
r=$(rc rel-gov); printf '\nNo tags exist (API: 0 tags, 0 releases).\n' >> "$r/GOVERNANCE.md"; expect_msg "GOVERNANCE says no tags exist" 'says no tag or release exists although nsal-1.0 is published' $chk releasestatus "$r"
r=$(rc rel-gate); sed -i '0,/no signing key and no signature exist;/s//no key, no signature, no tag, no release;/' "$r/legal/RELEASE-READINESS.md"; expect_msg "Gate I says no tag, no release" 'says no tag or release exists although nsal-1.0 is published' $chk releasestatus "$r"
r=$(rc rel-readme); printf '\nNo release or tag exists.\n' >> "$r/README.md"; expect_msg "README says no release or tag exists" 'says no tag or release exists although nsal-1.0 is published' $chk releasestatus "$r"
r=$(rc rel-hist); printf '\nHistorical record: no release exists at the time of this note.\n' >> "$r/GOVERNANCE.md"; expect "historical no-release wording stays accepted" 0 $chk releasestatus "$r"
# ---- occurrence register (master correction round 2, 2026-12-06)
expect "occurrence register passes on the repository" 0 $chk occurrence "$repo"
r=$(rc occ-miss); python3 - "$r" <<'PY'
import json,sys
p=sys.argv[1]+"/legal/occurrence-register.json"; j=json.load(open(p)); j["files"]=[f for f in j["files"] if f["path"]!="README.md"]; json.dump(j,open(p,"w"))
PY
expect_msg "register lacks a tracked file (README.md)" 'tracked file missing from the register: README.md' $chk occurrence "$r"
r=$(rc occ-ghost); python3 - "$r" <<'PY'
import json,sys
p=sys.argv[1]+"/legal/occurrence-register.json"; j=json.load(open(p)); j["files"].append({"path":"ghost.md","treatment":"current-document","reason":"x","bytes":1,"occurrences":[]}); json.dump(j,open(p,"w"))
PY
expect_msg "register lists an untracked path" 'register lists a path that is not tracked: ghost.md' $chk occurrence "$r"
r=$(rc occ-dup); python3 - "$r" <<'PY'
import json,sys
p=sys.argv[1]+"/legal/occurrence-register.json"; j=json.load(open(p)); j["files"].append(j["files"][0]); json.dump(j,open(p,"w"))
PY
expect_msg "register lists a path twice" 'register lists a path twice' $chk occurrence "$r"
r=$(rc occ-json); printf '{ not json' > "$r/legal/occurrence-register.json"; expect_msg "register JSON is malformed" 'does not parse' $chk occurrence "$r"
r=$(rc occ-schema); printf '{ "a": ' > "$r/templates/cla-acceptance-record.schema.json"; expect_msg "tracked schema JSON is malformed" 'tracked JSON file does not parse: templates/cla-acceptance-record.schema.json' $chk occurrence "$r"
r=$(rc occ-empty); : > "$r/FAQ.md"; expect_msg "a tracked document is empty" 'tracked file is empty: FAQ.md' $chk occurrence "$r"
r=$(rc occ-new); printf '\nThe owner decision is still pending and unresolved.\n' >> "$r/FAQ.md"; expect_msg "new unreviewed status wording is not in the register" 'occurrence not in the register' $chk occurrence "$r"
r=$(rc occ-gone); sed -i '0,/^\(.*\)[Nn]one\(.*\)$/{//d}' "$r/docs/adoption-standard.md"; expect_msg "a registered occurrence disappears" 'no longer exists|differs from the tree|occurrence not in the register' $chk occurrence "$r"
r=$(rc occ-stray); printf '\nSee finding R3-14.\n' >> "$r/FAQ.md"; expect_msg "defect id outside the register range" 'defect identifier outside DD-1..14 / R3-1..13: R3-14' $chk occurrence "$r"
r=$(rc occ-dd); sed -i '0,/^| DD-5 |/s//| DD-5x |/' "$r/legal/DRAFTING-DEFECTS.md"; expect_msg "defect register loses DD-5" 'DD-5 appears 0 times in the defect register' $chk occurrence "$r"
r=$(rc occ-link); printf '\nSee [gone](docs/does-not-exist.md).\n' >> "$r/FAQ.md"; expect_msg "broken relative link added" 'broken|does not exist|no such' $chk all "$r"
echo "passed=$pass failed=$failn"
[ "$failn" = 0 ]
