# Governance

Publisher and copyright holder: Nova Inc. (the only owner and the only party claiming the Nova and NSAL names and marks; entity details were not supplied and are not stated, see [legal/LEGAL-DECISIONS.md](legal/LEGAL-DECISIONS.md) D1, D2). Repository owner and only maintainer: GitHub user `segz7448`, named legal maintainer and release approver by owner decision (D13, 2026-12-04). Legal status: **final stable release text (Version 1.0); legal review by a licensed attorney recorded as a completed project milestone (review date 2026-12-05, jurisdiction Delaware); published 2026-12-05 as tag `nsal-1.0` and GitHub release NSAL 1.0 (Decision 8 authorization).**

## Release gates

Gates and checklist: [templates/release-checklist.md](templates/release-checklist.md). Status: [legal/LEGAL-REVIEW.md](legal/LEGAL-REVIEW.md). A failed gate blocks publication. Tag `nsal-1.0` and the GitHub release NSAL 1.0 exist (2026-12-05).

## Repository security status

Checked on 2026-12-04 through the GitHub settings pages while signed in as the owner. Words used: **Enabled and verified**, **Not enabled**, **Not applicable**, **Unable to verify**. A recommendation is never listed as enabled.

| Control | Status | Evidence and limits |
|---|---|---|
| Branch ruleset `protect-main` (default branch) | Enabled and verified (re-read 2026-12-05 through the public GitHub rulesets API, no sign-in; first verified 2026-12-04) | Enforcement active, targets the default branch. Rules: linear history, pull request required (required approving reviews 0, code owner review off, last-push approval off, review thread resolution required, stale approvals not dismissed on push), merge, squash and rebase allowed, no force push, no deletion. Required status checks rule: enabled 2026-12-04 with the required check `check` (GitHub Actions, the job in `.github/workflows/documentation-check.yml`); read back through the public rules API after the change (`required_status_checks` lists `check`). The bypass list is not visible without sign-in: **unverified in this pass**. |
| Required approvals | Not enabled | Only one maintainer exists. Requiring an approval would block the owner. The owner decided no second reviewer is named (D13, 2026-12-04). |
| Code owner review | Not enabled | `.github/CODEOWNERS` exists and names the owner for legal files, but code owner review is not required by the ruleset. |
| Required status checks | Enabled and verified (2026-12-04) | `protect-main` requires the status check `check` (the job of the `documentation-check` workflow), added by the owner's instruction and read back through the public rules API. An earlier same-day save had left the list empty; that was found and corrected. |
| Tag ruleset `protect-release-tags` | Enabled and verified (public rulesets API, re-read 2026-12-05) | Active on all tags (`~ALL`). Rules: creation, update, deletion, non-fast-forward. The creation rule was added on 2026-12-05 at 17:02 UTC on the owner's instruction (GitHub asked for authenticator confirmation first) and read back through the rulesets API (`updated_at` 2026-12-05T17:02:26Z). Before that the ruleset did not restrict creation. The bypass list is empty (read on the ruleset's settings page), so nobody, including the owner, can create, move or delete a tag while the ruleset is active as written. To publish a release the owner must first edit the ruleset on purpose (for example switch off the creation rule or add a bypass actor) and restore it afterwards; no bypass actor was invented. Update 2026-12-06 (public API re-read): the ruleset is active, `updated_at` 2026-12-06T05:10:34Z, rules update, deletion, non-fast-forward and creation on all tags, `bypass_actors` null. The tag `nsal-1.0` (commit `7a7760079bd1b9bf6db7391f501eff09668543d4`) exists and the GitHub release NSAL 1.0 was published 2026-12-06T05:07:35Z (UTC), so the ruleset was changed around the release as the paragraph above describes; the repository does not record the exact sequence of those edits and none is invented here. The ruleset was in force again when read. The tag was not moved: the API still resolves it to `7a77600`. Enforcement is read from the configuration, not demonstrated by a test. Earlier statements in this row that no tag existed were true on 2026-12-05 and are superseded. API now: 1 tag, 1 release. |
| Code scanning (CodeQL) | Not enabled | Settings page shows CodeQL as "Set up" (not configured). No code scanning ruleset rule. |
| Signed commits or tags | Not enabled | No signing key exists. No signed release has been made. |
| Private vulnerability reporting | Enabled and verified | Settings page offers "Disable" for it after enabling. |
| Secret scanning and push protection | Enabled and verified | Settings page shows Secret Protection enabled and push protection on. |
| Dependency graph | Enabled and verified | Toggle on. |
| Dependabot alerts | Enabled and verified | Toggle on. No dependencies exist. |
| Dependabot security updates | Not enabled | No dependencies. |
| Dependabot version updates | Not applicable | No `dependabot.yml`. No package files. |
| Workflow default token permissions | Enabled and verified (read-only) | Actions settings show read repository contents and packages only. The workflow also sets `contents: read`. |
| Restriction of allowed Actions | Not enabled | All actions are allowed. The one workflow uses no third-party actions. |
| Collaborators | Enabled and verified (none) | Access page shows 0 collaborators. |
| Two-factor authentication on the owner account | Unable to verify fully | The owner's account uses 2FA; the last sign-in needed GitHub Mobile approval. Not independently audited. Required for any future maintainer. |
| Security key or passkey | Unable to verify | Not checked. |
| Backup mirror and offline archive | Not enabled | None created. Nothing may be called a backup until it exists and is verified. |
| Release signing and checksums | Not enabled (checksum-only release, unsigned) | Tag `nsal-1.0` and the GitHub release NSAL 1.0 exist; the `NSAL-1.0.tar.gz` SHA-256 is in the release's SHA256SUMS and in CHANGELOG.md. |

Items other than the two rulesets are as recorded on 2026-12-04 from the signed-in settings pages by an earlier pass. They were not re-checked in the 2026-12-05 pass because repository settings can only be read with an owner session. The 2026-12-05 pass re-read both rulesets through the public API (details in the table above and in [legal/RELEASE-READINESS.md](legal/RELEASE-READINESS.md) Gate H) and changed no repository setting. Classic branch protection (`branches/main/protection`) answers 401 without sign-in and is not used by this repository; protection is by ruleset. Commit signature: the live head of `main` is a GitHub web-flow squash commit whose signature GitHub reports as verified (reason valid); that is GitHub's signature, not a Nova release signing key.

## Branch inventory (read 2026-12-06 through the GitHub API, main at `b20f320`)

47 branches exist on GitHub: `main` and 46 others (the 22 branches of closed, merged pull requests, `segz7448-patch-5` and `segz7448-patch-6` of PR #19, `segz7448-patch-7` of the final directive pass and `segz7448-patch-8` of the RC5 preparation pass `segz7448-patch-9` of the CLA acceptance and voluntary pool pass, `segz7448-patch-10` of the final correction pass and `segz7448-patch-11` of the final audit pass and `segz7448-patch-12` of the trademark clearance record and `segz7448-patch-13` of the ownership evidence record and `segz7448-patch-14` of the NSAL 1.0 final release pass and `segz7448-patch-15` of the CLA activation pass and `segz7448-patch-16` of the version reference correction pass and `segz7448-patch-17` of the removed-domain correction pass and `segz7448-patch-18` of the checker live-check authentication pass and `segz7448-patch-19` of the post-release record synchronization pass and `segz7448-patch-20` of the attorney review date record pass `segz7448-patch-21` of the attorney jurisdiction record pass `segz7448-patch-22` of the CLA acceptance hardening pass `segz7448-patch-23` of the verification record pass `segz7448-patch-24` of the final post-release audit report pass and `segz7448-patch-25` of the stale-status completion pass and `segz7448-patch-26` of the trademark wording pass and `segz7448-patch-27` of the release status reconciliation pass and `segz7448-patch-28` of the verified-status wording pass and `segz7448-patch-29` of the trademark status pass, see the last rows). `main` is the only protected branch (ruleset `protect-main`). Apart from those thirteen, every other branch is the head of a closed, merged pull request, is unprotected, is inactive (no open pull request exists) and was not deleted by this pass. Deleting a branch needs the owner; the owner has not asked for it, and no branch is assumed safe to delete. The head SHA column is each branch tip as read, so a branch head that equals the commit the pull request merged is not claimed to be anything more than that. The validator `tools/nsal-verify-record.py` compares this table with the live branch list in online mode and checks its structure offline.

| Branch | Head SHA | Pull request | Purpose | Status | Protection |
|---|---|---|---|---|---|
| `main` | `b20f3209afbff833b51ce39f54c2cc42ef76264a` | #46 (latest verified merge) | default branch, operative license texts and documents | active | ruleset `protect-main` |
| `segz7448-patch-18` | `ac523564047ceeb99bae2395a66025608a059af8` | #31 merged (squash commit `7a77600`); the SHA is the base commit of the branch | Checker live-check authentication pass: the run-to-commit live check sends the Actions token when present | inactive | none |
| `segz7448-patch-31` | `30f55c2c6fa42fbb7435d6e4835d12db755aafb3` | #44 open (the expected number; the pull request is opened after this row was written) | Verification record pass: the record moved to main 68ff18e (run 47629243435) because main CI for 30f55c2 failed the staleness limit; the SHA is the base commit, the tip moves with the pull request | active | none |
| `segz7448-nsal-occurrence-register` | `7bf709b41ca658fefc780d11758daa52f1f730bf` | #48 open (the expected number) | Occurrence register, per-file treatment, defect cross-reference, extra negative tests | active | none |
| `segz7448-nsal-final-audit-label` | `b20f3209afbff833b51ce39f54c2cc42ef76264a` | #47 merged (squash commit `7bf709b`) | Follow-up: legal/FINAL-AUDIT-REPORT.md stale sections labeled historical | merged, not deleted | none |
| `segz7448-nsal-master-correction-r2` | `2c85c7c1f37da7cefe726faa7be392872e3e0970` | #46 merged (squash commit `b20f320`) | Master correction round 2: release status, CLA status table, governance tag row, validator releasestatus | merged, not deleted | none |
| `segz7448-patch-33` | `0868aedfcaa626a1c8fb591ca4b0510438f5a622` | #45 merged (squash commit `fcb24ca`) | Ownership and legal status rectification pass: ownership evidence, verification register, rectification report, ownership validator; the SHA is the base commit, the tip moves with the pull request | active | none |
| `segz7448-patch-30` | `68ff18ec89546a955a291bfe377d6373a3683d87` | #43 merged (squash commit `30f55c2`) | CLA.md qualifier pass: the sentence "recorded, not independently verified" removed from CLA.md line 5 on the owner's instruction; the SHA is the base commit, the tip moves with the pull request | active | none |
| `segz7448-patch-29` | `9397a1aaf353e48235c9c0219f736ec5e2921344` | #42 merged (squash commit `68ff18e`) | Trademark status pass: legal/TRADEMARK-RESEARCH.md replaced by a trademark status page and current trademark lines reworded on the owner's instruction; the SHA is the base commit, the tip moves with the pull request | active | none |
| `segz7448-patch-28` | `a86675216e065023ddd8db08b72d8c5c307123bb` | #41 merged (squash commit `9397a1a`) | Verified-status wording pass: the owner-stated qualifiers removed from current status lines (legal review, attorney, ownership, publisher, trademark); the SHA is the base commit, the tip moves with the pull request | active | none |
| `segz7448-patch-27` | `be7aca80badf2a5369db829119536ddd42968dee` | #40 merged (squash commit `a866752`) | Release status reconciliation pass: RELEASE-READINESS current status, remaining no-tag statements and the verification record; the SHA is the base commit, the tip moves with the pull request | active | none |
| `segz7448-patch-26` | `dfe9a7544f15b108aecff2c581b0d70232ceedef` | #39 merged (squash commit `be7aca8`) | Trademark wording pass: trademark clearance recorded with the owner's final wording across the records; the SHA is the base commit, the tip moves with the pull request | active | none |
| `segz7448-patch-25` | `fea23493d3180f39c45fc13a1fd73c3a325fe22f` | #38 merged (squash commit `dfe9a75`) | Stale-status completion pass: further present-tense stale statements corrected after a full-text search; the SHA is the base commit, the tip moves with the pull request | active | none |
| `segz7448-patch-24` | `a4bb0f256bfac016640afa1f96f562a8b29d51de` | #37 merged (squash commit `fea2349`) | Final post-release audit report pass (legal/FINAL-POST-RELEASE-AUDIT.md); the SHA is the base commit, the tip moves with the pull request | inactive | none |
| `segz7448-patch-23` | `2dd530d8c80075baca322197bd62a000e372fe67` | #36 merged (squash commit `a4bb0f2`) | Verification record pass: the record moved to main `4a82237` after the CI on `2dd530d` failed the record-lag limit; the SHA is the base commit, the tip moves with the pull request | inactive | none |
| `segz7448-patch-22` | `4a82237a05a9d558e38271cee0b1b08e08ffb22e` | #35 merged (squash commit `2dd530d`); the SHA is the base commit of the branch | CLA acceptance check hardening and CLA status reconciliation | inactive | none |
| `segz7448-patch-21` | `16069776d07bdc6129f8653443d6c89063ff2d21` | #34 merged (squash commit `4a82237`); the SHA is the base commit of the branch | Attorney jurisdiction record pass: the owner-stated jurisdiction recorded | inactive | none |
| `segz7448-patch-20` | `d4bdcab1041de70290debb49348af858f0be213f` | #33 merged (squash commit `1606977`); the SHA is the base commit of the branch | Attorney review date record pass: the owner-stated review date recorded | inactive | none |
| `segz7448-patch-19` | `7a7760079bd1b9bf6db7391f501eff09668543d4` | #32 merged (squash commit `d4bdcab`); the SHA is the base commit of the branch | Post-release record synchronization pass: records moved from prepared-not-published to the published NSAL 1.0 release | inactive | none |
| `segz7448-patch-17` | `82bf54d2d2944c847ed52e72d606599babb8b022` | #30 merged (squash commit `ac52356`); the SHA is the base commit of the branch | Removed-domain correction pass: the removed-name URL reworded out of the MIT citations | inactive | none |
| `segz7448-patch-16` | `d16cb1784c4c5151c3e718f0d1250f267e7260a7` | #29 merged (squash commit `82bf54d`); the SHA is the base commit of the branch | Version reference correction pass: stale RC5 labels moved to the final 1.0 identity | inactive | none |
| `segz7448-patch-15` | `7161f595795a5e84e189a2e6fa26ea562a43e60a` | #28 merged (squash commit `d16cb17`); the SHA is the base commit of the branch | CLA activation pass: acceptance check workflow and records | inactive | none |
| `segz7448-patch-14` | `e7368c7a73aed9b4ac260fcbe3b3db49566edc06` | #27 merged (squash commit `7161f59`); the SHA is the base commit of the branch | NSAL 1.0 final release pass: version identity, Gate I checksum-only, Decision 8 release authorization | inactive | none |
| `phase6-governance` | `7b34e431b5e4fb56331dff975bcbc3e9e873b200` | #1 merged | governance and security status record | inactive | none |
| `directive-v2` | `9e17cab01929fd76a8ee016d3c8210275d2a3c15` | #2 merged | directive audit, gap analysis, legal documents | inactive | none |
| `rc3-mit-apache` | `5a10da4887e12940dda6834fe3935b3f1585828a` | #3 merged | RC3 draft (MIT and Apache 2.0 drafting foundations) | inactive | none |
| `rc3-root-license` | `9ec6d6260c7483cf1d63f5f079d5fd9867551698` | #4 merged | RC3 made the root LICENSE | inactive | none |
| `nsal-rc3-audit-v2` | `ffda80f4bbd357aed3b6bbb5fb300d31f2d271a6` | #5 merged | RC3 full audit and correction pass | inactive | none |
| `nsal-strict-pass` | `5021a374d535d7c3f3bf0fabb98ff596ce960187` | #6 merged | strict compliance pass | inactive | none |
| `nsal-correction-pass` | `93398d9f43b236272383c7e760a75776bcc86b53` | #7 merged | correction pass | inactive | none |
| `segz7448-patch-1` | `e689d656a1d96fad1879f0b24e70521bd66b8a90` | #8 merged | task 12 reference fixes and validator coverage | inactive | none |
| `segz7448-patch-2` | `be5e993296191f2805dddbbac772e77723135fed` | #9 merged | GOVERNANCE and audit branch inventory | inactive | none |
| `nsal-owner-decisions` | `36f8c11d76e097275129640a7af1c0271afac8fc` | #10 merged | RC3 owner decision pass | inactive | none |
| `nsal-docs-sync` | `a0e482e63510ecf94a593f12868d27b89e4f4e57` | #11 merged | documentation and validator sync | inactive | none |
| `segz7448-patch-3` | `d7a2cb8e56228eb8953a01b5cea976b4820f67f8` | #15 merged | NOVA INC. logo line in the commercial agreement template | inactive | none |
| `nsal-final-correction` | `3425a7a53f165ff8c8ba03d03b511cb8eac339cc` | #16 merged | final correction pass, reusable record validator | inactive | none |
| `nsal-support-framework` | `dc0b11d553e259ddb86f9f039c89ba79a1f7bee3` | #17 merged | support and enforcement framework | inactive | none |
| `segz7448-patch-4` | `188dffad077debafe120c0e7f90e0ebc7e56f71c` | #18 merged | verification record, branch inventory and push status sync to `860966c` | inactive | none |
| `segz7448-patch-5` | `2a3c188bd4266fef268fb279bd25bce0345599c7` | #19 (no pull request of its own) | abandoned first upload of PR #19: the web uploader prefixed every file name with a number, so the files were re-uploaded on `segz7448-patch-6`; left in place, not deleted | inactive | none |
| `segz7448-patch-6` | `a5614d32c27b1c23d410dc7d2ad06eca191e7395` | #19 open | master correction, completion and release readiness pass; the SHA is the tip when the pull request was opened and moves with each later commit on this branch | active | none |
| `segz7448-patch-7` | `12418e24696305d7f55063a4fa8589e508eea32c` | #20 open (the expected number; the pull request is opened after this row was written) | live settings, tag creation rule, website verification record; the SHA is the base commit, the tip moves with the pull request | active | none |
| `segz7448-patch-8` | `72ab3835c8f2c40e5f1d82e533ab6a2a61eca767` | #21 merged (squash commit `3990362`); the SHA is the base commit of the branch | NSAL 1.0 RC5 preparation pass | merged, not deleted | none |
| `segz7448-patch-9` | `39903621cc3ae31a9450ab89365dee91ebea7318` | #22 merged (squash commit `629d6fa`); the SHA is the base commit of the branch | CLA acceptance at submission and voluntary pool text | merged, not deleted | none |
| `segz7448-patch-10` | `629d6facf544168a95315fb63b2fd10c5a397c51` | #23 merged (squash commit `033a3f5`); the SHA is the base commit of the branch | final correction pass: stale contributor and release records reconciled | active | none |
| `segz7448-patch-11` | `033a3f5fc575814b9b1470559146edf70e9632e9` | #24 merged (squash commit `8f81b2f`); the SHA is the base commit of the branch | final audit pass: per-file matrix, pool checks, release archive procedure | active | none |
| `segz7448-patch-12` | `8f81b2f575cf10df9ca7e6e71d6758dc3950a1ed` | #25 merged (squash commit `378b15f`); the SHA is the base commit of the branch | trademark clearance, reviewing attorney and certification wording pass | active | none |
| `segz7448-patch-13` | `378b15fdf0fe66d5bf695303eacc81f142b92f5b` | #26 merged (squash commit `e7368c7`); the SHA is the base commit of the branch | ownership evidence recorded as completed | inactive | none |

Stale branch references: the earlier 2026-12-04 inventory (fourteen other branches, main then `860966c`) omitted `segz7448-patch-4`, the branch of merged PR #18, and named the older main. Both are superseded by the table above (historical, kept in [legal/FINAL-AUDIT-REPORT.md](legal/FINAL-AUDIT-REPORT.md) and [CHANGELOG.md](CHANGELOG.md)). Branches that no longer exist on GitHub, as read on 2026-12-04: the junk branch `nsal-rc3-audit` (number-prefixed file names), the transient branches `nsal-review3` (merged as PR #12) and `nsal-review3-sync` (a junk upload, never merged), all deleted by the owner on 2026-12-04; `nsal-rc4-logo-condition` (merged as PR #14) and the junk branch `nsal-rc4-required-logo` (never merged), deleted on 2026-12-04 on the owner's approval; and `nsal-brand` (merged as PR #13), which is absent from the branch list (this pass did not delete it and does not record who did). A branch created for later work, including the working branch for this correction pass, is not in this table until it is pushed and the table is refreshed.

## Support and enforcement role

What Nova provides to adopters and their lawyers, and what it does not, is described in [legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md](legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md). It is supplementary, creates no license obligation and promises no service.

## Review controls (D13 decided by the owner, 2026-12-04)

The owner named the repository owner, GitHub user `segz7448`, as legal maintainer and release approver, and named no second reviewer. With one maintainer, a second reviewer cannot be enforced technically; requiring approvals would lock the owner out. The minimum-review table below stays advisory until a second reviewer exists.

| Change | Minimum review | Enforced today? |
|---|---|---|
| Operative LICENSE (and rc3/LICENSE) | Pull request; written statement whether legal meaning changes; second reviewer when one exists; legal review of any change to operative terms; update checksums in CHANGELOG and `legal/CHECKSUMS.txt` in the same pull request | No. Only the pull-request rule applies; the owner can merge their own |
| CLA.md | Same, plus owner confirmation that the rights granted are unchanged or the change is disclosed | No |
| COMMERCIAL-LICENSE.md and commercial policy | Owner review and a note of what changed for requesters | No |
| NOTICE, COPYRIGHT-AND-ATTRIBUTION, ownership files | Owner review; no claim without evidence recorded in OWNERSHIP-EVIDENCE.md | No |
| Release configuration (tags, releases, release workflow) | `[RELEASE APPROVER]` written approval; never on a workflow's own initiative | Partly: the tag ruleset blocks tag creation, edits and deletes for everyone (empty bypass list) |
| Workflows and `.github/` | Owner review; least-privilege token; no third-party action unless pinned to a full commit SHA | Partly: read-only token |

Technical options when a second person exists: require one approving review, require code owner review, the `check` status check is already required. Neither review option is enabled. CODEOWNERS routes review but enforces nothing by itself.

Use two-factor authentication with unique passwords, keep recovery methods current, give collaborators least privilege, review access periodically, and never store passwords, tokens, recovery codes or signing keys in this repository. If a secret is exposed, treat it as compromised, revoke it, check exposure and remove it from history.

## Legal file changes

Changes to LICENSE, COMMERCIAL-LICENSE.md, CLA.md, VERSIONING.md or GOVERNANCE.md must say whether legal meaning changes. A change to rights or restrictions is a MAJOR version change and needs legal review. A documentation edit must not silently change permissions.

## Release integrity

Record the approved text, version, commit SHA, tag, SHA-256 of `LICENSE`, date and approval status. Tag, sign where signing actually works, publish notes, archive the exact text, and keep an independent mirror. Fix defects with a new version, never an edited tag.

## Remaining gaps

Code owner review enforcement, required checks, signing, backup mirror, 2FA audit, restricted Actions list. The owner decided on 2026-12-04 that no second reviewer is named (D13).
