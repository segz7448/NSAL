# Release readiness assessment (gates A to L)

Assessed 2026-12-04 against the master engineering directive. A failed gate stays failed. **NSAL 1.0 is not ready for release.** No tag or release exists and none may be created without the owner's explicit authorization.

| Gate | Requirement | Result | Why |
|---|---|---|---|
| A | Legal architecture coherent and documented | FAIL | Documented in docs/legal-architecture.md, but 14 open drafting defects. |
| B | Commercial and noncommercial boundaries precise | FAIL | Matrix written; rows 14, 21, 25 are Open (DD-1 to DD-3). |
| C | Copyright ownership for adopters and contributors | PARTIAL | Rules stated (docs/adoption-standard.md); DD-4 and DD-9 open; Nova's own title unverified (D2). |
| D | Redistribution rights and restrictions consistent | FAIL | Binary and sublicensing wording missing (DD-5). |
| E | Contributor protection transparent and auditable | FAIL | CLA drafted; no acceptance mechanism (D6). |
| F | Patent and trademark boundaries defined and reviewed | FAIL | Defined in writing; not reviewed; marks not cleared (D10, D12). |
| G | Termination and liability consistent and reviewed | FAIL | Drafted; not reviewed; DD-12. |
| H | Repository security controls implemented and verified | PARTIAL | Some verified (GOVERNANCE.md); approvals, required checks, signing, backup not done. |
| I | Release can be independently authenticated | FAIL | No tag, no signature, no release. Checksum of rc2 recorded only. |
| J | Independent developers can adopt without Nova taking ownership | PARTIAL | Standard and checklist exist; DD-9 means the copied text names Nova. |
| K | Documentation understandable and consistent | PARTIAL | Cross-checked by script (tools/nsal-check.sh); not read by an outside reader. |
| L | Qualified external legal review obtained | FAIL | Not obtained. |

## Review levels (never treat the first two as the last three)

1. Internal drafting review: done in this pass.
2. Technical repository review: done by script and settings pages, see tests below.
3. Independent legal review: not done.
4. Formal legal approval: not done.
5. Official publication: not done, not authorized.
