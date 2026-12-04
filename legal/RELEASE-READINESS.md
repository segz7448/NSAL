# Release readiness assessment (gates A to L)

Assessed 2026-12-04 against the RC3 directive (RC3 draft, not RC2). A failed gate stays failed. **NSAL 1.0 is not ready for release.** No tag or release exists and none may be created without the owner's explicit authorization.

| Gate | Requirement | Result | Why |
|---|---|---|---|
| A | Legal architecture coherent and documented | FAIL | RC3 text and docs/legal-architecture.md exist. 2 RC2 defects stay open (DD-8, DD-10) and 10 new R3 findings are open. No counsel confirmation. |
| B | Commercial and noncommercial boundaries precise | FAIL | Matrix rewritten for RC3 (35 rows); rows 11, 29, 32, 33 are Open (R3-4, R3-6, R3-8, D9) and D8 is undecided. |
| C | Copyright ownership for adopters and contributors | PARTIAL | Section 5 split by owner (docs/copyright-ownership.md); DD-4 and DD-9 addressed in draft only; R3-5 open; Nova's own title unverified (D2). |
| D | Redistribution rights and restrictions consistent | FAIL | DD-5 addressed in draft (Sections 2.2, 4); R3-3 and R3-7 open; no counsel review. |
| E | Contributor protection transparent and auditable | FAIL | CLA redrafted; acceptance process designed but not implemented (D6, D7); R3-2 open. |
| F | Patent and trademark boundaries defined and reviewed | FAIL | Defined in writing; not reviewed; marks not cleared (D10, D12). |
| G | Termination and liability consistent and reviewed | FAIL | Drafted; not reviewed; DD-12. |
| H | Repository security controls implemented and verified | PARTIAL | Some verified (GOVERNANCE.md); approvals, required checks, signing, backup not done. |
| I | Release can be independently authenticated | FAIL | No tag, no signature, no release. Checksum of rc2 recorded only. |
| J | Independent developers can adopt without Nova taking ownership | PARTIAL | Universal text names no Licensor (DD-9 addressed in draft); example and fixtures test adoption without Nova's contact; D14 open. |
| K | Documentation understandable and consistent | PARTIAL | Cross-checked by tools/nsal-check.sh and tests/run-tests.sh; not read by an outside reader. |
| L | Qualified external legal review obtained | FAIL | Not obtained. |

## Review levels (never treat the first two as the last three)

1. Internal drafting review: done in this pass.
2. Technical repository review: done by script and settings pages, see tests below.
3. Independent legal review: not done.
4. Formal legal approval: not done.
5. Official publication: not done, not authorized.

Gate summary for RC3: 0 PASS, 4 PARTIAL (C, H, J, K), 8 FAIL (A, B, D, E, F, G, I, L). NSAL 1.0 is not ready for release. No tag or release exists.
