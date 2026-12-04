# Release readiness assessment (gates A to L)

Reassessed 2026-12-04 by the audit pass against the RC3 candidate (starting commit `e9c18cb8cf0cefc38bc1e7c7e2886bc83e737e58`). A failed gate stays failed. **NSAL 1.0 is not ready for release.** No tag or release exists and none may be created without the owner's explicit authorization. No gate is marked passed, because every gate needs evidence that does not exist yet (counsel review, owner decisions, ownership evidence, signing).

| Gate | Requirement | Result | Evidence | Remaining action | Responsible role | Blocking dependency | Verified |
|---|---|---|---|---|---|---|---|
| A | Legal architecture coherent and documented | FAIL | RC3 text and docs/legal-architecture.md exist; registers reconciled and checked by script (14 DD, 13 R3). 2 RC2 defects open (DD-8, DD-10), 13 R3 findings open, none confirmed by counsel | Close defects with owner or counsel evidence | Counsel, owner | Gate L; decisions D1 to D14 | 2026-12-04 internal |
| B | Commercial and noncommercial boundaries precise | PARTIAL | Matrix (36 rows incl. 34b); boundary analysis written. Rows 11, 29, 32, 33, 34b decided by the owner 2026-12-04 (R3-4, R3-6, R3-8, R3-10, D8, D9); counsel has not reviewed the wording | Counsel review of the decided wording (waived by the owner, not done) | Counsel | none from the owner | 2026-12-04 internal |
| C | Copyright ownership for adopters and contributors | PARTIAL | Section 5 split by owner (docs/copyright-ownership.md); OWNERSHIP-EVIDENCE register built; R3-5 closed by owner decision; Nova's own title is the owner's declaration, not independently verified (D2) | Supply ownership evidence if independent verification is wanted | Owner, counsel | D1, D2 evidence | 2026-12-04 internal |
| D | Redistribution rights and restrictions consistent | FAIL | DD-5 addressed in draft (2.2, 4); analysis in INTEROPERABILITY-AND-REDISTRIBUTION.md; compatibility pairs all NOT ASSESSED (R3-3); R3-7 open | Counsel pair analysis and R3-7 advice | Counsel | Gate L | 2026-12-04 internal |
| E | Contributor protection transparent and auditable | FAIL | CLA draft, not in force. Acceptance process, schema, validator and checklist are drafted and tested but not active. No method or storage chosen. R3-2 open | Owner approves a method and private storage; counsel reviews CLA | Owner, counsel | D6, D7, D1 | 2026-12-04 internal |
| F | Patent and trademark boundaries defined and reviewed | FAIL | Defined in writing, not reviewed. Marks not cleared. Preliminary web search only (TRADEMARK-RESEARCH.md) | Counsel review of D10; formal trademark clearance | Counsel | D10, D12 | 2026-12-04 internal |
| G | Termination and liability consistent and reviewed | FAIL | Drafted; not reviewed (DD-12 addressed in draft) | Counsel review | Counsel | Gate L | 2026-12-04 internal |
| H | Repository security controls implemented and verified | PARTIAL | Rulesets protect-main and protect-release-tags verified through the public rulesets API; no required reviews, status checks or code owner review; no signing; no backup; bypass list unverified | Owner decisions on reviewers, required checks, signing key, backup mirror | Owner | D13 | 2026-12-04 rulesets via public API; other items from earlier signed-in check |
| I | Release can be independently authenticated | FAIL | No tag, no signature, no release. Checksums pinned in legal/CHECKSUMS.txt and CHANGELOG for integrity only | Choose signing method, create key, sign, test verification | Owner, release approver | Owner key supply | 2026-12-04 internal |
| J | Independent developers can adopt without Nova taking ownership | PARTIAL | Universal text names no Licensor; fixtures test adoption without Nova's contact; D14 (repository's own file license) open | Owner decides D14; outside reader test | Owner, counsel | D14 | 2026-12-04 internal |
| K | Documentation understandable and consistent | PARTIAL | Cross-checked by tools/nsal-check.sh and tests/run-tests.sh (links, anchors, versions, registers, claims); not read by an outside reader | Outside reader review | Owner | none technical | 2026-12-04 internal |
| L | Qualified external legal review obtained | FAIL | Not obtained | Commission independent review | Owner | Budget and counsel selection | 2026-12-04 internal |

## Review levels (separate; a lower level never stands in for a higher one)

| Level | Status |
|---|---|
| 1. Internal drafting review | Done in this pass and earlier passes (AI-assisted, not legal advice) |
| 2. Technical repository review | Done by script and public API reads. A passing script is not legal review |
| 3. Operational process implementation | CLA process drafted, not active; release signing and backup not implemented |
| 4. Owner decisions | D0 to D15 decided or declared by the owner on 2026-12-04 (D1 and D2 are declarations, not independently verified) |
| 5. Ownership evidence | Not supplied |
| 6. Trademark clearance | Not done; preliminary search only |
| 7. Independent legal review | Not done |
| 8. Formal legal approval | Not done |
| 9. Release authentication | Not possible yet (no key, no signature) |
| 10. Official publication | Not done, not authorized |

A checksum does not establish authenticity. A written CLA is not an operational acceptance process. A complete legal document does not establish ownership. A successful workflow does not authorize a release.

Gate summary for RC3: 0 PASS, 5 PARTIAL (B, C, H, J, K), 7 FAIL (A, D, E, F, G, I, L). NSAL 1.0 is not ready for release. No tag or release exists.
