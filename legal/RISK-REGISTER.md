# Outstanding risks register

| ID | Risk | Likelihood / impact (internal guess) | Mitigation | Status |
|---|---|---|---|---|
| R1 | No lawyer has reviewed the text. | High / High | Commission review before 1.0. | Open |
| R2 | Ownership of the NSAL text and Nova marks unverified (D2, D12). | Medium / High | Document authorship; name search by counsel. | Open |
| R3 | Nova Inc. legal entity unknown (D1). | High / High | Owner supplies registration details. | Open |
| R4 | No governing law, venue or acceptance clause (D3 to D5, D11). | High / Medium | Counsel decision. | Open |
| R5 | Ambiguous Commercial Use definition (DD-1 to DD-3). | Medium / High | rc3 redraft. | Open |
| R6 | Binary redistribution and sublicensing unclear (DD-5). | Medium / Medium | rc3 redraft. | Open |
| R7 | No CLA acceptance mechanism; contributions cannot be relicensed (DD-6, D6). | High if external PRs arrive / Medium | Do not merge external PRs until decided. | Open |
| R8 | Wide patent termination trigger (DD-7, D10). | Medium / Medium | Counsel review. | Open |
| R9 | Single maintainer: no second reviewer, account compromise risk. | Medium / High | Second maintainer; 2FA audit; backup mirror. | Open |
| R10 | No signing key; release authenticity cannot be shown. | Certain until fixed / Medium | Choose signing method (docs/release-integrity.md). | Open |
| R11 | Required status checks not enforced. | Medium / Low | Mark documentation-check required after it is stable. | Open |
| R12 | Adopters copy Nova-specific wording into their own license (DD-9). | Medium / Medium | Split clean adopter text. | Open |
| R13 | Enforceability in any given country is unknown. | Certain / Unknown | Counsel by jurisdiction. | Open |
| R14 | Fake "official" repositories or emails impersonating Nova. | Medium / Medium | Publish verification steps; one official repository. | Partly mitigated by docs only |
