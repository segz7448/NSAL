> Historical report on RC2 (pass of 2026-12-04). Kept unchanged below. RC3 status: see legal/RC2-TO-RC3.md.

# Baseline report (before the master engineering directive)

Recorded 2026-12-04. Nothing here is legal advice.

## Starting state

| Item | Value |
|---|---|
| Repository | https://github.com/segz7448/NSAL (public) |
| Default branch | main |
| Starting commit SHA | `1285a7aca1f3ab32c1263527c34086246fb9152f` (PR #1 merge) |
| rc1 baseline commit (kept in history) | `bc7f50143a13135fd7e49ce3f77f65ca7aa7b6b7` |
| Files on main | 31, about 47 KB in total |
| Tags and releases | none |
| Branches | main, and a leftover remote branch `phase6-governance` (merged work, not deleted) |
| Workflows | `documentation-check` (read-only token, no third-party actions) |
| Current LICENSE | rc2, SHA-256 `ba43cca7ace104f517513cb7cd77ed57d159790e2ce4817ca2dde972bb295f39` (as recorded in CHANGELOG) |
| Contributors | one: the repository owner. No CLA acceptance has ever been recorded. |
| Version status | Release Candidate. Not legally reviewed. Not published. |

## Security posture at start

Verified earlier the same day and recorded in GOVERNANCE.md: branch ruleset `protect-main`, tag ruleset `protect-release-tags`, private vulnerability reporting, secret scanning with push protection, Dependabot alerts, read-only workflow token. Not enabled: required approvals, required status checks, signing, backup mirror, restricted Actions list.

## Existing documents

LICENSE, README, COMMERCIAL-LICENSE, CONTRIBUTING, CLA, FAQ, ADOPTION, VERSIONING, SECURITY, CHANGELOG, GOVERNANCE, CODE_OF_CONDUCT, NOTICE, legal/ (LEGAL-REVIEW, LEGAL-DECISIONS, LICENSE-COMPATIBILITY, THIRD-PARTY-LICENSES, SCENARIOS), templates/ (4), examples/ (3), .github/ (CODEOWNERS, SECURITY, 3 issue templates, 1 workflow).

## Problems found

See [GAP-ANALYSIS.md](GAP-ANALYSIS.md) for the full list. In short: most supporting documents were short stubs; the 10-gate checklist did not match the A to L gates in the directive; the CLA pointed to the wrong decision number; the LICENSE has unresolved drafting defects (listed as DD-1 to DD-14 in [DRAFTING-DEFECTS.md](DRAFTING-DEFECTS.md)).
