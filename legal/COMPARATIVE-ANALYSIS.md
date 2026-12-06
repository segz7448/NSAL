# Comparative analysis: MIT and Apache 2.0 as NSAL's reference licenses

Owner decision D15 (see [LEGAL-DECISIONS.md](LEGAL-DECISIONS.md), [ADR 0002](../decisions/0002-mit-and-apache-drafting-foundations.md)): the MIT License and the Apache License, Version 2.0 are the two principal drafting foundations for NSAL RC3. This is an internal drafting analysis, not legal advice or independent legal review.

## Sources actually read

Both texts were fetched and read on 2026-12-04 by the drafting agent.

| Source | URL | Accessed | Read |
|---|---|---|---|
| MIT License (primary text page) | the canonical published MIT License text page (the publishing body's domain is not recorded in this repository) | 2026-12-04 | Full text (permission grant, notice condition, warranty and liability paragraph) |
| Apache License 2.0 (text) | https://www.apache.org/licenses/LICENSE-2.0.txt | 2026-12-04 | Full text, Sections 1 to 9 and the appendix |

No other license text was read for this revision. Earlier RC2 comparisons of other licenses are not repeated here and nothing in RC3 relies on them (see "Other licenses" below).

## Independent drafting and reuse

RC3 is independently written. No sentence of the MIT or Apache text is reproduced. The structural ideas used are listed below. Section numbers refer to [rc3/LICENSE](../rc3/LICENSE). NSAL is not described here as a legal derivative of either license; whether that description would be accurate is a question for counsel. The Apache Software Foundation permits reuse of Apache 2.0 text, and a modified license must not be called the Apache License. RC3 says so in its Section 11.2. If any exact third party wording is ever proposed, it must first be listed here with its source, reuse terms and reason.

## MIT: what NSAL takes and what it refuses

| MIT feature | Purpose | NSAL adaptation | Why NSAL differs | Compatibility note |
|---|---|---|---|---|
| Short, readable permission paragraph | Developers can read it in a minute | Plain verbs in 2.1 (view, copy, study, run, modify, distribute); one sentence per condition | Needs more clauses because NSAL has a commercial boundary | Readability is a goal, not a legal claim |
| "Permission is hereby granted, free of charge, to any person ... to deal in the Software without restriction, including ... use, copy, modify, merge, publish, distribute, sublicense, and/or sell" | Unrestricted grant | Not imported. 2.1 limits the grant to Noncommercial Purpose and Evaluation; "sell" and "sublicense" are withheld (2.2, 2.3, 3.1) | NSAL reserves commercial exploitation for written agreement | MIT permits commercial use; NSAL does not. They are not interchangeable |
| Copyright notice and permission notice must be included in all copies or substantial portions | Attribution that travels | 4.1(a) and (b), including Object Form (4.2) | Adds change notices and Object Form wording | Compatible in spirit |
| Warranty disclaimer in capitals, authors and holders not liable | Clear disclaimer | 10.1 and 10.2 | Adds statutory exceptions (10.3), which MIT does not state | Disclaimer may not be enforceable everywhere |
| Short text for independent developers | Adoptability | Universal text plus a three line notice (templates/copyright-notice.txt) | NSAL has legal concepts MIT lacks | none |

## Apache 2.0: provision by provision

| Apache provision | Original purpose | NSAL treatment (section) | Why NSAL needs a different result | Compatibility or legal issue |
|---|---|---|---|---|
| 1 Definitions (License, Licensor, Legal Entity, You, Source, Object, Work, Derivative Works, Contribution, Contributor) | Fix terms before use | Section 1; adds Copyright Holder, Commercial Use, Noncommercial Purpose, Permitted Personal Learning, Evaluation, Commercial Agreement, Authorized Representative | Apache has no commercial concept. "Licensor" in Apache includes a copyright owner or an entity authorized by the owner; NSAL says a Licensor grants only what it owns (1.1) | Apache's "Derivative Works" excludes works that remain separable or only link; NSAL 1.5 follows the same principle in its own words |
| 2 Grant of Copyright License (perpetual, worldwide, non-exclusive, no-charge, royalty-free, irrevocable; reproduce, prepare derivatives, display, perform, sublicense, distribute) | Broad grant | 2.1 to 2.4: worldwide, non-exclusive, royalty-free, non-transferable, limited purposes, reserved rights, no implied license | NSAL is neither perpetual nor irrevocable (terminable under 9), and it withholds sublicensing and commercial rights | Apache is irrevocable except for patent termination. NSAL is not. A recipient used to Apache must not assume NSAL has the same permanence |
| 3 Grant of Patent License (each Contributor; necessary claims; patent litigation termination) | Protect users from patent claims by contributors | 7.1 to 7.3 | NSAL limits it to the permitted uses and does not make it irrevocable. Narrower trigger: only suits against a Licensor or Contributor over its portion, and only patent licenses end | Apache 3 terminates patent licenses on any suit alleging the Work infringes a patent. RC3 chooses a narrower rule as a proposal (D10) |
| 4 Redistribution (Source or Object; give copy of license; mark changed files; keep notices; NOTICE file; add own copyright; add different terms for Your modifications) | Keep attribution and terms attached | Section 4 for the conditions; 5.4 licenses Original Modifications to recipients under NSAL on Distribution | Apache lets a distributor add different terms for modifications as a whole. NSAL does not, because the commercial boundary must travel. The modifier keeps commercial rights over own portion (5.4) | NSAL redistribution of a combined work needs each holder's commercial agreement for commercial use (3.3, 5.5) |
| 5 Submission of Contributions (inbound under the License unless stated; separate agreements preserved) | Inbound equals outbound | 6.1 to 6.3 | NSAL says expressly that no commercial relicensing right and no assignment arise from the license alone | Matches Apache's default and its respect for separate agreements |
| 6 Trademarks | No implied mark rights, allow reasonable and customary origin description | 8.1 to 8.3 | Adds no registration or clearance claim and a no-endorsement sentence | NSAL name use by others is limited to truthful license identification |
| 7 Disclaimer of Warranty | Disclaim | 10.1 | Adds security and availability explicitly | none |
| 8 Limitation of Liability (applicable law, deliberate and grossly negligent acts excepted) | Limit damages | 10.2 and 10.3 | Adds consumer-protection and personal-injury exceptions and a severable reading | Enforceability varies by country |
| 9 Accepting Warranty or Additional Liability | Allow paid support | Not imported | Out of scope for a source-available license; can be handled in a Commercial Agreement | none |
| Appendix (how to apply: boilerplate notice in each file) | Adoption | templates/copyright-notice.txt | Adds a commercial contact line | none |
| (not present in Apache) Termination for breach | Apache has none | 9.1 to 9.9 | NSAL conditions its grants, so it needs breach, notice, cure and reinstatement | Standard approach in many licenses; to be reviewed |

## Commercial use differences, stated plainly

MIT and Apache 2.0 ordinarily permit commercial use. NSAL deliberately does not. Commercial exploitation under NSAL requires a written Commercial Agreement from the relevant Copyright Holder (Section 3). RC3 does not claim MIT or Apache compatibility and software under NSAL is not open source.

## Not used

GPL 3.0, PolyForm and Business Source License are not drafting foundations (D15). RC3 imports no copyleft, no source disclosure obligation (4.5) and no change date. Other licenses may be named in [LICENSE-COMPATIBILITY.md](LICENSE-COMPATIBILITY.md) as comparison context only, and their terms do not become NSAL requirements.

## Other licenses (context)

The RC2 analysis mentioned other licenses by name from the drafting agent's general knowledge, not from fresh reading of their official texts. Those statements are not relied on by RC3 and are not claimed as reviewed here.
