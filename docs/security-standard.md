# Repository security standard

The repository is a legal asset: a tampered LICENSE would mislead every adopter. This page says what each control protects against, what it cannot do, and its **verified status**. Only controls shown as verified in [GOVERNANCE.md](../GOVERNANCE.md) are claimed. Settings changed in this pass, if any, are listed in the CHANGELOG with the check done.

| Control | Protects against | Limit |
|---|---|---|
| Ruleset requiring pull requests on main | Direct edits of the license | One maintainer can still merge their own PR. |
| Required reviews | Single-person mistakes or hijack | Impossible with one maintainer without locking them out. |
| Required status checks | Broken links, missing files merged | Only as good as the checks. |
| CODEOWNERS | Routing review of legal files | Enforced only if code owner review is required. |
| Force-push and deletion blocks | History rewriting | Admins may bypass if allowed. |
| Tag ruleset `protect-release-tags` | Creating, moving or deleting any tag (rules creation, update, deletion, non-fast-forward; bypass list empty) | Applies to everyone, so a real release needs the owner to change the ruleset first. Creation was added 2026-12-05; before that a new fake tag name was not stopped. Enforcement was not tested by creating a tag. |
| Signed tags and commits | Impersonation | No key exists. |
| Least-privilege workflow token | A compromised workflow writing code | Does not stop malicious workflow edits merged by the owner. |
| SHA-pinned third-party actions | Action supply-chain swaps | The one workflow uses none. |
| Dependabot, dependency review | Vulnerable dependencies | No dependencies exist. |
| Secret scanning and push protection | Leaked tokens | Patterns only. |
| Private vulnerability reporting | Public disclosure of security reports | Needs a monitored owner inbox. |
| Protected release environment | Unapproved release automation | No release workflow exists. |
| Backup and recovery | Loss of the repository or account | None exists. |
| Audit log | Reviewing admin changes | Visible to the owner on GitHub; not reviewed here. |

Never place secrets, private contributor details or confidential agreements in the repository.

## Recommendations (not enabled unless GOVERNANCE.md says so)

- **Independent reviewer for legal changes (D13, 2026-12-04: no second reviewer named then; on 2026-12-07 the owner named `mceeomoba` and `novamailinc` as second code owners in the global CODEOWNERS rule only, independent review NOT VERIFIED; this is the recommended control):** a second person with a GitHub account and 2FA, ideally a software licensing lawyer or a trusted technical reviewer who is not the owner, named in CODEOWNERS for LICENSE, CLA.md and the legal folder. Do not require approvals until that person exists, or the owner is locked out.
- Done: the `documentation-check` job `check` and, since 2026-12-06, the `cla` job are required status checks on `protect-main` (GOVERNANCE.md has the verified state).
- Require code owner review only after the second reviewer exists (code owner review has been required since 2026-12-06; the second owners were added 2026-12-07).
- Choose a release signing method (docs/release-integrity.md) and keep an offline copy of each approved text.
- Keep a backup mirror in a second hosting account and verify it.
