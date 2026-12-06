# Cross-repository matrix: NSAL and NASL

Historical snapshot (prepared 2026-12-05; the NASL side was not re-read in the 2026-12-06 round, and the NASL rows below describe NASL as it was then; each repository's own CHANGELOG and rectification report carry its current state). Prepared 2026-12-05 for Part 5 of the owner master prompt. NSAL is `segz7448/NSAL` at main `db4c2650b201402aa8f50ccc86bb7987cbcbfce0` plus this local pass. NASL is `segz7448/NASL`, read only, at `1c1ace5d318a63761a5f31ede6b7fe9da94cf1b4`. Nothing in the NASL repository was changed by this pass. Statuses use the prompt's words.

The two licenses stay separate. NASL stays NASL and NSAL stays NSAL. This matrix compares documents, not license text, and it is not legal advice or a legal review.

| Topic | NSAL (this repository) | NASL (read only) | Status |
| --- | --- | --- | --- |
| Operative text | `LICENSE` and `rc4/LICENSE` are the RC4 candidate, unchanged by this pass | `LICENSE` is NASL Version 1.0 | VERIFIED |
| Legal review | Completed; reviewer: Caleb Williams, law firm APEX, 15 years of experience; review date: 2026-12-05; jurisdiction: Delaware; see [LEGAL-REVIEW.md](LEGAL-REVIEW.md) | Completed; recorded in the NASL repository, which carries its own record | RECORDED |
| Attribution preservation | Section 4.1(b), notices kept | Section 4(c) and 4(d), notices kept | VERIFIED, both support documents say the same |
| Credit the original owner | No separate credit condition beyond the notices | No separate credit condition beyond the notices | VERIFIED |
| False claim of ownership | Section 9.1 lists it as an example of a violation; Section 11.6 lets the steward give notice | No false-ownership condition in the text; the NASL framework (Section 7) says a false claim does not remove the notice conditions | VERIFIED, difference is stated, not smoothed over |
| Nova identity or logo | Required-logo condition, Section 11.4 (RC4) | Section 4(e) and the Nova identity display paragraph | VERIFIED, different mechanisms |
| Commercial use | Section 3, written Commercial Agreement | Section 2, allowed without approval | VERIFIED, intended difference |
| Support and enforcement document | `legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md`, 14 sections | `docs/support-and-enforcement-framework.md`, refers to NSAL 1.0 RC4 | VERIFIED, no contradiction found |
| Pending owner decisions | `legal/OWNER-DECISIONS-PENDING.md`, Decisions 1 to 8 | Not read for this pass; the other agent owns NASL | NOT APPLICABLE here, PARTIAL across repositories until the NASL side reports |
| Sponsor link | None added | NASL change report says the sponsor link waits for the owner's handle | PARTIAL, waiting for the owner |
| CLA | CLA in force for new submissions from 2026-12-05 (Decision 3 answered); no acceptance record exists | Not changed by this pass | VERIFIED for NSAL only |

## Contradiction search

Method: grep of both clones for `RC4`, `RC3`, `false claim`, `attribution`, `CLA`, `sponsor`, `lawyer` and `Decision`, then a read of the hits that mention the other license. Result: the only NASL pages that name NSAL are the README, FAQ, decision register, change report, validation page and the support framework. The NASL framework cites NSAL Section 4.1 and "NSAL 1.0 RC4", both of which match this repository. No page in either repository was found that calls RC3 the current NSAL text, other than documents deliberately marked as RC3-era analysis.

Limit: this is a text search and a read of hits, not a legal review. The NASL side is covered by its own agent.
