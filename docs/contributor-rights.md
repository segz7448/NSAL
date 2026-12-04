# Contributor rights model

Four separate things. They are never interchangeable.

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
| CLA (license, not assignment) | Needed if the project wants to offer contributions under commercial agreements. | The CLA.md draft. Explicit about relicensing so contributors do not grant it unknowingly. |
| Copyright assignment | Not recommended as a default. | Needs a separate, reviewed, signed document. NSAL never requires it. |
| Project-specific terms | Allowed | Must not contradict LICENSE. |

## Default in NSAL

Without a signed agreement a Contribution is licensed under NSAL only and no copyright is assigned (rc3/LICENSE 6.1). That means the Licensor cannot commercially relicense it (DD-6; ADDRESSED IN DRAFT). Projects that want to must collect CLA acceptance first.

## Questions the CLA answers

| Question | Answer (CLA.md draft) |
|---|---|
| Who owns the Contribution? | The contributor (Sec 3e). |
| Does the contributor keep copyright? | Yes. |
| License granted? | Project license to everyone, plus a perpetual non-exclusive license to Nova Inc. for use as part of the project (3a, 3b). |
| Commercial relicensing? | Yes, only as part of the project, stated expressly (3c). Not alone and not by assignment. Open decision D7. |
| Patents? | Limited grant, ends on a patent suit (3d). |
| Third-party code? | Must be identified with its license (Sec 2). |
| How is acceptance recorded? | Not decided (D6). Until it is, no one has accepted and external contributions should not be merged. |
| Withdrawn or rejected contributions? | A rejected one is never used. Licenses already granted for used contributions survive (Sec 6). Withdrawal cannot undo them where the law does not allow it. |

## Models, side by side

| Model | Who can relicense commercially | Ownership | Status |
|---|---|---|---|
| NSAL only | Only the contributor | Contributor | Default today |
| CLA (license) | Nova Inc., as part of the project, disclosed | Contributor | Drafted, not in force |
| Assignment | The assignee | Assignee | Not offered, separate agreement only |

Independent adopters pick their own model. Nova's CLA applies only to repositories that reference it.

## Auditable acceptance process (designed, not built)

A casual pull-request comment is not enough proof for relicensing. Options for D6: a CLA signing service, or signed commits plus a recorded `Signed-off-by` linked to a CLA version hash. Records needed: contributor identity, GitHub handle, repository, CLA version and checksum, acceptance date, the commit or PR, and employer authority where relevant ([template](../templates/cla-acceptance-record.md)). Records with personal details must stay outside the public repository.

Until the process exists, do not claim contributors accepted the CLA and do not merge external contributions under it.
