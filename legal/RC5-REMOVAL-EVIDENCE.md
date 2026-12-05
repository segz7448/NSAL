# RC5 removal evidence: OSI and SPDX

Scope: the owner's RC5 directive (section 6) removes OSI and SPDX from operative content. This record lists every remaining match found by a case-insensitive search of the working tree (`grep -rniE 'OSI\b|Open Source Initiative|SPDX'`, excluding `.git`) and why it stays. A match that stays is history, a test fixture, or the checker that enforces the removal. None is an operative statement, requirement, claim, badge or identifier.

Only change to `LICENSE`: the OSI and SPDX denial lines were removed from the status paragraph (see [RC4-TO-RC5.md](RC4-TO-RC5.md)). No operative license term changed.

| File | Match | Why it stays |
|---|---|---|
| `rc4/LICENSE` | RC4 status paragraph | Preserved RC4 text, byte-identical to the RC4 record. History. |
| `rc3/LICENSE` | RC3 status paragraph | Preserved RC3 text. History. |
| `versions/rc2/LICENSE` | RC2 status paragraph | Preserved RC2 text. History. |
| `legal/LEGAL-REVIEW-RC4-HISTORICAL.md` | Two reference URLs | Preserved RC4 review document, labelled historical. |
| `legal/RELEASE-READINESS-RC4-HISTORICAL.md` | Website record row | Preserved RC4 readiness document, labelled historical. |
| `legal/RC4-TO-RC5.md` | Description of the removed paragraph | The change record must name what was removed. |
| `legal/FINAL-AUDIT-REPORT.md` | Two lines in a quoted RC3-era check output | Historical record of an earlier check run. |
| `CHANGELOG.md` | One RC4-era entry (limits line) | Dated history of the RC4 pass. |
| `tools/nsal-check.sh` | `obsolete` and `identity` checks | The checker enforces the removal and so must name the terms. |
| `tests/run-tests.sh` | Fixtures | Negative fixtures that prove the checker rejects OSI and SPDX text. |

Removed or reworded in this pass: `LICENSE` and `rc5/LICENSE` status paragraph, the denial lines in README, FAQ, ADOPTION, VERSIONING, NOTICE, docs and templates, the "OSI approved" row and the "OSI-licensed" phrase in `legal/LICENSE-COMPATIBILITY.md`, the "OSI page" label in `legal/COMPARATIVE-ANALYSIS.md`, and the registry wording in `legal/GAP-ANALYSIS.md`. The checks `tools/nsal-check.sh obsolete` and `identity` fail if OSI or SPDX text returns to an operative file.
