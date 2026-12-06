# Release archive and checksums (procedure; first used for the NSAL 1.0 release)

Status: **procedure only.** The current text is NSAL 1.0 (root `LICENSE`); the RC5 candidate is preserved at `rc5/LICENSE`. Tag `nsal-1.0` and the unsigned GitHub release NSAL 1.0 exist (2026-12-05); no signature exists, and none is created by this procedure.

## What the script does

`tools/make-release-archive.sh [COMMIT] [OUTDIR]` builds `NSAL-1.0-RC5-source-<short commit>.tar.gz` from the adopter-facing files of one commit: the root `LICENSE`, `rc5/LICENSE`, `CLA.md`, the README, adoption, compliance, attribution, notice, credits, policy and versioning documents, `docs/`, `templates/`, `assets/`, `legal/CHECKSUMS.txt`, `legal/RELEASE-READINESS.md` and the preserved `rc4/`, `rc3/` and `versions/` texts. It leaves out the internal audit notes, tests and tools. It also writes `SHA256SUMS` and a file list.

The same commit always gives the same archive bytes (git archive order and commit time, `gzip -n`). Run it twice and compare with `cmp` to check.

## How to verify an archive

1. Clone the repository fresh and check out the recorded commit.
2. Run `bash tools/make-release-archive.sh <commit> /tmp/out` and compare `/tmp/out/SHA256SUMS` with the published `SHA256SUMS`.
3. Run `sha256sum -c SHA256SUMS` in the folder that holds the downloaded archive.
4. Extract it and confirm `LICENSE` and `rc5/LICENSE` are byte-identical and match the hash in [legal/CHECKSUMS.txt](../legal/CHECKSUMS.txt).

## Limits

An archive hash shows integrity only. It does not show who made the file, because no signing key exists ([release-integrity.md](release-integrity.md)). The published archive `NSAL-1.0.tar.gz` (tag `nsal-1.0`) is the NSAL 1.0 release archive, unsigned and checked by SHA-256 only. A later archive needs the release gates in [legal/RELEASE-READINESS.md](../legal/RELEASE-READINESS.md) and the owner's written release instruction.
