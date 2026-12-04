# Drafting defects: RC2 register (DD-1 to DD-14) and RC3 findings (R3-1 to R3-9)

Internal drafting review, not legal review. Status words used here:

- ADDRESSED IN DRAFT: RC3 text changes the clause and the RC3 scenarios and checks give one reading. Counsel has not confirmed it.
- OPEN: a decision or a legal question remains.
- Nothing is marked RESOLVED. Only counsel or the owner can resolve a defect. A defect is not closed because a document discusses it.

The RC2 text is preserved at [versions/rc2/LICENSE](../versions/rc2/LICENSE) (sha256 `811b9ccb6712e09d9da153b09412b9abe3d50db4b554de5b0ad865b02ecaa3c6`). RC3 is [rc3/LICENSE](../rc3/LICENSE). Scenario references are to [SCENARIOS-RC3.md](SCENARIOS-RC3.md).

## RC2 register

| ID | Original problem | Why it matters | RC3 solution | RC3 section | Scenarios | Counsel decides? | Verification status |
|---|---|---|---|---|---|---|---|
| DD-1 | 1.6 and 1.8 overlap; "supports operations of a for-profit" catches home learning | A learner could not tell if they need a license | Activity test; 1.10 prevails over 1.11; Permitted Personal Learning defined | 1.10, 1.11, 1.12 | 1, 6, 8, 9, 49, 50 | Yes | ADDRESSED IN DRAFT; R3-8 and R3-6 remain |
| DD-2 | Free hosting for others unclear | Hosts cannot tell if free service is licensed | Free hosting without consideration or advantage is excluded; commercial advantage is included | 1.10(b) | 15, 16, 17, 40, 41 | Yes | ADDRESSED IN DRAFT; boundary remains R3-1 |
| DD-3 | Contractors and clients unaddressed | Freelancers may deliver code to clients | Work for a client or employer for compensation is Commercial Use | 1.10(d) | 7, 39 | Yes | ADDRESSED IN DRAFT |
| DD-4 | 6.2 (modifier owns) vs 6.3 (licensed to everyone) vs 5 (license from original Licensor) | The original Licensor cannot grant rights in a modifier's copyright | Each Licensor grants only what it owns; modifier licenses own part on Distribution only; modifier keeps commercial rights | 1.1, 2.1, 2.2, 5.1 to 5.8 | 3, 4, 18, 35, 36, 42, 44, 48 | Yes | ADDRESSED IN DRAFT; R3-5 remains |
| DD-5 | Binary redistribution and sublicensing missing | Recipients of binaries had no stated rights | Source and Object Form defined; distribution is a copy under license, not a sublicense; notices travel with binaries | 1.7, 1.8, 2.2, 4.1, 4.2 | 24, 25, 37 | Yes | ADDRESSED IN DRAFT |
| DD-6 | Contribution without CLA gives Licensor no commercial relicensing right | Breaks commercial model | Stated plainly: NSAL-only inbound, no assignment; extra rights need separate written agreement; CLA acceptance process designed, not implemented | 6.1 to 6.3, CLA.md | 20, 21, 45 | Yes | ADDRESSED IN DRAFT; D6, D7 and R3-2 remain |
| DD-7 | Patent termination too wide and ended copyright | Unrelated claims could cost a user the copyright license | Narrow trigger: claim that a Licensor's or Contributor's portion infringes; ends only that party's patent license | 7.1 to 7.3 | 46, 47 | Yes | ADDRESSED IN DRAFT; D10 remains |
| DD-8 | Claimed marks without verified ownership | False claim risk | Marks of the Licensor and steward only; no registration or clearance claimed | 8.1 to 8.3 | 32 | Yes | OPEN (D2, D12) |
| DD-9 | License text named Nova Inc. in header, trademark and authenticity clauses | Adopters copied Nova references | Universal text names no Licensor; Nova details moved to NOTICE and publisher documents | whole text; 11 | 23 | Yes | ADDRESSED IN DRAFT; the name "Nova Source Available License" remains in the text |
| DD-10 | No governing law, venue or acceptance | Enforcement and interpretation unclear | Adopter-specific model: law and venue stated in the Licensor's notice, otherwise ordinary private international law; acceptance by use | 12.1, 12.7 | none | Yes | OPEN (D3, D4, D5, D11) |
| DD-11 | No privacy, telemetry or security boundary | Expectations can differ | License is not a privacy or security undertaking | 10.4 | none | Yes | ADDRESSED IN DRAFT |
| DD-12 | Reinstatement silently depended on the Licensor not acting | Ambiguous either way | One direction: cure within 30 days after notice means no termination; after termination only written reinstatement | 9.2 to 9.4 | 27, 28, 29 | Yes | ADDRESSED IN DRAFT |
| DD-13 | Evaluation could restart | Evaluation could be repeated indefinitely | One 30 day period per Licensor, version and affiliated group | 1.13 | 10, 11 | Yes | ADDRESSED IN DRAFT; "affiliated" is not defined (R3-10) |
| DD-14 | Authority and transfer of commercial agreements unstated | Disputes over who could bind and whether successors are covered | Authorized Representative defined; agreement is personal and non-transferable unless it says so | 1.15, 3.2 to 3.4 | 19, 26, 42, 44 | Yes | ADDRESSED IN DRAFT |

## New RC3 findings

| ID | Finding | Why it matters | Direction | Section | Counsel decides? | Status |
|---|---|---|---|---|---|---|
| R3-1 | "Commercial advantage" in 1.10(b) is broad (ads, traffic, customer acquisition) | Free hosts and bloggers cannot predict the line | Counsel to narrow or give examples | 1.10(b) | Yes | OPEN |
| R3-2 | Effect of a contributor withdrawing consent is governed by local law, not the text | Scenarios 21 and 45 depend on it | State that granted licenses survive, only on counsel advice | 6.1, 9.5 | Yes | OPEN |
| R3-3 | Compatibility with other licenses is not analyzed per license pair | Mixed distributions | Add pair analysis to legal/LICENSE-COMPATIBILITY.md | 4.3 | Yes | OPEN |
| R3-4 | Donations, sponsorship and paid support (D9) | Fork maintainers cannot tell if funding is Commercial Use | Owner chooses an alternative (see LEGAL-DECISIONS.md D9) | 1.10 | Yes | OPEN |
| R3-5 | The line between a Modification and independent software that only interoperates is fact-specific | Whether Original Work is "contained" in a work | Examples in docs/copyright-ownership.md; counsel to review | 1.4, 1.5, 5.8 | Yes | OPEN |
| R3-6 | Sponsored or industry funded academic research | Noncommercial research may be funded by a company | Owner chooses whether funding alone changes the character | 1.11 | Yes | OPEN |
| R3-7 | Copy obtained from a distributor who stripped notices | Recipient's position is unclear | Counsel to advise | 2.2, 4.1 | Yes | OPEN |
| R3-8 | Government use "for its own mission" has no line against government commercial activity | Public bodies sell services | Counsel to advise | 1.11 | Yes | OPEN |
| R3-9 | No process for changing the Licensor contact or notice | Notices and requests may go to old addresses | Process in docs; text silent | 1.1, 9.2 | No | OPEN, low |
| R3-10 | "Affiliated organizations" in 1.13 is undefined | Evaluation evasion | Define by control or common ownership | 1.13 | Yes | OPEN |

Summary: of the 14 RC2 defects, 12 are ADDRESSED IN DRAFT (DD-1 to DD-7, DD-9, DD-11 to DD-14) and 2 are OPEN (DD-8, DD-10). Even the 12 stay subject to counsel confirmation, and several keep follow-up items listed above. All ten new RC3 findings (R3-1 to R3-10) are OPEN. No defect is marked resolved.
