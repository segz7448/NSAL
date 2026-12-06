# Outstanding risks register

In the Status column, Open means the risk remains. It does not mean an owner decision is missing: D0 to D16 are all decided or declared (2026-12-04).

| ID | Risk | Likelihood / impact (internal guess) | Mitigation | Status |
|---|---|---|---|---|
| R1 | Legal review of the text: recorded as completed and passed (owner statement of 2026-12-05, [LEGAL-REVIEW.md](LEGAL-REVIEW.md)); the repository did not conduct the review and cannot independently verify it. | Medium / High | Independent confirmation of the review record if wanted. | Recorded mitigated |
| R2 | Ownership of the NSAL text and Nova marks: verification is recorded as completed (owner-confirmed 2026-12-05, [OWNERSHIP-EVIDENCE.md](OWNERSHIP-EVIDENCE.md)); the evidence stays private. | Low / High | Keep the private evidence current. | Recorded mitigated |
| R3 | Nova Inc. entity type, jurisdiction and address are not stated in the public record (D1). Ownership verification itself is completed (owner-confirmed 2026-12-05). | Low / Low | Owner may add the administrative fields to the public record if wanted. | Open (administrative field only) |
| R4 | Governing law and venue are the owner's choice (Delaware, D3 to D5) and enforceability is untested (D11). | Medium / Medium | Counsel review (waived by the owner). | Decided, unreviewed |
| R5 | Commercial Use boundary disputes (DD-1 to DD-3, addressed in the RC3 text, now NSAL 1.0). | Medium / High | Legal review recorded as completed and passed (owner-sourced record, [LEGAL-REVIEW.md](LEGAL-REVIEW.md)); a court may still read a boundary differently. | Recorded mitigated |
| R6 | Binary redistribution and sublicensing (DD-5, addressed in the RC3 text, now NSAL 1.0). | Medium / Medium | Legal review recorded as completed and passed (owner-sourced record, [LEGAL-REVIEW.md](LEGAL-REVIEW.md)). | Recorded mitigated |
| R7 | The CLA acceptance process is active for new submissions from 2026-12-05 (the `cla` check is a required check on protect-main since 2026-12-06) and no acceptance record exists; contributions cannot be relicensed until a valid record exists (DD-6). | High if external PRs arrive / Medium | Process, workflow and validator in force. Without a valid record a contribution is NSAL only and the CLA rights are not claimed. | Open |
| R8 | Patent termination trigger (DD-7, D10: the narrow trigger stands). | Medium / Medium | Legal review recorded as completed and passed (owner-sourced record, [LEGAL-REVIEW.md](LEGAL-REVIEW.md)). | Recorded mitigated |
| R9 | Single maintainer: no second reviewer, account compromise risk. | Medium / High | Second maintainer; 2FA audit; backup mirror. | Open |
| R10 | No signing key; release authenticity cannot be shown. | Certain until fixed / Medium | Choose signing method (docs/release-integrity.md). | Open |
| R11 | Required status checks not enforced. | Medium / Low | `check` (documentation-check job) was made a required status check on protect-main on 2026-12-04 and read back through the rules API. `cla` was added as a second required check on 2026-12-06 (GOVERNANCE.md). | Mitigated |
| R12 | Adopters copy Nova-specific wording into their own license (DD-9). | Medium / Medium | Split clean adopter text. | Open |
| R13 | Enforceability in any given country is unknown. | Certain / Unknown | Counsel by jurisdiction. | Open |
| R14 | Fake "official" repositories or emails impersonating Nova. | Medium / Medium | Publish verification steps; one official repository. | Partly mitigated by docs only |
| R15 | The RC3-era text (now NSAL 1.0) is untested in court; R3-1 to R3-13 were closed by owner decision (2026-12-04) and a legal review is recorded as completed and passed (owner-sourced record, [LEGAL-REVIEW.md](LEGAL-REVIEW.md)). | High / High | None beyond use; only litigation tests a text. | Open (court test only) |
| R16 | Commercial advantage and donation boundaries (R3-1, R3-4, D9) may chill legitimate noncommercial use or let commercial use through. | Medium / Medium | D9 is decided (Alternative A); legal review recorded as passed (owner-sourced record, [LEGAL-REVIEW.md](LEGAL-REVIEW.md)); the boundary effect remains a policy risk. | Open |
| R17 | RC3 root LICENSE, its identical copy at rc3/LICENSE and the RC2 baseline at versions/rc2/LICENSE coexist; a reader may pick the wrong file. | Medium / Medium | ADR 0003, README and VERSIONING state which is which; tool flags stale references. | Mitigated by documentation |
