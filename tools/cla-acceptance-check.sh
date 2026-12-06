#!/usr/bin/env bash
# CLA acceptance check for pull requests (active for new submissions from 2026-12-05).
# Activated under the master prompt section 5.2 (owner message phonemsg-01M948800A8K6MFEJPNMKDC4B7;
# Decision 3 in legal/OWNER-DECISIONS-PENDING.md). See docs/cla-acceptance-process.md.
#
# Usage: cla-acceptance-check.sh <repo-dir> --author LOGIN --owner LOGIN [--body-file FILE]
#
# A pull request from the repository owner needs no statement: the CLA binds
# contributors to the owner. Any other author's pull request body must carry:
#   I accept the Nova Inc. Contributor License Agreement Version X.Y (CLA.md SHA-256 <checksum>)
# with the version and checksum recomputed from the CLA.md in the tree being checked.
# The check records the GitHub account, the statement, the version and the checksum.
# It does not prove legal identity, employer authority or consent beyond the statement.
set -u
d=${1:?repo dir}; shift
author=""; owner=""; body=""
while [ $# -gt 0 ]; do
  case "$1" in
    --author) author=$2; shift 2;;
    --owner) owner=$2; shift 2;;
    --body-file) body=$(cat "$2"); shift 2;;
    *) echo "FAIL: unknown argument $1"; exit 2;;
  esac
done
[ -f "$d/CLA.md" ] || { echo "FAIL: CLA.md missing"; exit 1; }
[ -n "$author" ] && [ -n "$owner" ] || { echo "FAIL: --author and --owner are required"; exit 2; }
if [ "$author" = "$owner" ]; then
  echo "ok: pull request author $author is the repository owner; the CLA binds contributors to the owner, so no acceptance statement is required from the owner"
  exit 0
fi
sha=$(sha256sum "$d/CLA.md" | cut -d' ' -f1)
ver=$(head -1 "$d/CLA.md" | grep -oE 'Version [0-9]+\.[0-9]+' | head -1)
[ -n "$ver" ] || { echo "FAIL: CLA.md does not carry a Version X.Y marker in its first line"; exit 1; }
echo "$body" | grep -q 'I accept the Nova Inc. Contributor License Agreement' || { echo "FAIL: the pull request body has no CLA acceptance statement (expected: 'I accept the Nova Inc. Contributor License Agreement $ver (CLA.md SHA-256 $sha)')"; exit 1; }
echo "$body" | grep -qF "$ver" || { echo "FAIL: the acceptance statement does not name the current CLA version ($ver)"; exit 1; }
echo "$body" | grep -qF "$sha" || { echo "FAIL: the acceptance statement does not name the current CLA.md SHA-256 ($sha)"; exit 1; }
echo "ok: CLA acceptance statement present ($ver, CLA.md SHA-256 $sha). This records the GitHub account only, not legal identity or employer authority."
