# NSAL RC3 final audit report

Status: working report of the audit and correction passes of 2026-12-04. Internal drafting and technical review. Not legal advice, not legal review, not a release.

## Commits

- Starting commit: `e9c18cb8cf0cefc38bc1e7c7e2886bc83e737e58` (main).
- Audit pass merged to main as `ec9a790` (PR #5, squash).
- Ending commit of this report: the strict compliance pass below is local until the owner approves a push. No commit has been made for it. If it is pushed, its SHA is recorded in CHANGELOG.md and the push record, not here.

## Answers required by the audit prompt (Part 17)

| Question | Answer |
|---|---|
| Operative RC3 text changed? | **No.** `git diff` for `LICENSE`, `rc3/LICENSE` and `versions/rc2/LICENSE` against the starting commit is empty. |
| Root `LICENSE` and `rc3/LICENSE` byte-identical? | **Yes.** SHA-256 `602cc2ecf25ad1d9c3f36752b030515b04c9f2f3483453a1c6cf63dab1d394bc`. |
| RC2 unchanged? | **Yes.** SHA-256 `811b9ccb6712e09d9da153b09412b9abe3d50db4b554de5b0ad865b02ecaa3c6`. |
| CLA acceptance process implemented? | **No.** A proposal (docs/cla-acceptance-process.md), a record schema, a validator and a maintainer checklist exist and are tested. No method or private storage is chosen, the CLA is a draft and not in force, and counsel has not reviewed it. A contribution without a valid record is an NSAL-only contribution. |
| Release gates blocked? | All twelve (A to L): none passes. See legal/RELEASE-READINESS.md. |
| CI | Run on the audit commit `ec9a790`: https://github.com/segz7448/NSAL/actions/runs/47367816185 (success). Run on the starting commit: https://github.com/segz7448/NSAL/actions/runs/47336051728 (success). The strict pass below has not run in CI. |

## RC3 findings

All 10 R3 findings (R3-1 to R3-10) and the 2 open RC2 defects (DD-8, DD-10) remain **open**. None is marked resolved. 12 of the 14 RC2 defects are ADDRESSED IN DRAFT, which does not mean legally resolved. Analyses were written for R3-1 (boundary), R3-2 (withdrawal), R3-3 (compatibility template, all pairs NOT ASSESSED), R3-5, R3-6, R3-7, R3-8 and R3-10 (definition options, none added to the text). R3-4 and R3-9 are covered in the boundary analysis and COMMERCIAL-LICENSE.md. Details: legal/DRAFTING-DEFECTS.md.

## Owner decisions remaining

D1 to D14 are open (D0 and D15 are recorded owner decisions). Each has a full record in legal/LEGAL-DECISIONS.md with alternatives. No recommendation was converted into a decision.

## External evidence missing

Registered legal entity details (D1), ownership and assignment evidence (D2), trademark clearance (D12; only a preliminary web search exists in legal/TRADEMARK-RESEARCH.md), independent legal review, a chosen CLA method and private storage (D6), named reviewers (D13), a signing key and a backup mirror (none created), the branch-protection bypass list (not visible without sign-in), and reference copies of MIT and Apache (the `references/` folder named in the prompt does not exist; none were added).

## Why the strict pass changed more files

The owner reported recurring errors. This pass re-read the full prompt (Parts 1 to 18), checked each requirement against the repository, and found: (1) the validator did not check that Evaluation periods, "all company use is free" style claims, or copyright years agree across documents (new check `consistency`, four new fixtures); (2) this report did not carry the Part 17 lists; (3) the file inventory header counted only the starting files and omitted this report. All three are fixed.

## Tests actually run (this working tree)

```
tools/nsal-check.sh all .: 21 checks ok, 0 failures
tests/run-tests.sh: passed=89 failed=0
```

Also run: root and RC3 `cmp`, `sha256sum` of both and of RC2, PyYAML parse of the workflow, and a run from a clean copy of the tree.

## Files

### Changed (27)
- `.github/CODEOWNERS`
- `.github/workflows/documentation-check.yml`
- `CHANGELOG.md`
- `CLA.md`
- `COMMERCIAL-LICENSE.md`
- `COMPLIANCE-GUIDE.md`
- `CONTRIBUTING.md`
- `FAQ.md`
- `GOVERNANCE.md`
- `NOTICE`
- `README.md`
- `docs/commercial-use-matrix.md`
- `docs/contributor-rights.md`
- `docs/release-integrity.md`
- `legal/AUDIT-PACKAGE.md`
- `legal/DRAFTING-DEFECTS.md`
- `legal/LEGAL-DECISIONS.md`
- `legal/LEGAL-REVIEW.md`
- `legal/LICENSE-COMPATIBILITY.md`
- `legal/OWNERSHIP-EVIDENCE.md`
- `legal/RELEASE-READINESS.md`
- `legal/RISK-REGISTER.md`
- `legal/SCENARIOS-v1.md`
- `legal/SCENARIOS.md`
- `legal/THIRD-PARTY-LICENSES.md`
- `tests/run-tests.sh`
- `tools/nsal-check.sh`

### Created (12)
- `docs/cla-acceptance-process.md`
- `examples/use-cases.md`
- `legal/CHECKSUMS.txt`
- `legal/COMMERCIAL-BOUNDARY-ANALYSIS.md`
- `legal/CONTRIBUTION-ANALYSIS.md`
- `legal/FINAL-AUDIT-REPORT.md`
- `legal/FULL-REPOSITORY-AUDIT.md`
- `legal/INTEROPERABILITY-AND-REDISTRIBUTION.md`
- `legal/TRADEMARK-RESEARCH.md`
- `templates/cla-acceptance-record.schema.json`
- `templates/maintainer-merge-checklist.md`
- `tools/cla-record-check.py`

### Left unchanged (37)
- `.github/ISSUE_TEMPLATE/bug_report.md`
- `.github/ISSUE_TEMPLATE/documentation_issue.md`
- `.github/ISSUE_TEMPLATE/license_question.md`
- `.github/SECURITY.md`
- `ADOPTION.md`
- `CODE_OF_CONDUCT.md`
- `COPYRIGHT-AND-ATTRIBUTION.md`
- `LICENSE`
- `PATENT-POLICY.md`
- `REDISTRIBUTION-GUIDE.md`
- `SECURITY.md`
- `TRADEMARK-POLICY.md`
- `VERSIONING.md`
- `decisions/0001-keep-rc2-license-text.md`
- `decisions/0002-mit-and-apache-drafting-foundations.md`
- `decisions/0003-rc3-draft-location.md`
- `docs/adoption-standard.md`
- `docs/copyright-ownership.md`
- `docs/enforcement-model.md`
- `docs/international-considerations.md`
- `docs/legal-architecture.md`
- `docs/security-standard.md`
- `examples/basic-project/LICENSE`
- `examples/commercial-request/README.md`
- `examples/independent-adoption/README.md`
- `legal/BASELINE-REPORT.md`
- `legal/COMPARATIVE-ANALYSIS.md`
- `legal/GAP-ANALYSIS.md`
- `legal/RC2-TO-RC3.md`
- `legal/SCENARIOS-RC3.md`
- `rc3/LICENSE`
- `templates/adoption-notice.txt`
- `templates/cla-acceptance-record.md`
- `templates/commercial-request.txt`
- `templates/copyright-notice.txt`
- `templates/release-checklist.md`
- `versions/rc2/LICENSE`

Why each change was needed is recorded per file in legal/FULL-REPOSITORY-AUDIT.md and per topic in CHANGELOG.md.
