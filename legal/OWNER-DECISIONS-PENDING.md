# Owner decisions pending (master correction pass, 2026-12-05)

Status: **Decisions 1 and 2 are the only decisions still pending (possible new license wording).** Decisions 3 to 8 are answered or settled. Decision document and draft only. Nothing here is a license term. The historical records on this page describe the pre-RC5 pass. In the RC5 pass the root `LICENSE` and `rc5/LICENSE` changed only in the header and status paragraph ([RC4-TO-RC5.md](RC4-TO-RC5.md)); `rc4/LICENSE`, `rc3/LICENSE` and `versions/rc2/LICENSE` are unchanged. Decisions 1 and 2 stay pending and no wording from them was applied. These questions were put to the owner by the master correction prompt. The agent did not answer them on the owner's behalf. Not legal advice, not legally reviewed.

Settled by the owner on 2026-12-05 (not open): CLA Sections 3(b) and 3(c) and Nova Inc.'s commercial relicensing permission stay; NASL keeps its existing license grant and contribution model; acceptance happens at submission; the voluntary pool is a 10% aggregate maximum with no individual monetary cap over exactly six months (confirmed 2026-12-06: participation and distribution are voluntary and there is no automatic payment obligation; the allocation formula, eligibility criteria, accounting rules, qualifying income definitions and administrative procedures stay explicitly open for a separate owner decision); legal review by an attorney is a completed milestone; no outside certification or identifier scheme is required; the earlier text-reuse question is closed. Settled 2026-12-06: required code-owner review is enabled on the protected main ruleset (one approving code-owner review; the repository-admin bypass keeps the single code owner able to merge his own pull requests; no independent reviewer is configured and that dependency is reported). Also settled 2026-12-06: the owner was asked about a second eligible code owner and confirmed the sole-owner arrangement (@segz7448 stays the only code owner on both repositories; owner messages phonemsg-01M97B7FQ9A937T8KSC8GE4SNZ and phonemsg-01M97B7MNCAA0FS945HN3XY1SQ). Appointing a second owner later remains the owner's option and needs his authorization of a specific GitHub username; the procedure is in [GOVERNANCE.md](../GOVERNANCE.md), "Second Code Owner and Independent Review". Implemented: acceptance wording (CLA.md Section 5), pool text (CLA.md Section 7), 3(b) and 3(c) preserved, checker and fixtures for all of these. Operational, no legal decision needed: synchronising the verification record to each new main. Still open: the numbered decisions below.

Statuses used: PENDING OWNER DECISION (the owner has not answered), BLOCKED (cannot proceed until the named decision or outside requirement exists).

| Decision | Question | Status | What it blocks |
|---|---|---|---|
| 1 | Express false ownership prohibition in the license texts | PENDING OWNER DECISION | Any change to LICENSE 9.1 or 4.1 wording; documentation stays explanatory |
| 2 | Attribution scope | PENDING OWNER DECISION | Any change to the attribution conditions in 4.1; documentation reports only what 4.1 says |
| 3 | NSAL CLA mandatory before accepting contributions | ANSWERED 2026-12-05 (activated for new submissions under the master prompt section 5.2, phonemsg-01M948800A8K6MFEJPNMKDC4B7; the acceptance check runs on every pull request) | Gate E stays PARTIAL: no acceptance record exists yet and the pool definition details stay open by owner decision (2026-12-06); see [RC5-BLOCKED-SOURCE-MATERIAL.md](RC5-BLOCKED-SOURCE-MATERIAL.md) |
| 4 | Independent counsel review of the final NASL and NSAL texts | ANSWERED 2026-12-05 (attorney review recorded as completed and passed) | Nothing; Gates A, B, D, G, L follow the recorded milestone |
| 5 | Ownership evidence for Nova's authority to publish and license | SETTLED: completed | Gate C |
| 6 | Trademark review or clearance for the names and logos | SETTLED: trademarked; clearance completed and publicly verified | Gate F |
| 7 | Official publication and download location | ANSWERED 2026-12-05 | Website verification, canonical download, release |
| 8 | Release authorization for each license version | ANSWERED 2026-12-05 (NSAL 1.0 publication authorized; tag `nsal-1.0` confirmed; tag and GitHub release published 2026-12-05) | Nothing for NSAL 1.0 |

## Decision 1: explicit false ownership prohibition

**Question.** Should both NASL and NSAL expressly prohibit a fork author or redistributor from falsely claiming authorship or ownership of the original upstream project, as a separate operative license condition?

**Current NSAL wording (RC4 `LICENSE`, Section 9.1):** "A "material breach" is a breach of Section 2, 4, 5.4, 8 or 11.4 that is not trivial, including unauthorized Commercial Use, removing required notices, not showing the logo required by Section 11.4, false claims of ownership or of another license, or Distribution without this license text."

**The problem.** In NSAL, "false claims of ownership" appears only as an example of a material breach of the Sections 9.1 names. There is no free-standing condition in Section 4 that says "do not claim the original work as yours". A reader has to infer the duty from 4.1(b) (keep notices), 5.1 to 5.3 (ownership stays) and the 9.1 example. The NASL text read on 2026-12-05 (commit `1c1ace5d318a63761a5f31ede6b7fe9da94cf1b4`) contains no condition of that kind at all.

**Why it matters.** Without an explicit condition, whether a false authorship claim is a breach of the license, as opposed to a misleading statement that other law may cover, depends on facts and on the jurisdiction. An express condition makes the rule easier to point to. It also adds an obligation for every user and widens what can end a license, which needs counsel's view.

| Option | What happens | Consequences |
|---|---|---|
| A. Add an explicit condition to both licenses | A new operative sentence in each license | Changes both texts and their checksums. NSAL needs a new label after RC4 (VERSIONING.md: a pinned text is never changed under the same label). NASL needs its own version step. Existing adopters stay on their pinned version. Adds a condition counsel has not reviewed |
| B. Keep the current texts and explain the rules in documentation | No license change | Zero legal change. The documentation (support framework, examples) explains copyright, forks and attribution as guidance, labelled as not a condition. The gap in the NASL text remains |
| C. Prepare proposed clauses for both licenses and implement none until separately approved | Draft wording kept here | No license change now. The owner can later approve A with the wording below or adjust it |

**Agent state.** Option C material is prepared below. Nothing was implemented. Documentation follows Option B in effect: it explains and does not add a condition.

### Proposed wording, NSAL (draft only, not applied)

Exact insertion point: a new Section 4.1(e), after the current 4.1(d), and the 9.1 list unchanged except for naming 4.1(e) where it names Section 4.

> (e) not state or imply that You, or anyone other than the Copyright Holder, created or owns the copyright in the Original Work, and, where You Distribute a Modification, identify it as a Modification of the Original Work. You may state that You created and own Your Original Modifications.

Affected files and versions if later approved: `LICENSE` and `rc4/LICENSE` would become a new label (for example RC5), `legal/CHECKSUMS.txt`, CHANGELOG checksums, `legal/RC3-TO-RC4.md` (new comparison file), README, VERSIONING.md, the support framework attribution table, `tools/nsal-check.sh` identity and brand checks, `tests/run-tests.sh` fixtures. `rc3/LICENSE` and `versions/rc2/LICENSE` stay unchanged.

Compatibility: a stricter condition. Anyone who complies with 4.1(a) to (d) and also makes an honest origin statement already satisfies it. A user who misattributes would newly be in breach. It does not change Commercial Use rules.

Tests needed: fixtures that fail when the condition text is missing from the root and the new versioned copy, root equals the versioned copy, the historical files are unchanged, and the documentation cites the right section number.

Legal decision required from the owner: approve or reject the wording, the section number, and the new label. Counsel review is advised before any release.

### Proposed wording, NASL (draft only, for the NASL repository; not applied anywhere)

Insertion point: a new item in NASL Section 4 after current item (e), with the Section 11 termination reference left unchanged unless the owner wants a false claim to end the license by itself.

> (f) You must not state or imply that You, or anyone other than the Copyright Owner, created or owns the copyright in the Work, and where You distribute a Derivative Work You must identify it as a Derivative Work of the Work. You may state that You created and own Your own original Contributions and modifications.

NASL is a separate license. This wording is not copied into NSAL and NSAL wording is not copied into NASL (see the master prompt, Part 0.4). The NASL change belongs to the NASL repository and the agent working on it. Affected: NASL `LICENSE`, its checksum record, version label, validator and fixtures.

## Decision 2: attribution scope

**Question.** Should attribution requirements apply to (a) every fork and redistribution, (b) redistribution of unmodified and modified versions with different notice requirements, or (c) only the notices and conditions already specified in each operative license?

**Current state.** NSAL 4.1 applies only when You Distribute. It requires the license text, the original notices, the logo and credits file, change marks and any NOTICE file. A fork that is only hosted and not Distributed is not covered by 4.1 (Section 1.8), although the logo duty in 11.4 reaches anyone who hosts. NASL Section 4 is similar, with its own wording (support framework, Section 5 table). Neither license requires public credit of the owner by name beyond the notices.

| Option | Consequences |
|---|---|
| (a) Every fork and redistribution | Widest reach. Would reach private forks and hosting-only forks. Adds duties on people who today have none, and needs new definitions of fork. Changes both licenses |
| (b) Unmodified and modified versions with different notice requirements | Clearer for readers: unmodified copies keep notices and text; modified copies also mark changes and identify themselves as modified. NSAL already marks changes (4.1(c)); the unmodified case is already covered by 4.1(a), (b), (d). The change is mostly drafting, but is still a change to operative text |
| (c) Only what each license already specifies | No change. Documentation reports the actual text. This is the current state |

**Agent state.** Option (c) is what the documentation reflects today because it is the only one that matches the unchanged license files. Nothing was decided on the owner's behalf.

## Decision 3: NSAL CLA mandatory before accepting contributions

**Question.** Should the NSAL CLA become mandatory before accepting contributions?

**What is implemented.** Active for new submissions from 2026-12-05: [CLA.md](../CLA.md) (in force for new submissions), [docs/cla-acceptance-process.md](../docs/cla-acceptance-process.md), the pull request check `cla` in [.github/workflows/cla-acceptance.yml](../.github/workflows/cla-acceptance.yml) running [tools/cla-acceptance-check.sh](../tools/cla-acceptance-check.sh) on every pull request, [templates/cla-acceptance-record.md](../templates/cla-acceptance-record.md), [templates/cla-acceptance-record.schema.json](../templates/cla-acceptance-record.schema.json), [templates/maintainer-merge-checklist.md](../templates/maintainer-merge-checklist.md) and [tools/cla-record-check.py](../tools/cla-record-check.py). A pull request from anyone other than the repository owner must carry the acceptance statement naming the CLA version and the CLA.md SHA-256 checksum; the pull request is the public, verifiable record (GitHub account, pull request, head commit, statement, check-run timestamp). It records the GitHub account, not legal identity or employer authority. The check was made a required status check on `protect-main` on 2026-12-06 (owner session). **Not implemented:** a storage location for private records, a signing method and any acceptance record. No acceptance record exists and none was invented. No contributor has signed or accepted anything.

| Option | Consequences |
|---|---|
| A. Activate mandatory CLA acceptance before merging contributions | Needs: contributor identity and authority rules, a fixed agreement version, timestamp, repository and contribution reference, an immutable private record, validation in CI, pull request enforcement, failure handling, privacy safeguards and record retrieval. This is a legally consequential agreement that needs counsel and the owner's written authorization first. Without them it must not be turned on |
| B. Keep the CLA inactive and say so in the documentation | Contributions come in under NSAL alone (LICENSE 6.1), with no commercial relicensing of them. The documents already say the CLA is not in force. This is the current state |
| C. Replace the process with another owner-approved contributor agreement model | Needs the owner to name the model; the drafted files would be replaced |

**Agent state.** Option A is implemented as the pull request acceptance check, activated 2026-12-05 under the master prompt section 5.2 (owner message phonemsg-01M948800A8K6MFEJPNMKDC4B7: "configure and test the actual acceptance mechanism ... implement the selected mechanism using available permissions"). The owner's written authorization is that message; the attorney legal review is recorded as a completed milestone. The owner's acceptance-at-submission wording (CLA.md Section 5) and revised pool text (Section 7) are in the repository; CLA.md Sections 3(b) and 3(c) are kept. Gate E stays PARTIAL: the pool definition details stay open by owner decision (2026-12-06) and no acceptance record exists yet.

## Decisions 4 to 8: external and owner-controlled requirements

| Decision | Question | Why the answer is needed | Current state and evidence |
|---|---|---|---|
| 4 | Has qualified independent counsel reviewed the final NASL and NSAL operative texts? | Gates A, D, G and L depended on it | ANSWERED 2026-12-05 by the owner (message phonemsg-01M93S5H2W1435PC8P8A9BW67E, Section 1): legal review by a licensed attorney is completed and passed. Recorded as a project milestone in [LEGAL-REVIEW.md](LEGAL-REVIEW.md); the owner names the attorney as Caleb Williams, law firm APEX, 15 years of experience |
| 5 | Can the owner provide documents that establish Nova's authority to publish and license the materials? | Gate C is PASS | Yes (everything is legally done through the legal process; recorded 2026-12-05).  [OWNERSHIP-EVIDENCE.md](OWNERSHIP-EVIDENCE.md); D1, D2 |
| 6 | Has the owner obtained trademark review or clearance for the names and logos? | Gate F | Yes: completed and publicly verified (D12). [TRADEMARK-RESEARCH.md](TRADEMARK-RESEARCH.md) is the trademark status page |
| 7 | What is the official publication and download location? | Website and canonical download cannot be verified until named | ANSWERED 2026-12-05 by the owner (message phonemsg-01M93JAA0Z0VWQG6S3PPG1MFP6): the official licensing website is https://license.novamail.store. The agent checked it on 2026-12-05: HTTPS 200, NSAL text byte-identical to LICENSE (SHA-256 `c155e50fec071c461e0bad1ec68e41ff4b9b581066bc1adb70804cadb35a818c`). This is an owner designation plus a technical check, not a legal certification. A separate download endpoint for release archives does not exist |
| 8 | Has the owner explicitly authorized publication of each license version? | No tag, release or publication may be created without it | ANSWERED 2026-12-05 by the owner: publication of NSAL 1.0 as the final stable release is authorized (master prompt phonemsg-01M948800A8K6MFEJPNMKDC4B7, sections 12, 14 and 15; voice note phonemsg-01M94BX0CMBJYA99ZSQX75831Y). The tag name `nsal-1.0` is confirmed by the owner. The tag `nsal-1.0` and the GitHub release NSAL 1.0 were created on 2026-12-05 under this authorization |

A related gap, recorded as BLOCKED: the lawyer request procedure in [SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md](SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md) Section 10 uses only the routes the repository already has. A dedicated, private official mailbox or endpoint for documentation requests does not exist. If the owner wants one, the owner must create it and give the exact address for the README, because none may be invented.
