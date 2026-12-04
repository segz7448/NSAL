#!/usr/bin/env bash
# Deterministic fixtures for tools/nsal-check.sh. Builds each fixture in a temp dir.
# Usage: bash tests/run-tests.sh [repo-dir]    (default: the repository containing this script)
set -u
repo=${1:-$(cd "$(dirname "$0")/.." && pwd)}
chk="bash $repo/tools/nsal-check.sh"
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
pass=0; failn=0
expect() { # name expected-status command...
  name=$1; want=$2; shift 2
  out=$("$@" 2>&1); got=$?
  if [ "$got" = "$want" ]; then pass=$((pass+1)); echo "PASS: $name"; else failn=$((failn+1)); echo "TESTFAIL: $name (want $want got $got)"; echo "$out" | sed 's/^/    /'; fi
}
mk() { # name: a fresh good adopter project
  d="$tmp/$1"; mkdir -p "$d"; cp "$repo/rc3/LICENSE" "$d/LICENSE"
  printf 'Copyright (c) 2026 Alex Rivera\nLicensed under the Nova Source Available License (NSAL) version 1.0.\nCommercial licensing contact: alex@example.com\n' > "$d/NOTICE"
  printf '# Demo\nLicensed under NSAL version 1.0. Not OSI approved.\n' > "$d/README.md"
  echo "$d"
}
# ---- passing fixtures
g=$(mk good);                                       expect "good adopter notice" 0 $chk notice "$g"
g2=$(mk good-nova); printf 'Copyright (c) 2026 Nova Inc.\nCommercial licensing contact: osh@novamail.store\n' > "$g2/NOTICE"; expect "Nova-owned project may use Nova contact" 0 $chk notice "$g2"
g3=$(mk range-year); sed -i 's/2026/2024-2026/' "$g3/NOTICE"; expect "year range accepted" 0 $chk notice "$g3"
expect "spdx custom reference" 0 $chk spdx LicenseRef-NSAL-1.0
expect "checksum matches" 0 $chk checksum "$g/LICENSE" "$(sha256sum "$g/LICENSE" | cut -d' ' -f1)"
printf '[a](b.md)\n' > "$g/README.md"; touch "$g/b.md"; expect "relative link resolves" 0 $chk links "$g"
# ---- failing fixtures
d=$(mk no-license); rm "$d/LICENSE";                expect "missing LICENSE" 1 $chk notice "$d"
d=$(mk no-holder); printf 'Copyright (c) 2026\nCommercial licensing contact: a@example.com\n' > "$d/NOTICE"; expect "missing copyright holder" 1 $chk notice "$d"
d=$(mk bad-year); sed -i 's/2026/26/' "$d/NOTICE";  expect "invalid year" 1 $chk notice "$d"
d=$(mk year-1066); sed -i 's/2026/1066/' "$d/NOTICE"; expect "year out of range" 1 $chk notice "$d"
d=$(mk placeholder-contact); sed -i 's/alex@example.com/[CONTACT]/' "$d/NOTICE"; expect "placeholder contact" 1 $chk notice "$d"
d=$(mk placeholder-holder); printf 'Copyright (c) [YEAR] [COPYRIGHT HOLDER]\nCommercial licensing contact: a@example.com\n' > "$d/NOTICE"; rm "$d/README.md"; sed -i '/^  Copyright (c) \[YEAR\]/!b' "$d/LICENSE"; expect "placeholder holder in NOTICE" 1 $chk notice "$d"
d=$(mk template-only); rm "$d/NOTICE" "$d/README.md"; expect "only the LICENSE template placeholder (no real notice)" 1 $chk notice "$d"
d=$(mk wrong-version); sed -i 's/version 1.0/version 2.0/' "$d/NOTICE"; expect "wrong version in notice" 1 $chk notice "$d"
d=$(mk contradict); printf '# Demo\nLicensed under NSAL version 1.5.\n' > "$d/README.md"; expect "contradictory version references" 1 $chk version "$d"
d=$(mk nova-contact-adopter); sed -i 's/alex@example.com/osh@novamail.store/' "$d/NOTICE"; expect "Nova contact on independent adopter" 1 $chk notice "$d"
d=$(mk dupes); cp "$d/LICENSE" "$d/LICENSE.md";     expect "duplicate license files" 1 $chk dupes "$d"
d=$(mk broken-link); printf '[x](missing.md)\n' > "$d/README.md"; expect "broken relative link" 1 $chk links "$d"
expect "incorrect checksum" 1 $chk checksum "$g/LICENSE" 0000000000000000000000000000000000000000000000000000000000000000
expect "invalid custom license reference" 1 $chk spdx "NSAL-1.0"
expect "official-looking SPDX id rejected" 1 $chk spdx "NSAL-1.0-only"
d=$(mk missing-notice); rm "$d/NOTICE"; printf '# Demo\n' > "$d/README.md"; sed -i '/Copyright (c) \[YEAR\]/d' "$d/LICENSE"; expect "missing required notice" 1 $chk notice "$d"
# ---- repository-level fixtures
r="$tmp/repo"; mkdir -p "$r"; cp -r "$repo/." "$r/"; rm -rf "$r/.git"
expect "real repository: all checks" 0 $chk all "$r"
r1="$tmp/repo-missing-doc"; cp -r "$r" "$r1"; rm "$r1/legal/RC2-TO-RC3.md"; expect "missing required legal document" 1 $chk required "$r1"
r2="$tmp/repo-stale"; cp -r "$r" "$r2"; printf '\nThe current candidate is RC2.\n' >> "$r2/README.md"; expect "stale RC2 reference where RC3 required" 1 $chk stale "$r2"
r3="$tmp/repo-nova-in-license"; cp -r "$r" "$r3"; printf '\nContact osh@novamail.store\n' >> "$r3/rc3/LICENSE"; expect "Nova contact inside universal license text" 1 $chk contact-scope "$r3"
r4="$tmp/repo-rc3-changed"; cp -r "$r" "$r4"; printf '\nextra\n' >> "$r4/rc3/LICENSE"; expect "RC3 checksum record mismatch" 1 $chk records "$r4"
r5="$tmp/repo-rc2-changed"; cp -r "$r" "$r5"; printf '\nextra\n' >> "$r5/LICENSE"; expect "root LICENSE altered from recorded RC3 checksum" 1 $chk records "$r5"
r5b="$tmp/repo-rc2-archive-changed"; cp -r "$r" "$r5b"; printf '\nextra\n' >> "$r5b/versions/rc2/LICENSE"; expect "RC2 baseline archive altered" 1 $chk records "$r5b"
r5c="$tmp/repo-root-differs"; cp -r "$r" "$r5c"; printf '\nextra\n' >> "$r5c/LICENSE"; expect "root LICENSE differs from rc3 copy" 1 $chk all "$r5c"
r6="$tmp/repo-mit-words"; cp -r "$r" "$r6"; printf '\nPermission is granted, free of charge, to any person to sublicense, and/or sell copies.\n' >> "$r6/rc3/LICENSE"; expect "broad MIT-style grant words in NSAL text" 1 $chk grants "$r6/rc3/LICENSE"
r7="$tmp/repo-nova-in-template"; cp -r "$r" "$r7"; echo 'Commercial licensing contact: osh@novamail.store' >> "$r7/templates/copyright-notice.txt"; expect "Nova contact in adopter template" 1 $chk contact-scope "$r7"
echo "passed=$pass failed=$failn"
[ "$failn" = 0 ]
