# Governance

Publisher and copyright holder claimed: Nova Inc. (entity details and ownership basis not yet verified, see [legal/LEGAL-DECISIONS.md](legal/LEGAL-DECISIONS.md)). Repository owner and only maintainer: GitHub user `segz7448`. Legal status: **Release Candidate, drafted, not legally reviewed, not approved, not published.**

## Release gates

Gates and checklist: [templates/release-checklist.md](templates/release-checklist.md). Status: [legal/LEGAL-REVIEW.md](legal/LEGAL-REVIEW.md). A failed gate blocks publication. No release or tag exists.

## Repository security status

Checked on 2026-12-04 through the GitHub settings pages while signed in as the owner. Words used: **Enabled and verified**, **Not enabled**, **Not applicable**, **Unable to verify**. A recommendation is never listed as enabled.

| Control | Status | Evidence and limits |
|---|---|---|
| Branch ruleset `protect-main` (default branch) | Enabled and verified | Ruleset list shows Active. Rules: pull request required, linear history, block force pushes, restrict deletions (4 rules). Pull request sub-options such as approval count were not individually checked. Bypass list empty. |
| Required approvals | Not enabled | Only one maintainer exists. Requiring an approval would block the owner. A second reviewer is open item D13. |
| Code owner review | Not enabled | `.github/CODEOWNERS` exists and names the owner for legal files, but code owner review is not required by the ruleset. |
| Required status checks | Not enabled | The `documentation-check` workflow exists but is not marked required. |
| Tag ruleset `protect-release-tags` | Enabled and verified | Active on all tags. Restricts updates, deletions and force pushes. Tag creation is not restricted. No tags exist yet. |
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

## Maintainer rules

Use two-factor authentication with unique passwords, keep recovery methods current, give collaborators least privilege, review access periodically, and never store passwords, tokens, recovery codes or signing keys in this repository. If a secret is exposed, treat it as compromised, revoke it, check exposure and remove it from history.

## Legal file changes

Changes to LICENSE, COMMERCIAL-LICENSE.md, CLA.md, VERSIONING.md or GOVERNANCE.md must say whether legal meaning changes. A change to rights or restrictions is a MAJOR version change and needs legal review. A documentation edit must not silently change permissions.

## Release integrity

Record the approved text, version, commit SHA, tag, SHA-256 of `LICENSE`, date and approval status. Tag, sign where signing actually works, publish notes, archive the exact text, and keep an independent mirror. Fix defects with a new version, never an edited tag.

## Remaining gaps

Second reviewer, code owner review enforcement, required checks, signing, backup mirror, 2FA audit, restricted Actions list.
