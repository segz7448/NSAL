# Commercial Use boundary analysis (RC3)

Version note (2026-12-05): written for NSAL 1.0 RC3. The current candidate is RC4 (root LICENSE). RC4 differs from RC3 only in the header, 4.1(b), 9.1, 11.1 and new 11.4 to 11.6 ([RC3-TO-RC4.md](RC3-TO-RC4.md)); the Section 1 to 10 and 12 clauses cited here read the same in RC4 and the text of this document was not otherwise re-reviewed against RC4. Historical analysis, not legal review.

Internal drafting analysis of [LICENSE](../LICENSE) Sections 1.10 to 1.13. Not legal advice and not independent legal review. It records what the current text says and where it is unclear. **It decides no policy itself.** The owner decided the open choices on 2026-12-04, recorded in [LEGAL-DECISIONS.md](LEGAL-DECISIONS.md): D8 Alternative A, D9 Alternative A (1.10 last paragraph added), R3-1 text stands, R3-6 funding alone does not change the character of a use, R3-8 same activity test for government, R3-10 "affiliated organizations" defined by control in 1.13. Historical analysis: the tables below were written before the decisions and their "Open point", "Unclear" and "Not decided" wording describes that pre-decision state; the decided outcome is stated at the end of each section and above. The tables below record the analysis and alternatives; the selected alternative is stated in each section. Findings: R3-1, R3-4, R3-6, R3-8, R3-10, and decisions D8, D9 in [LEGAL-DECISIONS.md](LEGAL-DECISIONS.md).

The central question: can an ordinary person predict when their activity becomes Commercial Use? Short answer on the current text: for sale, paid hosting, client work and for-profit production use, yes. For free services that benefit the host indirectly, donations, funded research and government bodies that sell services, no.

Reading rule used below: 1.10 prevails over 1.11 (1.11 last sentence). The test is "what is done and for whose benefit", not the legal status of the actor alone (1.10 last sentence).

## 1. R3-1: "commercial advantage" in 1.10(b)

1.10(b) covers running the software for the benefit of others (hosted, managed, SaaS, API or similar service) "in return for consideration, or where You gain a commercial advantage, such as advertising revenue, paid upgrades, customer acquisition or a data or traffic benefit". It then excludes "hosting for others free of charge and without any commercial advantage".

Gaps: "commercial advantage" has no limit besides the four examples; "traffic benefit" could cover any popular site; "for the benefit of others" is not defined; a nonprofit's "advantage" (donor growth) is not addressed.

| # | Scenario | Likely result on the current text | Clause | Ambiguity | Recommended clarification (for owner and counsel) |
|---|---|---|---|---|---|
| 1 | A person hosts a personal project, no payment, only they use it | Not Commercial Use. 1.10(b) needs service "for the benefit of others". Noncommercial Purpose | 1.10(b), 1.11, 2.1 | Low | None needed |
| 2 | A person gives a friend free hosting of the software, no ads, nothing in return | Not Commercial Use | 1.10(b) last sentence | Low to medium: "no commercial advantage" must be true | Add one example line |
| 3 | A blogger runs ads on a site that contains NSAL software | Depends on what the software does. If the site runs the software as a service to readers, advertising revenue is named as an advantage: Commercial Use. If the blog only writes about the code, the code is not run for others (scenario 40) | 1.10(b) | High: "contains" and "runs for others" are different facts | Say expressly whether ad revenue from a page that merely sits near the software counts |
| 4 | A developer receives traffic or customer leads from a free service that runs the software | "Traffic benefit" and "customer acquisition" are named: likely Commercial Use | 1.10(b) | High: any free service that builds an audience could qualify | Limit to benefit that is a direct, intended business purpose, or list examples both ways |
| 5 | A nonprofit offers a free service running the software | Not clearly covered either way. Nonprofit status does not decide; the activity does. Donor or grant benefit is an "advantage" only if read widely | 1.10(b), 1.11 | High | R3-1 closed by owner decision: 1.10(b) stands, so whether non-revenue organisational benefit counts stays a fact question (not legally reviewed) |
| 6 | A company offers a free service to acquire customers | Commercial Use: "customer acquisition" is named; also 1.10(c) if run in its business | 1.10(b), 1.10(c) | Low | None needed |
| 7 | A person hosts a free community project (volunteers, no revenue) | Not Commercial Use if no advantage arises | 1.10(b) last sentence, 1.11 | Medium: volunteer recognition (donations decided, D9) | D9 decided: Alternative A |
| 8 | A company deploys NSAL software internally | Commercial Use unless inside Evaluation (D8 position A) | 1.10(c), 1.13 | Medium: policy decided, wording not legally reviewed | D8 decided: Alternative A |
| 9 | A contractor uses NSAL software for a paying client | Commercial Use | 1.10(d) | Low. Unpaid client work is not named in (d) | Consider "for or with a client or employer, paid or not" if intended |
| 10 | A user receives a donation unrelated to software access or support | Not Commercial Use under the 1.10 last paragraph (D9 Alternative A, owner decision 2026-12-04); before that paragraph the text was silent | 1.10(a), 1.10(b), 1.10 last paragraph | Medium: owner policy, not legally reviewed | D9 decided: Alternative A |

## 2. D8: internal corporate production use

Current text: position A. A for-profit organisation running the software in its production or business operations needs a Commercial Agreement after the 30 day Evaluation (1.10(c), 1.13). Wording is preserved until the owner selects.

| Criterion | A: existing (internal production = Commercial Use after evaluation) | B: free if internal only and not supporting a revenue product | C: size or revenue threshold |
|---|---|---|---|
| License purpose (reserve commercial value) | Strongest: any for-profit production use pays or asks | Weaker: companies run it free unless it feeds a product | Middle: small companies free, large ones ask |
| Ease of enforcement | Simple rule. Hard to see internal use from outside | Needs facts about product dependency, hard to see | Needs revenue facts the Licensor cannot see |
| Fairness to small companies | Weak: a two-person startup needs an agreement | Good | Best for small, depends on the threshold |
| Corporate adoption | Slowest; legal teams must clear each use | Faster | Fast below the threshold |
| Definitions needed | Few. "for-profit organization" (not defined, see below) | "supports a revenue-producing product", "internal", "third parties" | Threshold, measure (revenue, headcount, funding), period, affiliates |
| Verification and audit burden | Low on the text, high on proof of use | Medium: dependency tracing | High: audit of financial facts and affiliate groups |
| Drafting consequences | No change | Rewrite 1.10(c); check 1.10(a), (b), (f) and 1.13 | New definitions, update 1.13 and 3.x; the threshold must be chosen by the owner |

Gap seen in position A: "for-profit organization" and "business or professional capacity" are undefined. No threshold is proposed here. **Decided by the owner 2026-12-04: Alternative A stands.**

## 3. D9: donations and sponsorship

Text was silent before the 1.10 last paragraph was added. Alternatives (from [LEGAL-DECISIONS.md](LEGAL-DECISIONS.md)):

| Case | A: donations unrelated to access, features or support are not Commercial Use; perks and support are | B: money related to the software is Commercial Use unless the Licensor clears it | C: donations only under conditions (platform, maintenance of the fork only) |
|---|---|---|---|
| Fork author puts a donate button, no perks | Not Commercial Use | Commercial Use unless cleared | Allowed only if platform and purpose conditions are met |
| Sponsor tier gives priority issue handling | Commercial Use (support/perk) | Commercial Use | Not allowed under C (perk) |
| Anonymous one-off tip after a user finds the fork useful | Not Commercial Use | Commercial Use unless cleared | Allowed if conditions are met |
| Company sponsors a maintainer for general upkeep, no deliverables | Not Commercial Use if truly unrelated to access or support. Hard to prove | Commercial Use unless cleared | Allowed only for maintenance, not Original Work features |
| Paid support contract for the software | Commercial Use (1.10(a)) | Commercial Use | Not allowed |
| Grant to a nonprofit for running the software as a public service | Unclear: "unrelated to access" is arguable | Commercial Use unless cleared | Allowed only if conditions met |

Consequences: A is predictable for fork maintainers and weakest for the Licensor. B protects the Licensor and chills community funding. C needs a drafted conditions list and a way to check it. **Decided by the owner 2026-12-04: Alternative A; 1.10 last paragraph added.**

## 4. R3-6: sponsored academic research

Current text: Noncommercial Purpose includes "academic and scientific research" only "to the extent the use is not Commercial Use" (1.11). Funding is not mentioned. So funding alone neither makes a use commercial nor protects it. Whether 1.10(c) (business activities of a for-profit organisation) reaches a company-funded project depends on who is the user.

| Case | Likely result | Open point |
|---|---|---|
| Student does independent research | Noncommercial Purpose | None |
| University receives a general grant and does research | Noncommercial Purpose, no reading of funding as consideration | "Consideration" is not tied to grants |
| Company funds a research project at a university | Unclear: the university uses the software; the company benefits | Who is the "user" and is the benefit commercial advantage (1.10(b)) |
| Researcher paid by an industry sponsor | Unclear: 1.10(d) "work for ... compensation" for a client may apply | Whether sponsor equals "client" |
| University lab uses it for teaching | Noncommercial Purpose (education) | None |
| Results later commercialised | The research use stays noncommercial when done. Selling a product that runs the software later is Commercial Use | Whether the research output (code) can be taken into the product |

Decided by the owner 2026-12-04: funding alone does not change the character of a use; the 1.10 activity test governs.

## 5. R3-8: government activity

Current text: 1.11 includes use "by a charitable, educational, public-interest or government body for its own mission, in each case only to the extent the use is not Commercial Use". No line is drawn for fee-charging or commercial government activity. Government use is not assumed noncommercial.

| Case | Likely result | Gap |
|---|---|---|
| Internal public administration | Probably "own mission", Noncommercial Purpose | "Mission" is undefined |
| Public service delivery to citizens, free | Probably Noncommercial Purpose | Whether serving the public is "for the benefit of others" under 1.10(b) |
| Agency sells services or charges fees for software access | Commercial Use under 1.10(a) or (b) | Cost recovery fees: consideration? |
| Government-owned commercial enterprise | Commercial Use under 1.10(c): it is a for-profit organisation if run for profit | "For-profit" for a state-owned entity is a question of fact |
| Government research | Noncommercial Purpose if not Commercial Use | Same as R3-6 for funded research |
| Procurement and contractor use | Contractor use is 1.10(d). The agency's own use may be noncommercial | Whether the contractor's licence passes to the agency (3.4: no) |

## 6. R3-10: "affiliated organizations" in 1.13

1.13 counts Evaluation "in total for You and Your affiliated organizations". Not defined. Options for a definition (**the owner chose the control test on 2026-12-04 and 1.13 now carries it**):

| Option | Test | Effect | Risk |
|---|---|---|---|
| Control | One entity controls, is controlled by, or is under common control with another (control = power to direct management or a stated share of voting rights) | Familiar and tight | 1.13 uses no share percentage ("control" is not further defined), and its meaning varies by country |
| Common ownership | Entities with a shared majority owner | Simple | Misses non-equity control, franchise and contractor webs |
| Operational test | Entities acting together on the same deployment | Catches evasion | Vague and fact-heavy |
| No definition, rely on 1.13's last sentence ("a new affiliate does not start a new evaluation period") | Previous text | Flexible | Predictability gap, which was the finding |

## 7. Where the text may be inconsistent

- 1.10(f) says a Modification never changes the character of a use, and 1.11 says 1.10 prevails. These agree.
- 1.10(c) and 1.10(d) overlap for an employee of a for-profit; both lead to the same result (Commercial Use).
- 1.12 Permitted Personal Learning excludes "compensation". An employee learning at home on personal time is covered; a paid training course provided by the employer is unclear (the employer's equipment "lawfully made available" is allowed).

Do not change the text from this document. The owner decisions of 2026-12-04 are applied in the text (1.10 last paragraph, 1.13) and recorded in LEGAL-DECISIONS.md.
