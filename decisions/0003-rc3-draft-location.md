# ADR 0003: where RC3 lives while it is a draft

Historical record. Status: superseded in part on 2026-12-04. The owner answered "Yes" to making RC3 the root `LICENSE` (iMessage, 2026-12-04 4:29 AM PST). The original draft-location record follows, then the outcome.

- RC2 remains the root `LICENSE` and is also preserved at `versions/rc2/LICENSE` (sha256 `ba43cca7ace104f517513cb7cd77ed57d159790e2ce4817ca2dde972bb295f39`).
- RC3 is at `rc3/LICENSE`. It is a candidate, not a release. No tag exists.
- The workflow still verifies the root LICENSE against the recorded RC2 checksum and separately verifies `rc3/LICENSE` against the RC3 checksum recorded in CHANGELOG.md.
- Making RC3 the root `LICENSE` is a separate owner decision. It would be a new commit that moves the RC2 checksum guard to `versions/rc2/LICENSE`. History is never rewritten and the published rc2 text is never edited.

## Outcome (owner decision, 2026-12-04)

- The root `LICENSE` is now the RC3 text, byte-identical to `rc3/LICENSE` (sha256 `602cc2ecf25ad1d9c3f36752b030515b04c9f2f3483453a1c6cf63dab1d394bc`). `rc3/LICENSE` stays as a preserved identical copy so existing links keep working.
- RC2 is the historical baseline at `versions/rc2/LICENSE` (sha256 `ba43cca7ace104f517513cb7cd77ed57d159790e2ce4817ca2dde972bb295f39`). The RC2 text was never edited. Git history is not rewritten.
- The RC2 checksum guard moved from the root `LICENSE` to `versions/rc2/LICENSE`. The root `LICENSE` and `rc3/LICENSE` are both guarded against the RC3 checksum, and `tools/nsal-check.sh` also fails if they differ.
- This does not make RC3 a release. No tag and no release exist. At the time of this decision legal review was pending and the decisions in legal/LEGAL-DECISIONS.md were open. Historical: later the same day the owner decided D0 to D15 (D1 and D2 as declarations) and waived counsel review; independent legal review has still not been done. The checksum above is the RC3 text at this decision; the current checksum is `7999a7ee096f6d8dccf39b70b52de7cd8193876ee1e92b7bd16be42e2667a319` (see CHANGELOG.md).
