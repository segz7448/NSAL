# Legal review status and checklist

**Status of NSAL 1.0 RC3: Release Candidate. Drafted, not legally reviewed, not approved, not published.** Internal AI-assisted drafting review is not independent legal review.

No lawyer has reviewed this text. Drafting here is by the project's tooling and owner direction, not legal advice.

## Release gates

| Gate | Status |
|---|---|
| 1 Legal text completed | Drafted (RC3 candidate at rc3/LICENSE), not final |
| 2 Ownership verified | Open (D2) |
| 3 Commercial terms verified | Open |
| 4 Contributor framework reviewed | Drafted, no acceptance mechanism (D6, D7) |
| 5 Legal audit completed | Not done. Only a self-check exists (legal/SCENARIOS.md, repository checks) |
| 6 Governing law and venue decided | Open (D3 to D5) |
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
- Enforceability of terms without a decided governing law (Section 12)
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

Additional counsel questions for RC3: ownership split in Section 5, the narrow patent trigger (7.2), acceptance by use (12.7), the D8 and D9 alternatives, and the ten R3 findings (R3-1 to R3-10) in [DRAFTING-DEFECTS.md](DRAFTING-DEFECTS.md).
