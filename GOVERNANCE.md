# Governance

Publisher and copyright holder: Nova Inc. (owner declaration of 2026-12-04, which also declares Nova Inc. the only owner and the only party claiming the Nova and NSAL names and marks; recorded, not independently verified; entity details were not supplied and are not stated, see [legal/LEGAL-DECISIONS.md](legal/LEGAL-DECISIONS.md) D1, D2). Repository owner and only maintainer: GitHub user `segz7448`, named legal maintainer and release approver by owner decision (D13, 2026-12-04). Legal status: **Release Candidate, drafted, not legally reviewed, not approved, not published.**

## Release gates

Gates and checklist: [templates/release-checklist.md](templates/release-checklist.md). Status: [legal/LEGAL-REVIEW.md](legal/LEGAL-REVIEW.md). A failed gate blocks publication. No release or tag exists.

## Repository security status

Checked on 2026-12-04 through the GitHub settings pages while signed in as the owner. Words used: **Enabled and verified**, **Not enabled**, **Not applicable**, **Unable to verify**. A recommendation is never listed as enabled.

| Control | Status | Evidence and limits |
|---|---|---|
| Branch ruleset `protect-main` (default branch) | Enabled and verified (re-read 2026-12-04 through the public GitHub rulesets API, no sign-in) | Enforcement active, targets the default branch. Rules: linear history, pull request required (required approving reviews 0, code owner review off, last-push approval off, review thread resolution required), no force push, no deletion. Required status checks rule: enabled 2026-12-04 with the required check `check` (GitHub Actions, the job in `.github/workflows/documentation-check.yml`); read back through the public rules API after the change (`required_status_checks` lists `check`). The bypass list is not visible without sign-in: **unverified in this pass**. |
| Required approvals | Not enabled | Only one maintainer exists. Requiring an approval would block the owner. The owner decided no second reviewer is named (D13, 2026-12-04). |
| Code owner review | Not enabled | `.github/CODEOWNERS` exists and names the owner for legal files, but code owner review is not required by the ruleset. |
| Required status checks | Enabled and verified (2026-12-04) | `protect-main` requires the status check `check` (the job of the `documentation-check` workflow), added by the owner's instruction and read back through the public rules API. An earlier same-day save had left the list empty; that was found and corrected. |
| Tag ruleset `protect-release-tags` | Enabled and verified (public rulesets API, 2026-12-04) | Active on all tags (`~ALL`). Rules: update, deletion, non-fast-forward. Tag creation is not restricted, so anyone with write access can create a tag. No tags exist (API: 0 tags, 0 releases). |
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
| Release signing and checksums | Not enabled | Candidate checksum is recorded in CHANGELOG.md. No release exists. |

Items other than the two rulesets are as recorded on 2026-12-04 from the signed-in settings pages by an earlier pass. They were not re-checked in this pass because repository settings can only be read with an owner session. The audit pass changed no repository setting; the required status check was enabled afterwards on the owner's instruction. Remote branch inventory (GitHub API, read 2026-12-04, main at `860966c`): `main` is the only protected branch. Fourteen other branches exist, unprotected and not deleted, and each is the head of a closed, merged pull request: `phase6-governance` (PR #1), `directive-v2` (PR #2), `rc3-mit-apache` (PR #3), `rc3-root-license` (PR #4), `nsal-rc3-audit-v2` (PR #5), `nsal-strict-pass` (PR #6), `nsal-correction-pass` (PR #7), `segz7448-patch-1` (PR #8), `segz7448-patch-2` (PR #9), `nsal-owner-decisions` (PR #10), `nsal-docs-sync` (PR #11) and `segz7448-patch-3` (PR #15), `nsal-final-correction` (PR #16) and `nsal-support-framework` (PR #17). Branches that no longer exist on GitHub, as read in this pass: the junk branch `nsal-rc3-audit` (number-prefixed file names), the transient branches `nsal-review3` (merged as PR #12) and `nsal-review3-sync` (a junk upload, never merged), all deleted by the owner on 2026-12-04; `nsal-rc4-logo-condition` (merged as PR #14) and the junk branch `nsal-rc4-required-logo` (never merged), deleted on 2026-12-04 on the owner's approval; and `nsal-brand` (merged as PR #13), which is absent from the branch list (this pass did not delete it and does not record who did). Any branch created for later work will not be in this list. Deleting the rest needs the owner.

## Support and enforcement role

What Nova provides to adopters and their lawyers, and what it does not, is described in [legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md](legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md). It is supplementary, creates no license obligation and promises no service.

## Review controls (D13 decided by the owner, 2026-12-04)

The owner named the repository owner, GitHub user `segz7448`, as legal maintainer and release approver, and named no second reviewer. With one maintainer, a second reviewer cannot be enforced technically; requiring approvals would lock the owner out. The minimum-review table below stays advisory until a second reviewer exists.

| Change | Minimum review | Enforced today? |
|---|---|---|
| Operative LICENSE (and rc3/LICENSE) | Pull request; written statement whether legal meaning changes; second reviewer when one exists; counsel before any release; update checksums in CHANGELOG and `legal/CHECKSUMS.txt` in the same pull request | No. Only the pull-request rule applies; the owner can merge their own |
| CLA.md | Same, plus owner confirmation that the rights granted are unchanged or the change is disclosed | No |
| COMMERCIAL-LICENSE.md and commercial policy | Owner review and a note of what changed for requesters | No |
| NOTICE, COPYRIGHT-AND-ATTRIBUTION, ownership files | Owner review; no claim without evidence recorded in OWNERSHIP-EVIDENCE.md | No |
| Release configuration (tags, releases, release workflow) | `[RELEASE APPROVER]` written approval; never on a workflow's own initiative | Partly: tag ruleset blocks edits and deletes |
| Workflows and `.github/` | Owner review; least-privilege token; no third-party action unless pinned to a full commit SHA | Partly: read-only token |

Technical options when a second person exists: require one approving review, require code owner review, the `check` status check is already required. Neither review option is enabled. CODEOWNERS routes review but enforces nothing by itself.

Use two-factor authentication with unique passwords, keep recovery methods current, give collaborators least privilege, review access periodically, and never store passwords, tokens, recovery codes or signing keys in this repository. If a secret is exposed, treat it as compromised, revoke it, check exposure and remove it from history.

## Legal file changes

Changes to LICENSE, COMMERCIAL-LICENSE.md, CLA.md, VERSIONING.md or GOVERNANCE.md must say whether legal meaning changes. A change to rights or restrictions is a MAJOR version change and needs legal review. A documentation edit must not silently change permissions.

## Release integrity

Record the approved text, version, commit SHA, tag, SHA-256 of `LICENSE`, date and approval status. Tag, sign where signing actually works, publish notes, archive the exact text, and keep an independent mirror. Fix defects with a new version, never an edited tag.

## Remaining gaps

Code owner review enforcement, required checks, signing, backup mirror, 2FA audit, restricted Actions list. The owner decided on 2026-12-04 that no second reviewer is named (D13).
