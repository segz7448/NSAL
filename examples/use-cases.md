# Worked use cases (RC3)

Version note (2026-12-05): written for NSAL 1.0 RC3. The current text is NSAL 1.0 (root LICENSE, published 2026-12-05 as tag `nsal-1.0`; the RC5 candidate is preserved at rc5/LICENSE). RC4 differs from RC3 only in the header, 4.1(b), 9.1, 11.1 and new 11.4 to 11.6 ([RC3-TO-RC4.md](../legal/RC3-TO-RC4.md)); RC5 differs from RC4 only in the header and status paragraph ([RC4-TO-RC5.md](../legal/RC4-TO-RC5.md)); NSAL 1.0 differs from RC5 only in the header and status paragraph (CHANGELOG.md). The Section 1 to 10 and 12 clauses cited here read the same in NSAL 1.0. This document is an analysis of the RC3 text and was not otherwise rewritten for RC5 or NSAL 1.0.

Each case cites the clause of [LICENSE](../LICENSE) it depends on. Where the text does not settle the case, it says OPEN INTERPRETATION and names the finding. These are explanations, not legal advice, and the license text controls. Assumption: the software carries an NSAL notice naming a Licensor, and the user holds no Commercial Agreement.

| # | Case | Result | Clauses | Open? |
|---|---|---|---|---|
| 1 | **Personal noncommercial use.** Ana runs the software at home for a hobby project. | Permitted, no request needed | 1.11, 2.1, 2.4 | No |
| 2 | **Independent learning.** Ben studies the code on his own laptop and time. | Permitted | 1.12, 2.1 | No |
| 3 | **Academic research.** A student modifies it for unfunded thesis work. | Permitted. The student owns the changes | 1.11, 2.1(c), 5.2 | No |
| 3b | **Funded research.** A company pays a university lab to use it. | Funding alone does not change the character of the use; the 1.10 activity test governs | 1.11, 1.10(b), 1.10(d) | R3-6 decided by the owner 2026-12-04 |
| 4 | **Free hosting.** A hobbyist runs it for friends, no ads, no upsell. | Permitted if there really is no commercial advantage | 1.10(b) last sentence | R3-1 (boundary) |
| 5 | **Paid hosting.** A provider runs it for customers for a fee. | Needs a Commercial Agreement from the Licensor | 1.10(b), 3.1 | No |
| 6 | **Internal corporate production.** A for-profit company runs it in operations. | Needs a Commercial Agreement after the 30 day Evaluation | 1.10(c), 1.13, 3.1 | D8 decided by the owner (2026-12-04); "affiliated" defined by control (1.13) |
| 7 | **Contractor and client work.** A freelancer uses it in paid client work. | Needs a Commercial Agreement | 1.10(d), 3.1 | No |
| 8 | **Binary redistribution.** A user shares a compiled build for free. | Permitted with the license text, notices and change marks | 1.7, 2.1(d), 2.2, 4.1, 4.2 | Stripped-notice recipients: R3-7 |
| 9 | **Modified source distribution.** A hobbyist posts a modified copy for free. | Permitted. The hobbyist licenses their own changes noncommercially and keeps commercial rights | 4.1, 5.2, 5.4 | No |
| 10 | **Independent interoperability.** A separate program calls the software over HTTP and copies none of its code. | Not a Modification and not Covered Software | 1.5, 5.8 | R3-5 for borderline cases |
| 11 | **Commercial agreement request.** A startup wants to sell a product built on the software. | It must request; a request or silence is not an agreement. Only a signed agreement counts | 3.1, 3.2 | No |
| 12 | **Contribution under NSAL alone.** A contributor sends a bug fix with no signed agreement. | Licensed under NSAL only. No assignment. No commercial relicensing right | 6.1, 6.2 | R3-2 for withdrawal |
| 13 | **Contribution under the CLA.** The same contributor also has a valid CLA record. | The project also gets the extra, disclosed rights in CLA.md 3. The CLA is in force for new submissions; the extra rights need a valid record | 6.2, CLA.md | D6, D7 |
| 14 | **Independent adopter with no Nova affiliation.** Alex adopts NSAL with Alex's own notice and contact. | Alex is the Licensor. Nova has no rights in Alex's software | 1.1, 5.1, 11.1 | D14 for Alex's own repository files |
| 15 | **Donation button on a noncommercial fork.** | Not Commercial Use if the giver receives nothing in return; a paid tier, perk or support contract is Commercial Use | 1.10 last paragraph, 1.11 | D9, R3-4 decided by the owner 2026-12-04 |

More: [legal/SCENARIOS-RC3.md](../legal/SCENARIOS-RC3.md), [docs/commercial-use-matrix.md](../docs/commercial-use-matrix.md), [legal/COMMERCIAL-BOUNDARY-ANALYSIS.md](../legal/COMMERCIAL-BOUNDARY-ANALYSIS.md), [examples/independent-adoption](independent-adoption/README.md).
