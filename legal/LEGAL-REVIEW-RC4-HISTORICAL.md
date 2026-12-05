> **Historical record (RC4 era, 2026-12-05).** Preserved unchanged below this note for history. It predates the recorded attorney review milestone and the RC5 candidate. The current record is [LEGAL-REVIEW.md](LEGAL-REVIEW.md).

# Legal review status and checklist

Version note (2026-12-05): written for NSAL 1.0 RC3. The current candidate is RC4 (root LICENSE). RC4 differs from RC3 only in the header, 4.1(b), 9.1, 11.1 and new 11.4 to 11.6 ([RC3-TO-RC4.md](RC3-TO-RC4.md)); the Section 1 to 10 and 12 clauses cited here read the same in RC4 and the text of this document was not otherwise re-reviewed against RC4. Historical analysis, not legal review.

**Status of NSAL 1.0 (current candidate RC4; RC3 is the text this review was first written for): Release Candidate. Drafted, not legally reviewed, not approved, not published.** Internal AI-assisted drafting review is not independent legal review.

No lawyer has reviewed this text. Drafting here is by the project's tooling and owner direction, not legal advice.

## Release gates

| Gate | Status |
|---|---|
| 1 Legal text completed | Drafted (RC3 candidate at the root LICENSE, copy at rc3/LICENSE), not final |
| 2 Ownership verified | Owner-declared (D1, D2), not independently verified |
| 3 Commercial terms verified | Decided by the owner (D8, D9), not reviewed |
| 4 Contributor framework reviewed | Drafted; D6 and D7 decided by the owner, process not active |
| 5 Legal audit completed | Not done. Only a self-check exists (legal/SCENARIOS.md, repository checks) |
| 6 Governing law and venue decided | Decided by the owner for Nova (D3 to D5, 2026-12-04): Delaware law and courts; not reviewed |
| 7 Documentation consistency passed | See GOVERNANCE.md and the final report for checks run |
| 8 Repository security configured | See GOVERNANCE.md for verified state |
| 9 Release integrity verified | Not done. No tag, no signing, no release |
| 10 Nova Inc. approves publication | Not done |

## Review checklist for counsel

- Definition of Commercial Use, Permitted Personal Learning and Evaluation (rc3/LICENSE 1.10 to 1.13)
- Whether noncommercial limits conflict with the Open Source Definition claims (none are made)
- Ownership of modifications (Section 5) and derivative work boundaries (1.5, 5.8)
- Patent license and termination trigger (Section 7)
- Termination, cure window and downstream recipients (Section 9)
- Statutory carve-outs in the disclaimer (Section 10)
- Enforceability of Section 12 and of the owner's Delaware law and courts decision (D3 to D5) in each jurisdiction
- CLA: license vs assignment, relicensing disclosure, acceptance records
- Trademark claims and name clearance
- Whether public text copying (Section 11) is sufficiently protected

## Sources read for RC3 (2026-12-04)

Only MIT and Apache 2.0 were re-read for RC3 (see COMPARATIVE-ANALYSIS.md). Other sources listed in earlier passes are context and are not claimed as re-reviewed for RC3.

- Open Source Definition: https://opensource.org/osd
- SPDX License List: https://spdx.org/licenses/
- SPDX custom license references: https://spdx.github.io/spdx-spec/v2.3/other-licensing-information-detected/
- MIT: https://opensource.org/license/mit
- Apache-2.0: https://www.apache.org/licenses/LICENSE-2.0
- GitHub licensing guidance: https://docs.github.com/en/communities/setting-up-your-project-for-healthy-contributions/adding-a-license-to-a-repository

Questions for counsel if counsel is engaged. The owner closed D8, D9 and R3-1 to R3-13 by decision on 2026-12-04 and waived counsel review, so none of these is an open owner decision; they stay useful as the list a lawyer would check. Topics: ownership split in Section 5, the narrow patent trigger (7.2), acceptance by use (12.7), the D8 and D9 alternatives, and the thirteen R3 findings (R3-1 to R3-13) in [DRAFTING-DEFECTS.md](DRAFTING-DEFECTS.md).

Three further license questions (R3-11 to R3-13), kept as the original counsel questions. They are historical as questions: the owner closed them on 2026-12-04 and waived counsel review; R3-11 led to a text edit (9.1), R3-12 to a template field, R3-13 to no change. Questions as originally recorded:

1. **Section 5.4 and Section 9.1 (R3-11).** 5.4 makes licensing Original Modifications a condition of Distribution. 9.1 defines material breach by Sections 2, 4 and 8 only and does not name Section 5. Is that intended, and if not, what is the remedy? The owner decides the policy.
2. **Section 12.1 and the notice template (R3-12).** 12.1 refers to governing law, venue and dispute resolution in the Licensor's notice. templates/copyright-notice.txt has an optional governing law and venue line and no dispute resolution field. Should the template gain a field or 12.1 be narrowed? This ties to D3, D4 and D5.
3. **Section 7.1 and Commercial Agreements (R3-13).** The patent grant covers only uses the license permits, and Section 3 allows Commercial Use only under a Commercial Agreement. Should the license text say whether a Commercial Agreement includes patent permission? COMMERCIAL-LICENSE.md now tells requesters to have the agreement state it.
