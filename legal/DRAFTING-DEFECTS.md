# Drafting defects in LICENSE rc2

Found by internal review on 2026-12-04. This is an internal drafting review, not legal review. The directive says any scenario with conflicting readings is a drafting defect, so each item below stays OPEN until the text is changed in a new candidate (rc3) and compared against rc2. rc2 itself was **not** edited in this pass, so the checksum recorded in CHANGELOG still matches.

| ID | Clause | Defect | Proposed direction for rc3 |
|---|---|---|---|
| DD-1 | 1.6 | "supports the operations of a for-profit organization" is broad. It can catch an employee learning on their own machine, or a charity run by a for-profit. 1.8 lists noncommercial purposes but 1.6 and 1.8 are not stated to be mutually exclusive. | State that a use is Commercial Use only if it falls in 1.6; 1.8 wins on conflict only for individual learning. Counsel to settle. |
| DD-2 | 1.6(b) | "commercial hosting for others" leaves free hosting for others unclear. | Define hosting for others without charge and without commercial advantage. |
| DD-3 | 1.6 | Contractors and affiliates are not addressed. A freelancer using it for a client is unclear. | Add a clause: use for a client's business is Commercial Use. |
| DD-4 | 2 vs 6.3 | 6.3 licenses Original Modifications "to everyone under this license". It does not say whether the modifier keeps commercial rights in their own modification. 6.2 says they own it. | Say the modifier keeps all rights not granted, and the inbound grant is the same noncommercial grant. |
| DD-5 | 5 | Binary and object-code redistribution not addressed. Sublicensing is only implied as not allowed. | Add one sentence on binaries (notices travel with them) and an express no-sublicensing sentence. |
| DD-6 | 7 | A Contribution with no signed agreement is licensed under NSAL only. The Licensor then has no right to relicense it commercially, which breaks the commercial model for Nova-owned projects. | Keep the text. Add a note that commercial relicensing of contributions needs the CLA (already in CLA.md). Decide D6/D7. |
| DD-7 | 8.2 | Patent termination triggers on any patent claim over the Covered Software, and ends the copyright license too. Wide trigger. | Counsel to settle (D10). Consider limiting to claims by You, and to the Licensor's software. |
| DD-8 | 9 | Claims marks for "Nova Inc." and "NSAL". Ownership and clearance are unverified (D2, D12). | Keep, but add "to the extent the Licensor holds them". |
| DD-9 | 12 | Anyone may copy the text, but the text names Nova Inc. in the header, 9 and 12, so adopters copy Nova references into their own license. | Split into a clean adopter text and a publisher note. Counsel to settle. |
| DD-10 | 13 | No governing law, venue or electronic acceptance. Acceptance by conduct is not stated. | Decide D3 to D5, D11. Add an acceptance-by-use sentence only on counsel advice. |
| DD-11 | none | No privacy, telemetry or security responsibility boundary in the license. | Keep outside the license (see COMPLIANCE-GUIDE.md). State in the license that it is not a privacy or security undertaking. |
| DD-12 | 10.2 | Reinstatement after 30 days of cure needs a notice that the Licensor can simply not give. Silence may be read either way. | State the default in one direction. |
| DD-13 | 1.7 | Evaluation: "30 consecutive days" can be restarted by a new organization or a new copy. | Limit to one evaluation per organization per version. |
| DD-14 | 3 | A commercial license "signed or electronically accepted by both" does not say who may sign for an organization or whether it passes to successors. | Add authority and non-transferability sentence. |

CLA fix made in this pass: CLA.md pointed to decision D4 for relicensing, but relicensing is D7 in [LEGAL-DECISIONS.md](LEGAL-DECISIONS.md). Corrected.
