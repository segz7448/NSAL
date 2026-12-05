# Modification versus interoperability, and redistribution (RC3)

Version note (2026-12-05): written for NSAL 1.0 RC3. The current candidate is RC4 (root LICENSE). RC4 differs from RC3 only in the header, 4.1(b), 9.1, 11.1 and new 11.4 to 11.6 ([RC3-TO-RC4.md](RC3-TO-RC4.md)); the Section 1 to 10 and 12 clauses cited here read the same in RC4 and the text of this document was not otherwise re-reviewed against RC4. Historical analysis, not legal review.

Internal drafting analysis of [LICENSE](../LICENSE) Sections 1.4, 1.5, 1.7, 1.8, 2, 4 and 5. Not legal advice. It records what the operative text says and where legal analysis is needed. It invents no legal test beyond the text. Findings: R3-5, R3-3, R3-7, and RC2 defects DD-4 and DD-5.

## 1. R3-5: Modification or independent interoperating software

Text used:

- 1.4: a Modification is "any change, addition or deletion made to Covered Software, and any work that contains Covered Software or is derived from it".
- 1.5: "Software that only interoperates with Covered Software through published interfaces, calls it as a separate program, or is linked to it without copying or being derived from its code, is not a Modification and is not Covered Software."
- 5.8: independently developed software that is not a Modification stays the developer's and is not subject to the license.

Mere interoperability does not by itself make independent code a Modification (1.5). The text does not say what "derived from" means beyond that. That is the open point.

| Case | Known from the current text | Where legal analysis is needed |
|---|---|---|
| Plugin using a documented API | 1.5 excludes software that interoperates "through published interfaces" without copying or deriving from the code | Whether a plugin loaded into the host's process is "linked" or "derived"; whether the API is "published" if only documented, not offered, by the Licensor |
| Independent app talking over HTTP | 1.5 "calls it as a separate program": outside the license | Whether the app copies API definitions or schemas from the Original Work |
| Linked library | 1.5 says "linked ... without copying or being derived from its code" is not a Modification | Static or dynamic linking, and whether header files or generated code are copied code |
| Modified copy of NSAL software | A Modification under 1.4. Modifier owns Original Modifications (5.2), the Original Work stays the Licensor's (5.3) | None on classification |
| Fork | A modified copy that is Distributed is a Modification; the fork author licenses their part (5.4) | None on classification |
| Wrapper around the original program | Depends on whether the wrapper contains Covered Software (1.4) or only calls it (1.5) | A wrapper that bundles the program is a combined distribution, not necessarily a Modification; the line is fact specific |
| Independently written replacement | 5.8: stays the author's | Whether the author copied expression from the Original Work; copying is outside what the text decides |
| Combined distribution of original and independent components | 4.2 bundling does not change the other software's license and does not authorize Commercial Use; 4.3 components keep their licenses | Whether the combined work is a single Modification; commercial use of the Original Work part still needs L's agreement (3.3, 5.5) |

Do not read this table as a rule that interoperability can never create a Modification. The text only says that interoperating, by itself, does not.

## 2. Redistribution and binary rights (Sections 2 and 4)

| Question | Position in the text | Check |
|---|---|---|
| Source Form and Object Form defined | Yes (1.7). Object Form includes compiled binaries, application packages and container images | Read |
| Redistribution of source | Allowed for Noncommercial Purposes if 4.1(a) to (d) met | 2.1(d), 4.1 |
| Redistribution of binaries | Allowed on the same terms; 4.2 applies the notice rule to Object Form; 4.5 no duty to publish source | 4.1, 4.2, 4.5 |
| Notice requirements | Give license text; keep notices; put notice and pointer where a recipient will see it; mark changes; keep NOTICE unmodified | 4.1(a) to (d) |
| Do recipients get the rights the text grants? | Yes, directly from each Licensor of the parts they receive; only to the extent that Licensor owns them | 2.1, 2.2 |
| Direct license or sublicense | Direct license: "You do not sublicense" (2.2) | 2.2 |
| Must notices accompany binaries? | Yes: "in Object Form, in documentation, a notices file or an about screen" | 4.1(b) |
| Stripped notices create an ambiguity? | Yes, see R3-7 below | 2.2, 4.1, 9.1, 9.6 |
| Can a distributor pass rights it does not own? | No. "You cannot give a recipient more rights than You hold" (2.2), and 5.7 | 2.2, 5.7 |

## 3. R3-3: compatibility

Handled in [LICENSE-COMPATIBILITY.md](LICENSE-COMPATIBILITY.md): a per-pair template, with every pair NOT ASSESSED. No blanket compatibility is claimed. The text does not mention any specific license besides MIT and Apache as structure references (11.2).

## 4. R3-7: recipient of a copy with stripped notices

Facts: Distributor D received NSAL software from L, removed required notices, and passed a copy to recipient R.

- What the text requires: D must keep and pass the license text and notices (4.1). Removing required notices is a material breach (9.1).
- R's rights: 2.2 says R receives the license "directly from each Licensor of the portions they receive" and the license "continues for each recipient who complies". R's rights do not depend on D's compliance, but 9.6 protects recipients who "got copies from You in compliance". A copy from a non-complying D is not "in compliance", so whether 9.6 covers R is unclear.
- Is R's position clear? Not entirely. R knows nothing of the license if the text was stripped, so R cannot comply with 4.1(a) without finding the license text.
- Can R cure? The text has no cure right for R's position. 9.3 gives a cure window after notice of a breach. R can probably restore the notices from the official source and then comply going forward. Whether that is enough is a legal question. **No automatic cure right is invented.**
- Does D violate the license? Yes: 4.1 and 9.1 (removal of required notices is a material breach, ending D's rights by 9.2 after notice and cure window).
- Is a new clause needed? The owner decided on 2026-12-04 (R3-7) that 2.2 stands and no cure mechanism is added. A clause requiring a recipient to restore missing notices within a stated time remains a drafting option if counsel is ever engaged.

## 5. Scenarios from SCENARIOS-RC3 that depend on this note

17 (free hosting, loss leader, R3-1), 31, 36, 37, 43. See [SCENARIOS-RC3.md](SCENARIOS-RC3.md).
