# Repository security standard

The repository is a legal asset: a tampered LICENSE would mislead every adopter. This page says what each control protects against, what it cannot do, and its **verified status**. Only controls shown as verified in [GOVERNANCE.md](../GOVERNANCE.md) are claimed. Settings changed in this pass, if any, are listed in the CHANGELOG with the check done.

| Control | Protects against | Limit |
|---|---|---|
| Ruleset requiring pull requests on main | Direct edits of the license | One maintainer can still merge their own PR. |
| Required reviews | Single-person mistakes or hijack | Impossible with one maintainer without locking them out. |
| Required status checks | Broken links, missing files merged | Only as good as the checks. |
| CODEOWNERS | Routing review of legal files | Enforced only if code owner review is required. |
| Force-push and deletion blocks | History rewriting | Admins may bypass if allowed. |
| Tag ruleset | Moving or deleting a release tag | Does not stop a new fake tag name. |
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
