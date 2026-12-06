# Rectification report (ownership, legal verification, trademark and documentation), 2026-12-06

Scope: NSAL repository only (segz7448/NSAL, Nova Source Available License 1.0, copyright owner Nova Inc., official website https://license.novamail.store, contact osh@novamail.store). NASL is a separate repository and was not touched. Starting point: main `0868aedfcaa626a1c8fb591ca4b0510438f5a622`, CI green, no open pull request, tag `nsal-1.0` at `7a77600` (unchanged by this pass).

Authority: the owner's master rectification prompt of 2026-12-06 (iMessage phonemsg-01M95DTCGVM7PAZDKZDGFSZ49Q) and the owner's earlier statements of 2026-12-05. The completed matters are recorded as the owner confirmed them. No evidence, name, number, date or URL was invented. No operative license text, CLA term, checksum pin, tag or release was changed.

## A. What was already correct before this pass

Earlier passes of 2026-12-05 and 2026-12-06 (PR #38 to #44) had already: recorded the attorney review as completed (LEGAL-REVIEW.md), recorded Decisions 4 to 8 as answered (OWNER-DECISIONS-PENDING.md), replaced the preliminary trademark record with a status page (TRADEMARK-RESEARCH.md), removed the "recorded, not independently verified" sentence from CLA.md line 5, set D1 to D14 and D12 as DECIDED, and made README, RELEASE-READINESS Gates C and F, and the check scripts say the same.

## B. Findings and corrections

| ID | File | Section | Original wording | Problem | Correction | Validation | Final status |
|---|---|---|---|---|---|---|---|
| F-01 | legal/OWNERSHIP-EVIDENCE.md | Introduction | "No evidence below has been supplied. Rows stay open until evidence exists" | Presented completed ownership evidence as outstanding | Introduction rewritten: ownership, public, independent, legal, trademark and publisher authority verification COMPLETED (owner-confirmed 2026-12-05); no confidential document published | `nsal-check ownership`, fixtures own-ns, own-open, own-nostat | RESOLVED |
| F-02 | legal/OWNERSHIP-EVIDENCE.md | Roles table | Author "Unverified (D2)"; License steward "Unverified"; Authorized legal representative "Unverified"; publisher "entity details not supplied" | Contradicted the completed verification | Each role restated separately with its current position; Adopting project owner and Contributor roles added; adopters keep their own ownership | same | RESOLVED |
| F-03 | legal/OWNERSHIP-EVIDENCE.md | Evidence register table | 12 rows "NOT SUPPLIED" with "Not verified"; two rows "legal ownership unverified" | Completed matters shown as outstanding | Each row now "COMPLETED" with the one absent field named as "reference not recorded here" | fixtures own-nv | RESOLVED |
| F-04 | legal/OWNERSHIP-EVIDENCE.md | Consistency of the entity name | "said its details and ownership basis are unverified" | Stale | Rewritten; states the administrative gap (entity type, jurisdiction, address not stated) without reversing the verification | read back | RESOLVED |
| F-05 | legal/LEGAL-DECISIONS.md | D1 current wording | "say entity details are unverified" | Stale | Reworded to the administrative gap and the completed verification | stalestatus, ownership | RESOLVED |
| F-06 | legal/LEGAL-DECISIONS.md | D2 current wording and consequences | "ownership basis unverified; marks claimed"; "unverified claims may be false statements" | Stale | Reworded: ownership verification completed; marks trademarked, clearance completed and publicly verified (D12) | read back | RESOLVED |
| F-07 | legal/OWNER-DECISIONS-PENDING.md | Status line | "Status: PENDING OWNER DECISION" for the whole page | Implied that Decisions 3 to 8 were pending | States that only Decisions 1 and 2 (possible new license wording) are pending | read back | RESOLVED |
| F-08 | legal/OWNER-DECISIONS-PENDING.md | Decisions 4 to 8, row 6 | "holds the preliminary web search only" | TRADEMARK-RESEARCH.md is now a status page | "is the trademark status page" | read back | RESOLVED |
| F-09 | legal/RELEASE-READINESS.md | Gate F evidence | "is the preliminary web search only" | Same | Same | read back | RESOLVED |
| F-10 | legal/RISK-REGISTER.md | R3 | "Nova Inc. entity details not supplied", High / High | Overstated; ownership verification is completed | Reworded as an administrative field only, Low / Low | registers check | RESOLVED |
| F-11 | README.md | Current status | No pointer to the register; no statement that adoption transfers no ownership | Public status incomplete | Added register and report links, official website, contact, no-transfer and no-lawyer statements | `nsal-check ownership` | RESOLVED |
| F-12 | legal/VERIFICATION-EVIDENCE-REGISTER.md | new | none existed | No central evidence register | Created: 8 verifications with the required columns; absent references named, not invented | `nsal-check ownership` | RESOLVED |
| F-13 | tools/nsal-check.sh, tests/run-tests.sh | validators | No check for contradictory ownership status | Gap | Added `ownership` check (in `all`) and 11 fixtures that fail on NOT SUPPLIED, rows-stay-open, Not verified, dropped COMPLETED, missing register, pending row, repeated ID, invented registration number, missing column, dropped no-transfer statement, NOTICE "Not verified" | run-tests.sh | RESOLVED |
| F-14 | legal/FULL-REPOSITORY-AUDIT.md, legal/FILE-AUDIT-MATRIX.md | inventory | 104 files | Two files added | Counts and rows updated to 106 | `nsal-check inventory` | RESOLVED |

## C. Negative-status search and classification

Search over every tracked file (case-insensitive): the phrases in the prompt, plus variants (not verified, not established, not provided, unverified, unconfirmed, pending, awaiting, not supplied, blocked, unregistered, owner-declared, by declaration). Classes: A outdated status, B historical, C genuine missing administrative information, D genuine unresolved technical issue, E negative legal provision that stays, F test fixture, G correct as is.

| Group of files | Class | Action |
|---|---|---|
| legal/OWNERSHIP-EVIDENCE.md, LEGAL-DECISIONS.md D1 and D2, OWNER-DECISIONS-PENDING.md, RELEASE-READINESS.md Gate F, RISK-REGISTER.md R3 | A | Corrected (F-01 to F-10) |
| CHANGELOG.md, legal/RELEASE-READINESS-RC4-HISTORICAL.md, legal/LEGAL-REVIEW-RC4-HISTORICAL.md, legal/FULL-REPOSITORY-AUDIT.md, legal/GAP-ANALYSIS.md, legal/BASELINE-REPORT.md, legal/AUDIT-1.md, legal/AUDIT-2.md, legal/FINAL-AUDIT-REPORT.md, legal/FINAL-POST-RELEASE-AUDIT.md, legal/RC*-TO-RC*.md, legal/SCENARIOS*.md | B | Kept as dated records; already labelled historical; not rewritten |
| Entity type, jurisdiction and address of Nova Inc. (OWNERSHIP-EVIDENCE.md, NOTICE, GOVERNANCE.md, CLA.md, docs/international-considerations.md, R3) | C | Kept as the single administrative gap; stated without reversing the verification |
| Pool terms not defined (RELEASE-READINESS.md, RC5-BLOCKED-SOURCE-MATERIAL.md, CLA.md Section 7 notes); Gate E PARTIAL; required status check for the `cla` job; backup mirror; signing key waived | C and D | Kept; genuine open items outside ownership and legal status |
| Decisions 1 and 2 (possible new LICENSE wording) | C | Kept as the only pending owner decisions |
| LICENSE, rc3, rc4, rc5 and versions/rc2 license texts (for example "pending" or "unverified" in legal provisions, Section 8.3 trademark restrictions) | E | Unchanged, checksums pinned |
| tools/nsal-check.sh, tools/nsal-verify-record.py, tests/run-tests.sh | F | Fixtures keep the negative wording they test |
| Remaining current documents (README, GOVERNANCE, docs/*, COMMERCIAL-LICENSE "unverified senders") | G | Correct as written (security guidance, branch records, self-declared conformance) |

## D. Items that cannot be resolved from the record

None blocks the confirmed status. These are administrative fields the owner may add if wanted: the exact legal name, entity type, jurisdiction and address of Nova Inc.; a non-sensitive reference for each verification in the register; the verifier names beyond the attorney the owner named; any trademark registration number, office and date. Also open and unrelated to ownership: the pool term definitions (owner), the required `cla` status check (ruleset change by the owner), Decisions 1 and 2.

## E. Audit one: implementation verification (run 2026-12-06 on the changed tree before the pull request)

- Read back every changed file: README.md, legal/OWNERSHIP-EVIDENCE.md, legal/LEGAL-DECISIONS.md (D1, D2), legal/OWNER-DECISIONS-PENDING.md, legal/RELEASE-READINESS.md, legal/RISK-REGISTER.md, legal/FULL-REPOSITORY-AUDIT.md, legal/FILE-AUDIT-MATRIX.md, tools/nsal-check.sh, tests/run-tests.sh, and the two new files.
- Repeated the negative-status search over every tracked file. Every remaining hit in a current document is class B, C, E or G in section C.
- `bash tools/nsal-check.sh all .` (offline mode): no FAIL, one note that the run-to-commit binding was not compared with the GitHub API offline.
- `bash tests/run-tests.sh .`: 420 passed, 0 failed (409 existing fixtures and 11 new ownership fixtures, each failing fixture checked for its intended message).
- CI `documentation-check` on the pull request is the certification run and is recorded in the CHANGELOG entry after it completes.

## F. Audit two: independent regression review (run after audit one, from the resulting tree)

- Repository-wide search repeated from the final tree: no current document calls a completed ownership, legal review, legal approval, trademark or publisher authority matter outstanding. Remaining negative wording is historical (CHANGELOG, HISTORICAL files, dated audits), a genuine administrative gap (entity type, jurisdiction and address), a genuine open item (pool terms, required `cla` status check, Decisions 1 and 2), a security statement (unverified senders), or a legal provision.
- legal/OWNERSHIP-EVIDENCE.md read from beginning to end: no sentence says ownership is both confirmed and unconfirmed.
- Operative texts: SHA-256 of LICENSE (`d55d1b8d...`), rc3/LICENSE (`7999a7ee...`), rc4/LICENSE (`c155e50f...`), rc5/LICENSE (`78647f2d...`) and versions/rc2/LICENSE (`ba43cca7...`) match legal/CHECKSUMS.txt, and `git diff` shows no change to any of them, to NOTICE or to CLA.md.
- No completed legal or ownership process was reopened and no historical record was rewritten.
- Tag `nsal-1.0` (`7a77600`) and the release were not touched.
