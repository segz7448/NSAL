# CLA acceptance process (adopted mechanism, ACTIVE for new submissions from 2026-12-05)

**Status: adopted as the acceptance mechanism by owner decision (D6, 2026-12-04), ACTIVE for new submissions from 2026-12-05.** Activated under the master prompt section 5.2 (owner message phonemsg-01M948800A8K6MFEJPNMKDC4B7; Decision 3 answered). The CLA is in force for new submissions. No contributor has accepted the CLA yet and no acceptance record exists. This file describes how acceptance is recorded and checked. It does not choose a legal method for the owner and does not name any signing service. The owner's acceptance-at-submission wording is in CLA.md Section 5 and the voluntary pool text is in Section 7; the pool definition details kept open by owner decision (2026-12-06) are listed in [legal/RC5-BLOCKED-SOURCE-MATERIAL.md](../legal/RC5-BLOCKED-SOURCE-MATERIAL.md).

**Activated 2026-12-05 (Decision 3 answered, [legal/OWNER-DECISIONS-PENDING.md](../legal/OWNER-DECISIONS-PENDING.md)):** the acceptance mechanism is the pull request check `cla` in [.github/workflows/cla-acceptance.yml](../.github/workflows/cla-acceptance.yml), which runs [tools/cla-acceptance-check.sh](../tools/cla-acceptance-check.sh) on every pull request (opened, edited, synchronized, reopened). A pull request from anyone other than the repository owner must carry this statement in its body: `I accept the Nova Inc. Contributor License Agreement Version 1.0 (CLA.md SHA-256 <checksum>)`. The check recomputes the version and the CLA.md checksum from the tree being checked and fails without an exact match. The verifiable record is the pull request itself: the GitHub account, the pull request number, the head commit, the statement text and the check-run timestamp. The record shows that the GitHub account submitted the statement; it does not prove legal identity, employer authority or consent beyond the statement. Since 2026-12-06 the check is a required status check in the `protect-main` ruleset (set in the owner's signed-in session and read back on the ruleset settings page; enforcement not yet tested by a failing pull request). The record template, schema and `tools/cla-record-check.py` stay for the fuller private record (contact details, employer or client authority), which is kept outside the public repository. The mechanism is tested by fixtures in tests/run-tests.sh; no external contribution has exercised the live check yet. No acceptance record exists and none was invented.

Related: [CLA.md](../CLA.md), [contributor-rights.md](contributor-rights.md), [templates/cla-acceptance-record.md](../templates/cla-acceptance-record.md), [templates/cla-acceptance-record.schema.json](../templates/cla-acceptance-record.schema.json), [templates/maintainer-merge-checklist.md](../templates/maintainer-merge-checklist.md), [legal/CONTRIBUTION-ANALYSIS.md](../legal/CONTRIBUTION-ANALYSIS.md).

**Owner wording, 2026-12-05:** [CLA.md](../CLA.md) Section 5 carries the owner's acceptance-at-submission wording: acceptance happens when the contribution is submitted, the project retains an appropriate record, and a later commercial arrangement does not require a new acceptance. This process describes the record the project keeps. The CLA is in force for new submissions from 2026-12-05.

## 1. Default contributions are not blocked

Under [LICENSE](../LICENSE) 6.1, a Contribution is licensed under NSAL alone without any CLA. A maintainer may accept such a Contribution (6.3 lets the Licensor decline any Contribution). What a maintainer must not do without a valid record is use the extra CLA rights, in particular commercial relicensing.

| Contribution type | Condition | Project may do |
|---|---|---|
| NSAL only (default) | None beyond LICENSE 6 | What NSAL says. No commercial relicensing of it |
| CLA | A valid acceptance record exists for that contributor, CLA version and contribution | The CLA 3(b) and 3(c) rights, as disclosed |
| Assignment | Separate signed agreement | Owner rights, not offered |

If no valid record exists, the contributor must not be treated as having accepted the CLA.

## 2. Methods evaluated (the process is the adopted mechanism, owner decision D6, 2026-12-04; the method for a record is chosen when that record is made)

| Method | What it gives | Limits |
|---|---|---|
| Electronic signature through a signing provider | Strong signer identity and timestamp, provider keeps the audit trail | Needs a provider and cost. No provider is chosen or connected |
| Signed agreement kept in private storage | Clear paper trail | Manual; storage and access must be set up by the owner |
| Signed commits plus a recorded sign-off line naming CLA version and checksum | Links acceptance to code | Does not prove legal identity or employer authority alone; the approved mechanism decides |
| GitHub-based acceptance with an external auditable record | Convenient | The external record is what carries the weight |
| Pull request comment alone | Easy | **Not treated as sufficient proof** |

## 3. Record contents

Machine-readable schema: [templates/cla-acceptance-record.schema.json](../templates/cla-acceptance-record.schema.json). The record carries: contributor legal name, GitHub account, private contact, repository, CLA version and SHA-256, acceptance date and time (UTC), acceptance method, pull request or commit, capacity (personal, employer or client), employer or client name and authority evidence reference when not personal, the exact scope of rights accepted, and who recorded it. Identity documents and employer agreements are never stored in Git.

## 4. Private storage

Records contain personal data. Keep them outside the public repository, in access-controlled storage chosen by the owner. The owner must choose and supply the location. Only a record ID (not the personal details) may be mentioned in a pull request. The storage location, access list and retention period are chosen by the legal maintainer when the first record is made (D6, 2026-12-04). Nothing in this repository claims such storage exists.

## 5. Matching an accepted CLA version to a contribution

1. Compute the SHA-256 of the CLA file at the contribution's base commit.
2. Find a record for that GitHub account whose `cla_sha256` equals it and whose scope covers the contribution.
3. Check the acceptance time is before the contribution is merged.
4. For an employer or client contribution, check the authority reference is present.
5. Record the record ID against the pull request (private note).

## 6. Validator

`python3 tools/cla-record-check.py <record.json> [--cla CLA.md] [--merge-time ISO] [--mode completeness|enforce] [--compare OTHER.json]` does three different checks, and its output says which ran:

1. **Completeness:** every field is present with an allowed value. Always runs.
2. **Checksum match:** `cla_sha256` equals the SHA-256 of the CLA file given with `--cla`. Runs only when `--cla` is given.
3. **Acceptance before merge:** the acceptance time is not after `--merge-time`. Runs only when `--merge-time` is given.

A completeness-only run (the default, with neither option) is never proof of checks 2 or 3, and the tool prints what it did not verify. It never proves identity, consent or legal effect. `--mode enforce` fails unless both `--cla` and `--merge-time` are given; it is the validation path for the fuller private record, which is kept outside the public repository. `--compare` reports a duplicate record ID or a conflicting record for the same account and contribution. A record without a scope is rejected. A missing record is not a pass.

## 7. Status as five separate facts (current)

| Fact | Status |
|---|---|
| CLA text approved | Yes. CLA.md Version 1.0, text approved by the owner |
| CLA activated by the owner | Yes. In force for new submissions from 2026-12-05 (owner message phonemsg-01M948800A8K6MFEJPNMKDC4B7) |
| Submission process enforces acceptance | Yes, for pull requests: the `cla` workflow runs tools/cla-acceptance-check.sh and fails without the exact statement. It is a required status check on `protect-main` since 2026-12-06 (owner session, read back on the settings page), and it does not cover direct pushes by people with write access |
| A particular contributor accepted the CLA | None recorded. No non-owner contribution has been submitted through the check |
| Evidence retained | The pull request body, account, head commit and check run are the public record. No private storage exists; the fuller private record is not set up |

Status in six separate terms (read 2026-12-06; none implies the next):

| Term | State |
|---|---|
| CLA published | Yes. CLA.md Version 1.0 is in the repository and in the 1.0 release archive; main differs from the published copy only by the sentence removed from line 5 (see CHANGELOG) |
| CLA technically validated | Yes, for structure and checksum, by `tools/nsal-check.sh` and `tools/cla-acceptance-check.sh` |
| CLA acceptance required | By the contributor text and the `cla-acceptance` workflow, which fails a pull request without the statement. Enforced by the ruleset since 2026-12-06: `cla` is a required status check on `protect-main` next to `check` (read back on the settings page after the owner saved it; not yet tested by a failing pull request) |
| CLA acceptance received | None. No non-owner pull request has been submitted |
| Acceptance record stored | No. The public pull request is the only record; no private store exists and none is claimed |
| Acceptance verified | No record exists to verify |

Done 2026-12-06 (owner's signed-in session with GitHub confirmation): the required status check `cla` (GitHub Actions) was added to the ruleset `protect-main`. Remaining and not done: private storage for the fuller acceptance record, and a first real contribution that exercises the check.

A passing workflow run proves only that the statement text matched. It does not prove who the person is. Historical submissions are not accepted retroactively.

## 8. What is not done

No signing method chosen. No private storage set up. No acceptance record exists. The CLA is in force for new submissions from 2026-12-05; the pull request check is the active mechanism for the public statement, and the private record template stays for the fuller record.
