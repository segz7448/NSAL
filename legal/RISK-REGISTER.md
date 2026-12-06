# Outstanding risks register

In the Status column, Open means the risk remains. It does not mean an owner decision is missing: D0 to D16 are all decided or declared (2026-12-04).

| ID | Risk | Likelihood / impact (internal guess) | Mitigation | Status |
|---|---|---|---|---|
| R1 | No lawyer has reviewed the text. | High / High | Commission review before 1.0. | Open |
| R2 | Ownership of the NSAL text and Nova marks is recorded in D2 and D12. | Medium / High | Document authorship; name search by counsel. | Open |
| R3 | Nova Inc. entity type, jurisdiction and address are not stated in the public record (D1). Ownership verification itself is completed (owner-confirmed 2026-12-05). | Low / Low | Owner may add the administrative fields to the public record if wanted. | Open (administrative field only) |
| R4 | Governing law and venue are the owner's choice (Delaware, D3 to D5) and enforceability is untested (D11). | Medium / Medium | Counsel review (waived by the owner). | Decided, unreviewed |
| R5 | Ambiguous Commercial Use definition (DD-1 to DD-3). | Medium / High | RC3 draft addresses it; counsel review still needed. | Open |
| R6 | Binary redistribution and sublicensing unclear (DD-5). | Medium / Medium | RC3 draft addresses it; counsel review still needed. | Open |
| R7 | The CLA acceptance process is active for new submissions from 2026-12-05 (the `cla` check is a required check on protect-main since 2026-12-06) and no acceptance record exists; contributions cannot be relicensed until a valid record exists (DD-6). | High if external PRs arrive / Medium | Process, workflow and validator in force. Without a valid record a contribution is NSAL only and the CLA rights are not claimed. | Open |
| R8 | Wide patent termination trigger (DD-7, D10). | Medium / Medium | Counsel review. | Open |
| R9 | Single maintainer: no second reviewer, account compromise risk. | Medium / High | Second maintainer; 2FA audit; backup mirror. | Open |
| R10 | No signing key; release authenticity cannot be shown. | Certain until fixed / Medium | Choose signing method (docs/release-integrity.md). | Open |
| R11 | Required status checks not enforced. | Medium / Low | `check` (documentation-check job) was made a required status check on protect-main on 2026-12-04 and read back through the rules API. | Mitigated |
| R12 | Adopters copy Nova-specific wording into their own license (DD-9). | Medium / Medium | Split clean adopter text. | Open |
| R13 | Enforceability in any given country is unknown. | Certain / Unknown | Counsel by jurisdiction. | Open |
| R14 | Fake "official" repositories or emails impersonating Nova. | Medium / Medium | Publish verification steps; one official repository. | Partly mitigated by docs only |
| R15 | New RC3 text is untested in court and unreviewed; RC3 findings R3-1 to R3-13 closed by owner decision, not by counsel. | High / High | Counsel review of DRAFTING-DEFECTS.md. | Open |
| R16 | Commercial advantage and donation boundaries (R3-1, R3-4, D9) may chill legitimate noncommercial use or let commercial use through. | Medium / Medium | D9 is decided (Alternative A); counsel review not done. | Open |
| R17 | RC3 root LICENSE, its identical copy at rc3/LICENSE and the RC2 baseline at versions/rc2/LICENSE coexist; a reader may pick the wrong file. | Medium / Medium | ADR 0003, README and VERSIONING state which is which; tool flags stale references. | Mitigated by documentation |
