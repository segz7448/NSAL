# RC3 scenario suite

Internal self-check of the NSAL text (rows 1 to 52 against [rc3/LICENSE](../rc3/LICENSE), rows 53 to 56 against the RC4 required-logo condition in [LICENSE](../LICENSE) Sections 11.4 to 11.6; RC4 otherwise equals RC3) against 56 scenarios. This is an AI-assisted drafting review. It is not legal advice and not an independent legal review. The earlier suites are kept: [SCENARIOS.md](SCENARIOS.md) (32 scenarios against RC2) and [SCENARIOS-v1.md](SCENARIOS-v1.md). Scenarios 1 to 32 below are the RC2 scenarios, re-run against RC3 with the same numbers. Scenarios 33 to 52 are new, and 45 to 52 are adversarial.

Rules used: a scenario with two plausible readings is marked "No" in the Clear column and links to a defect in [DRAFTING-DEFECTS.md](DRAFTING-DEFECTS.md) (DD-n from RC2, R3-n new in RC3). Nothing marked "No" is called resolved. "Holder" means the Copyright Holder who can authorize the use. "Effects" covers ownership, redistribution and downstream recipients.

Facts are stated in each row. Assumption for every row: the software carries an NSAL notice naming Licensor L, and the user has not signed a Commercial Agreement unless the row says so.

| # | Scenario and facts | RC3 section | Permitted without agreement? | Commercial agreement from | Effects (ownership, redistribution, downstream) | Termination effect | Clear? | Counsel? |
|---|---|---|---|---|---|---|---|---|
| 1 | Student studies and runs the code for coursework | 1.11, 2.1 | Yes | none | Student owns own notes and code | none | Yes | No |
| 2 | Academic researcher modifies code for an unfunded research project and publishes results | 1.11, 2.1(c), 5.2 | Yes | none | Researcher owns Original Modifications; publishing findings is not Distribution of code | none | Yes | No |
| 3 | Individual fixes a bug for personal use, keeps it private | 2.1(c), 5.2, 5.4 | Yes | none | Fix is licensed to no one while private (5.4) | none | Yes | No |
| 4 | Hobbyist posts a modified version (source) for free with notices and change marks | 2.1(d), 4.1, 5.4 | Yes | none | Hobbyist is Licensor of their own changes for noncommercial use and keeps commercial rights; recipients get licenses from L and from the hobbyist | 4.1 breach can end rights (9.2) | Yes | No |
| 5 | Developer uses it in a personal hobby project, not published | 1.11, 2.1 | Yes | none | none | none | Yes | No |
| 6 | Freelancer experiments at home with no client | 1.12, 2.1 | Yes | none | none | none | Yes | No |
| 7 | Same freelancer uses it in paid client work | 1.10(d), 3.1 | No | L | Client deliverable cannot contain Covered Software without agreement | No license exists, so use is unlicensed | Yes | No |
| 8 | Employee studies it at home on own laptop, own time, no employer use | 1.12 | Yes | none | none | none | Yes | No |
| 9 | Same employee deploys it for the employer's internal production tools (employer is for-profit) | 1.10(c), 3.1 | No | L | Employer is the user of record | none; unlicensed | Yes | No (but see D8) |
| 10 | Company runs a 20 day evaluation in a sandbox, no customers | 1.13 | Yes | none | none | none | Yes | No |
| 11 | Company's second team, new account, evaluates for another 30 days | 1.13 | No, still same evaluation total | L | none | none | Yes | No |
| 12 | Company deploys internally in production and distributes nothing | 1.10(c), 3.1 | No | L | none | unlicensed | Yes (D8 decided by the owner 2026-12-04) | No |
| 13 | Enterprise integrates it in a paid product | 1.10(a), 3.1 | No | L | Product keeps company's own code; Covered Software part stays L's | unlicensed | Yes | No |
| 14 | Developer offers a paid API running the software | 1.10(b), 3.1 | No | L | none | unlicensed | Yes | No |
| 15 | Hosting provider runs it for customers for a fee | 1.10(b), 3.1 | No | L | none | unlicensed | Yes | No |
| 16 | Hobbyist hosts it free for friends, no ads, no upsell | 1.10(b) last sentence, 1.11 | Yes | none | none | none | Yes | Yes, "commercial advantage" boundary (R3-1) |
| 17 | Free hosting as a loss leader to attract paying customers to other products | 1.10(b) | No | L | none | unlicensed | Partly (R3-1) | Yes |
| 18 | Company sells a modified version | 1.10(a),(f), 5.5 | No | L for the Original Work, modifier for own part | Combined work needs agreement per portion | unlicensed | Yes | No |
| 19 | Startup asks L for a commercial license; L does not reply | 3.2 | No | L | Silence is not an agreement | none | Yes | No |
| 20 | Contributor submits a pull request with no CLA signed | 6.1 | n/a | CLA for relicensing | License to L and recipients under NSAL only; no assignment; no commercial relicensing right | none | Yes | No |
| 21 | Contributor asks to withdraw a contribution after it was merged and Distributed | 6.1, 9.5 | n/a | n/a | Licenses already given stay; withdrawal effect under local law is not stated | n/a | No (R3-2) | Yes |
| 22 | Developer forks an NSAL project noncommercially | 2.1(c),(d), 4.1, 5.4 | Yes | none | Fork author owns own changes | 9.2 on breach | Yes | No |
| 23 | Developer adopts NSAL for their own new project, uses their own notice | 1.1, 11.1, templates | Yes | none | Adopter is Licensor; Nova not involved | none | Yes | No |
| 24 | Downstream distributor passes on a copy noncommercially with all notices | 4.1 | Yes | none | Recipients license from each Licensor, no sublicense | none | Yes | No |
| 25 | User redistributes a compiled binary noncommercially with license text and notices | 4.1, 4.2 | Yes | none | Recipient gets license directly (2.2) | 9.2 on breach | Yes | No |
| 26 | Commercial licensee breaches its Commercial Agreement | 3.4, 9.8 | Per agreement | per agreement | NSAL still governs Original Work outside the agreement | agreement's terms | Yes | No, but only a draft template exists (templates/commercial-agreement.txt, not legally reviewed) |
| 27 | User uses it for noncommercial purposes but strips copyright notices | 4.1(b), 9.1 | Rights end only after notice and cure period | n/a | none | 9.2 to 9.3 | Yes | No |
| 28 | User cures within 30 days after notice | 9.3 | Yes, continues | none | none | Notice lapses | Yes | No |
| 29 | User fails to cure; later cures and asks | 9.4 | Only with L's written confirmation | none | none | Ended; reinstated only in writing | Yes | No |
| 30 | A dependency has a different license | 4.3 | Per that license | per that license | Not relicensed | per that license | Yes | No |
| 31 | Project combines two license regimes | 4.3, 5.5, 5.8 | Each part per its license | each owner | Combined noncommercial distribution is allowed only if every license allows it | per license | Partly: pair compatibility is not analyzed (R3-3) | Yes |
| 32 | Third party uses L's name to market their fork | 8.1, 8.2 | No | none | none | 9.2 | Yes | Marks are owner-declared, no clearance (D12) |
| 33 | Donations button on a noncommercial fork, no perks | 1.10 last paragraph, 1.11 | Yes (owner decision D9, 2026-12-04) | none | none | none | Yes | No |
| 34 | Sponsor pays a maintainer for support or priority features of the fork | 1.10(a),(b), last paragraph | No | L | none | none | Yes (a perk or support contract is Commercial Use, D9) | No |
| 35 | Developer owns a modification but does not own the original, and sells the modified product | 1.10(a),(f), 5.5 | No | L for the original, developer for own part | Developer's part is theirs; the original stays L's | unlicensed | Yes | No |
| 36 | Developer owns a modification and wants to license it commercially to a customer, without the original | 5.4, 5.8 | Yes, for the modification only if it works without the original | developer | Modification that contains no Original Work is the developer's alone | none | No (derivative boundary, R3-5) | Yes |
| 37 | Distributor ships a binary containing three separately licensed components, one is NSAL | 4.2, 4.3 | Noncommercially, if all three licenses allow | per component holder | NSAL part only noncommercial | 9.2 per license | Partly (R3-3) | Yes |
| 38 | Company funds a university research project that uses the code | 1.11, 1.10(c) | Yes if the university's use is noncommercial (funding alone does not change it, R3-6 owner decision 2026-12-04) | none | none | none | Yes | No |
| 39 | Freelancer modifies software for a client and hands over the modified code | 1.10(d), 3.1 | No | L | Client gets only what L's agreement gives | unlicensed | Yes | No |
| 40 | Noncommercial blog earns ad revenue from posts that discuss the code | 1.10(b) | Yes, if the service is not running the code for readers | none | none | none | No (R3-1 boundary) | Yes |
| 41 | Free service funded by advertising runs the software for users | 1.10(b) | No | L | none | unlicensed | Yes | No |
| 42 | Two independent Copyright Holders each contribute a portion; user wants commercial use | 3.3, 5.6 | No | each holder for their portion | Agreement from one holder does not cover the other | unlicensed as to the other portion | Yes | No |
| 43 | Downstream recipient gets a copy from an unauthorized distributor who removed notices | 2.2, 4.1 | Recipient's license comes from each Licensor, but notices missing | none | Recipient should restore the notices | 9.6 protects compliant recipients | No (R3-7) | Yes |
| 44 | A commercial license covers the Original Work, user also uses a modifier's addition not covered | 3.3 | No for the addition | modifier | Addition stays modifier's | unlicensed for that portion | Yes | No |
| 45 | Adversarial: Contributor leaves, withdraws consent after L issued a commercial sublicense | 6.1, 6.2, 9.5 | Without CLA, L had no commercial relicensing right at all | contributor | The sublicense may not cover the contributor's portion | n/a | Yes under 6.1 (a missing CLA means no right); remaining legal effect of withdrawal: No (R3-2) | Yes |
| 46 | Adversarial: User sues L's patent holder over an unrelated patent | 7.2 | Yes | none | none | Nothing ends | Yes | Yes (D10) |
| 47 | Adversarial: User sues Contributor C alleging C's portion infringes the user's patent | 7.2 | Patent license from C ends | none | Copyright licenses unaffected (7.3) | patent only | Yes | Yes (D10) |
| 48 | Adversarial: User says a one-line edit makes the whole product "their original", so use is noncommercial | 1.10(f), 5.2, 5.5 | No | L | Edit is the user's; the rest is L's | unlicensed | Yes | No |
| 49 | Adversarial: Employee at for-profit studies at home, then tells employer which code to deploy | 1.12, 1.10(c) | Learning yes; deployment no | L | none | none | Yes | No |
| 50 | Adversarial: Charity with a paid service arm uses the software in the service arm | 1.10(a),(c), 1.11 | No | L | none | none | Yes (activity decides, not status) | Yes |
| 51 | Adversarial: Government agency runs it in production for its own mission | 1.11 | Yes if not Commercial Use under the same test (R3-8 owner decision 2026-12-04) | none | none | none | Yes | No |
| 52 | Adversarial: Licensor changes notice commercial contact later; user relied on old address | 1.1, 3.2, 9.2 | Notice effect: new contact for new requests; notices already sent stay valid | L | none | none | No (R3-9) | No |
| 53 | A person copies the NSAL text or applies NSAL to their software and omits the logo from the README License section | 11.4(a), 11.6, 9.1 to 9.3 | Condition not met. Material breach; notice, and restoring the logo within 30 days cures it | L | none | none | Yes | No |
| 54 | A Logo Party shows the logo but shrinks it below 168 by 36, hides it in a collapsed section, stops its animation, swaps it or deletes NSAL-CREDITS.md | 11.4(a), (b), 11.6 | Not compliant: the logo and the credits file may not be removed, altered, hidden or replaced | L | none | none | Yes | No |
| 55 | A person only runs software they received and presents it to nobody | 11.4(b), 12.7 | Nothing to show. May not remove or hide the logo where the software already shows it. Whether that duty binds a mere end user is unreviewed | L | none | none | Partly (D16) | No |
| 56 | A company hosts the software as a service, ships it in an app or adds it to a bundle, package or container image | 11.4(a) to (c) | Shows the logo on its website and about or credits screen, and carries the logo and NSAL-CREDITS.md into the bundle | L | none | none | Yes | No |

## Result (internal judgment, not independent legal review)

- 56 scenarios. Marked clear: 46. Marked not clear or partly clear: 10 (rows 17, 21, 31, 36, 37, 40, 43, 45, 52, 55). Rows 53 to 56 were added for RC4 (D16). Rows 12, 33, 34, 38 and 51 were settled by owner decisions of 2026-12-04 (D8, D9, R3-6, R3-8); these are owner policy, not legal review.
- Every row marked not clear maps to a defect (R3-n) in [DRAFTING-DEFECTS.md](DRAFTING-DEFECTS.md) or an owner decision in [LEGAL-DECISIONS.md](LEGAL-DECISIONS.md). None is hidden.
- "Clear" here means one plausible reading to this reviewer. A court may differ.
