# Contributions, the CLA and contributor withdrawal (RC3)

Version note (2026-12-05): written for NSAL 1.0 RC3. The current candidate is RC4 (root LICENSE). RC4 differs from RC3 only in the header, 4.1(b), 9.1, 11.1 and new 11.4 to 11.6 ([RC3-TO-RC4.md](RC3-TO-RC4.md)); the Section 1 to 10 and 12 clauses cited here read the same in RC4 and the text of this document was not otherwise re-reviewed against RC4. Historical analysis, not legal review.

Internal drafting analysis of [LICENSE](../LICENSE) Section 6 and [CLA.md](../CLA.md). Not legal advice. Findings: DD-6, R3-2, decisions D6 and D7.

## 1. Three separate things (never interchangeable)

| Route | Source | What the project receives | Ownership moves? | Status |
|---|---|---|---|---|
| Contribution under NSAL alone | LICENSE 6.1 | A license to the Licensor and all recipients under NSAL only, as to the copyright the contributor owns. No right to Commercial Use or commercial sublicensing from this license alone | No | Default today |
| Additional rights under the CLA | CLA.md 3 | Project license, plus a perpetual, worldwide, non-exclusive, royalty-free license to Nova Inc. to use, modify and distribute the Contribution as part of the project, including (disclosed) including it as part of the project in commercial agreements and sublicensing it as part of the project | No | Draft, not in force, acceptance process not active |
| Copyright assignment | Separate signed agreement | Ownership | Yes | Not offered. Never automatic |

The CLA does not hide or weaken its relicensing grant (3(c)). It does not say Nova owns a Contribution (3(e)).

## 2. D7: what the CLA lets the project do (example)

A contributor submits a bug fix.

1. **NSAL only.** The project and recipients get the rights stated in NSAL (6.1). The Licensor may not include the fix in a commercial agreement unless it separately gets that right (6.2).
2. **Under the CLA.** The contributor also accepted the CLA, on record. The project (Nova Inc.) may include the fix, as part of the project, in commercial agreements with others and sublicense it as part of the project (3(c)). It may not license the fix on its own, apart from the project, and it does not own it.
3. **No acceptance record.** Treat the contribution as NSAL only. Do not claim the CLA rights.

## 3. R3-2: withdrawal after contributing

| Question | Answer from the text |
|---|---|
| What rights are granted under NSAL alone? | Copyright license to the Licensor and recipients under NSAL, as to the contributor's own copyright (6.1). Patent license under 7.1 as a Contributor |
| Is the grant perpetual? | LICENSE 2.1 and 6.1 do not say "perpetual" or "irrevocable". They are not stated to last forever, and are subject to termination terms (Section 9) as applied to the licensee |
| What does the text say about termination of a contributor's grant? | Section 9 ends the rights of a person who breaches. It does not address a contributor ending their own grant. 9.5 says termination does not undo licensed acts. 9.6 protects recipients |
| Under the CLA? | 3(b) says "perpetual". Section 6 says licenses already granted for Contributions that the project has used survive, and that whether a past grant can be withdrawn depends on the law that applies |
| What may local law affect? | Whether a gratuitous license is revocable, moral rights, termination rights for authors in some countries, consumer-style protections. Unknown without counsel |
| Are the CLA and NSAL consistent? | Partly. "Perpetual" in CLA 3(b) and the silence of LICENSE 6.1 differ in wording. The CLA also says withdrawal depends on law, which qualifies "perpetual". This tension is recorded, not fixed |

Owner decision (2026-12-04, R3-2): 6.1 now says a license granted under it ends only under Section 9. The text does not use the words perpetual or irrevocable. Whether local law limits that effect is unknown and varies by country; scenarios 21 and 45 still depend on it.

## 4. D6 and the acceptance process

A practical process is drafted in [docs/cla-acceptance-process.md](../docs/cla-acceptance-process.md). It is **active for new submissions from 2026-12-05** (Decision 3 answered). The owner adopted it as the mechanism (D6, 2026-12-04); D7 was kept as drafted. No written legal opinion on the CLA is stored in this repository. Until a first valid acceptance exists, no contributor has accepted the CLA.
