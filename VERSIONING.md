# Versioning and Verification

Format: `MAJOR.MINOR` (NSAL 1.0, 1.1, 2.0). Tags: `nsal-1.0`, `nsal-1.1`, `nsal-2.0`.

- **MAJOR:** material change to permissions, restrictions, termination, commercial rights or other substantive terms.
- **MINOR:** corrections and clarifications that do not materially change rights. If a change affects legal meaning, it is MAJOR.

## Immutability

A published version is never edited. A defect is fixed in a new version with a new tag and an explanation in [CHANGELOG.md](CHANGELOG.md). Tags are protected once rulesets are enabled (see [GOVERNANCE.md](GOVERNANCE.md) for current status). A new version never overrides a license already granted. Adopters stay on the version named in their notice until they change it.

## Records kept per version

Canonical text, version, publication date, commit SHA, tag, SHA-256 checksum, changelog entry, legal review status.

## Verify your copy


```text
sha256sum LICENSE   # candidate RC5 (root)
sha256sum rc5/LICENSE   # candidate RC5 (identical preserved copy)
sha256sum rc4/LICENSE   # previous candidate RC4, unchanged
sha256sum rc3/LICENSE   # previous candidate RC3, unchanged
sha256sum versions/rc2/LICENSE   # historical baseline
```

Compare the result with the checksum recorded for that tag in CHANGELOG.md, and compare the file against the same tag at https://github.com/segz7448/NSAL. A checksum shows the text matches. It does not prove who owns or wrote it.

GitHub may show a custom license as "Other".

## Current status

No release exists. NSAL 1.0 RC5 (root `LICENSE`, identical copy at `rc5/LICENSE`) is the current candidate; RC4 (`rc4/LICENSE`) and RC3 (`rc3/LICENSE`) are earlier candidates, kept unchanged; RC2 (`versions/rc2/LICENSE`) is the historical baseline and is never edited. No tag has been created. See [legal/LEGAL-REVIEW.md](legal/LEGAL-REVIEW.md) for the legal review milestone and [legal/RELEASE-READINESS.md](legal/RELEASE-READINESS.md) for release gates.
