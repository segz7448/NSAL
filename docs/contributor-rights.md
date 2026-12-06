# Contributor rights model

Five separate things. They are never interchangeable.

| Concept | What it is | Moves ownership? |
|---|---|---|
| Copyright ownership | Who owns the work | n/a |
| Copyright license grant | Permission to use the work | No |
| Patent grant | Permission under patents | No |
| Copyright assignment | Transfer of ownership, in a signed writing | Yes |
| Commercial sublicensing | Permission to license the contribution onward for money | No |

## Options evaluated

| Option | Fit for NSAL | Notes |
|---|---|---|
| Developer Certificate of Origin (sign-off) | Good for "I have the right to submit". Does not grant commercial relicensing. | Fine for adopters who never relicense contributions. |
| CLA (license, not assignment) | Needed if the project wants to offer contributions under commercial agreements. | CLA.md (Version 1.0, in force for new submissions from 2026-12-05). Explicit about relicensing so contributors do not grant it unknowingly. |
| Copyright assignment | Not recommended as a default. | Needs a separate, reviewed, signed document. NSAL never requires it. |
| Project-specific terms | Allowed | Must not contradict LICENSE. |

## Default in NSAL

Without a signed agreement a Contribution is licensed under NSAL only and no copyright is assigned (rc3/LICENSE 6.1). That means the Licensor cannot commercially relicense it (DD-6; ADDRESSED IN DRAFT). Projects that want to must collect CLA acceptance first.

## Questions the CLA answers

| Question | Answer (CLA.md Version 1.0) |
|---|---|
| Who owns the Contribution? | The contributor (Sec 3e). |
| Does the contributor keep copyright? | Yes. |
| License granted? | Project license to everyone, plus a perpetual non-exclusive license to Nova Inc. for use as part of the project (3a, 3b). |
| Commercial relicensing? | Yes, only as part of the project, stated expressly (3c). Not alone and not by assignment. Decided by the owner, D7, 2026-12-04: kept as drafted. |
| Patents? | Limited grant, ends on a patent suit (3d). |
| Third-party code? | Must be identified with its license (Sec 2). |
| How is acceptance recorded? | Acceptance happens when the contribution is submitted (owner wording, CLA.md Section 5); the project keeps the record. The process in [cla-acceptance-process.md](cla-acceptance-process.md) is the adopted mechanism (owner decision D6, 2026-12-04), active for new submissions from 2026-12-05: the pull request check enforces the acceptance statement. Until a valid record exists, no one has accepted the CLA and the extra CLA rights are not claimed. |
| Withdrawn or rejected contributions? | A rejected one is never used. A license granted under rc3/LICENSE 6.1 ends only under Section 9 (R3-2, owner decision 2026-12-04); whether local law limits that is unknown and varies by country. |

## Models, side by side

| Model | Who can relicense commercially | Ownership | Status |
|---|---|---|---|
| NSAL only | Only the contributor | Contributor | Default today |
| CLA (license) | Nova Inc., as part of the project, disclosed | Contributor | In force for new submissions from 2026-12-05 (Sections 3, 5 and 7); no acceptance record exists yet |
| Assignment | The assignee | Assignee | Not offered, separate agreement only |

Independent adopters pick their own model. Nova's CLA applies only to repositories that reference it.

## Voluntary contributor pool

CLA.md Section 7 carries the voluntary pool text. The applicable Licensor or rights holder receiving eligible licensing income may choose to establish and distribute a pool. The aggregate maximum is 10% and does not rise with the number of contributors. There is no separate individual monetary cap. The sharing period is exactly six months. Sharing is voluntary, with no automatic royalty, no guaranteed payment and no automatic recurring obligation. It does not transfer copyright and does not change Nova Inc.'s commercial permission in CLA.md Sections 3(b) and 3(c). It does not give Nova Inc. ownership of an independent adopter's project. The income base, allocation method, qualifying records and period rules are not defined; the owner confirmed the agreed terms on 2026-12-06 and explicitly kept these details open for a separate decision ([legal/RC5-BLOCKED-SOURCE-MATERIAL.md](../legal/RC5-BLOCKED-SOURCE-MATERIAL.md)).

## Auditable acceptance process (adopted mechanism, active for new submissions)

A casual pull-request comment is not enough proof for relicensing. The mechanism, the record schema, the validator and the maintainer checklist are in [cla-acceptance-process.md](cla-acceptance-process.md). The process is adopted by owner decision (D6, 2026-12-04) and active for new submissions from 2026-12-05: the pull request check requires the acceptance statement from every author other than the repository owner. No acceptance record exists yet. The owner's acceptance-at-submission wording is in CLA.md Section 5 and the voluntary pool text is in Section 7. The pool's open definition details are listed in [legal/RC5-BLOCKED-SOURCE-MATERIAL.md](../legal/RC5-BLOCKED-SOURCE-MATERIAL.md).

Until a valid record exists, do not claim a contributor accepted the CLA and do not use the extra CLA rights. A default NSAL-only contribution may still be accepted by the maintainer (rc3/LICENSE 6.1, 6.3).

## Example: NSAL only versus the CLA (D7)

A contributor submits a bug fix. Under NSAL alone the project and recipients get the rights in rc3/LICENSE 6.1 and the project has no commercial relicensing right. If the contributor has also accepted the CLA on record, the project (Nova Inc.) may include the fix, as part of the project, in commercial agreements with others (CLA 3(c)). It may not license the fix apart from the project and it does not own it. See [legal/CONTRIBUTION-ANALYSIS.md](../legal/CONTRIBUTION-ANALYSIS.md).
