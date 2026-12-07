# RC5: items blocked by missing source material

## Current status (updated 2026-12-06, final correction pass): active register

Resolved, no longer blocked (kept below as history):

- Acceptance at submission: placed in [CLA.md](../CLA.md) Section 5 from the owner's wording.
- Voluntary pool provision: placed in CLA.md Section 7 from the owner's revised wording (10% aggregate maximum, no individual monetary cap, exactly six months, voluntary, applicable Licensor or rights holder).
- Commercial permission: the owner decided to keep CLA.md Sections 3(b) and 3(c) (Nova Inc.'s commercial relicensing and sublicensing as part of the project). The earlier noncommercial-only terms were not applied.

## Owner-Approved Contributor Pool Terms

Confirmed by the owner on 2026-12-06 (owner message phonemsg-01M969ZTPN0TDCJWD561M7NR7V). Only these boundaries are agreed, and they are preserved exactly as agreed in both repositories wherever their contributor terms apply:

- Maximum aggregate pool: exactly 10%.
- Duration: exactly six months.
- No individual allocation cap.
- Participation and distribution are voluntary.
- No automatic payment obligation.

The agreed boundaries are not widened, narrowed, converted or rewritten, the pool is not made mandatory, and the existing license provisions (including NSAL's commercial relicensing permission in CLA.md Sections 3(b) and 3(c)) are not weakened.

## Outstanding Pool Administration Definitions

The owner did not supply the following definitions and explicitly kept them open for a separate owner decision. Each row explains what the missing definition controls; these are explanations of unresolved decisions, not proposed legal terms. No rule, formula, cap, date or procedure is invented for any of them.

| # | Undefined term | What it controls | Where it would go |
|---|---|---|---|
| 1 | Eligible licensing income | Identifies which receipts enter the pool calculation | CLA.md Section 7 or a separate sharing document |
| 2 | Qualifying contribution records | Identifies what evidence establishes a qualifying contribution | Same |
| 3 | Contributor eligibility | Identifies who may participate | Same |
| 4 | Allocation formula | Determines how the aggregate pool is divided (no individual cap exists) | Same |
| 5 | Administration procedure | Identifies who maintains records and calculates allocations | Same |
| 6 | Expiry and distribution mechanics | Explains what happens when the six-month period ends | Same |
| 7 | Commencement (start date mechanics) | Identifies when the six-month period begins and how it is counted | Same |
| 8 | Definition of rights holder | CLA.md Section 7 uses "rights holder"; LICENSE defines only "Licensor" | CLA.md Section 7 |

Status distinction: **LEGAL APPROVAL: COMPLETED** (the recorded attorney review milestone, [LEGAL-REVIEW.md](LEGAL-REVIEW.md)); **POOL ADMINISTRATION: PARTIALLY SPECIFIED** (the owner-approved boundaries above are in force in CLA.md Section 7; the administration definitions above stay open by owner decision). These gaps do not claim that the attorney review or the overall legal approval failed. If the owner decides not to activate or administer the optional pool, the existing legal terms are preserved and that decision is recorded separately.

Owner decision, answered 2026-12-05: the CLA is activated for new submissions (OWNER-DECISIONS-PENDING.md Decision 3). Earlier RC5-era records said it was not in force; that was true then and is historical. No acceptance record exists.

## History: the register as written before the owner's wording arrived

Everything below this line is a historical record of the state before the owner supplied the contributor terms and pool text. Its "Blocked" and "None" entries describe that earlier state, not the current one. The current state is the section above.

Update 2026-12-05 (later): the owner decided to keep CLA.md 3(b) and 3(c) and asked for the acceptance mechanism and revised pool text to be added. Acceptance at submission and the pool text are now in CLA.md Sections 5 and 7. The undefined pool terms below remain Blocked by missing source material.

Update 2026-12-05: the owner supplied the contributor terms (four sections) and the voluntary income-sharing pool text (seven sections). Both are stored verbatim in [RC5-CONTRIBUTOR-TERMS-APPROVED-TEXT.md](RC5-CONTRIBUTOR-TERMS-APPROVED-TEXT.md), prepared locally and not placed in operative text. Items 1 and 2 below now have source text awaiting placement; item 3 has the revised pool wording (10% aggregate maximum, no individual cap, six-month period) but still lacks the definition of eligible licensing income, the qualifying contribution records, the allocation method, eligible contributors, the period start and the expiry rules; item 4 is open for those terms.

Status for every item below as written before that update: **Blocked by missing source material.** The RC5 directive (Sections 3 to 5) requires the exact attorney-approved wording and forbids inventing definitions, caps, expiry periods, formulas or payment terms. A search of all tracked files at main `72ab383` and of the owner's messages from 2026-12-04 to 2026-12-05 found no such wording. The only mention is in the directive itself, which gives no cap amounts, no expiry period and no weighting definition.

| # | Missing text | Where it would go | What exists now |
|---|---|---|---|
| 1 | Noncommercial-only contributor terms (contributions subject to them; commercial use needs a separate signed agreement) | CLA.md Section 3; LICENSE 6.1; docs/contributor-rights.md | CLA.md 3(c) lets Nova include a Contribution in commercial agreements as part of the project (RC3-era text, status not in force). It conflicts with the directive and is left unchanged, not rewritten |
| 2 | Acceptance at submission (exact mechanism and wording) | CLA.md Section 5; docs/cla-acceptance-process.md; templates/cla-acceptance-record.md and schema; tools/cla-record-check.py | A record format with identity, repository, CLA version and checksum, time, pull request and authority fields. It is described as adopted but not active. No wording ties acceptance to the moment of submission |
| 3 | Voluntary income-sharing terms: the owner's voluntary election, the 10% pool, the income base, contribution-size allocation, caps, expiry, record keeping, treatment of contributors with no eligible allocation | A new section in CLA.md or a separate sharing document | None |
| 4 | The exact approved definitions that control items 1 to 3 | Same places | None |

Not done because of this: no sharing text, no allocation formula, no cap or expiry value, no calculator and no tests for sections 10B and 10C of the directive. Tests for those would need the approved formula and boundaries. Section 10B (acceptance tests) was limited to the existing record validator, see AUDIT-2.md.

To close: supply the approved wording, cap amounts and expiry period. Until then RC5 contains no contributor-sharing terms.
