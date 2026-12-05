#!/usr/bin/env bash
# Build a reproducible release-candidate archive of the adopter-facing files from a commit.
# Usage: bash tools/make-release-archive.sh [COMMIT] [OUTDIR]
# The same commit always gives the same archive bytes (fixed tar order and mtime, gzip -n).
# This script creates no tag, no release and no signature.
set -euo pipefail
commit=${1:-HEAD}; out=${2:-.}
full=$(git rev-parse --verify "$commit^{commit}")
short=${full:0:7}
name="NSAL-1.0-RC5-source-$short"
paths=(LICENSE rc5/LICENSE CLA.md README.md ADOPTION.md CHANGELOG.md COMPLIANCE-GUIDE.md COPYRIGHT-AND-ATTRIBUTION.md COMMERCIAL-LICENSE.md CODE_OF_CONDUCT.md CONTRIBUTING.md FAQ.md GOVERNANCE.md NOTICE NSAL-CREDITS.md PATENT-POLICY.md REDISTRIBUTION-GUIDE.md SECURITY.md TRADEMARK-POLICY.md VERSIONING.md docs templates assets legal/CHECKSUMS.txt legal/RELEASE-READINESS.md rc4 rc3 versions)
mkdir -p "$out"
git archive --format=tar --prefix="$name/" "$full" -- "${paths[@]}" | gzip -n -9 > "$out/$name.tar.gz"
( cd "$out" && sha256sum "$name.tar.gz" > SHA256SUMS )
tar -tzf "$out/$name.tar.gz" | grep -v '/$' | sed "s|^$name/||" | sort > "$out/$name.files.txt"
echo "commit $full"
echo "archive $out/$name.tar.gz"
cat "$out/SHA256SUMS"
echo "files $(wc -l < "$out/$name.files.txt")"
