> Historical snapshot of the audit at starting commit `e9c18cb8cf0cefc38bc1e7c7e2886bc83e737e58`. The "Final status" words and counts below (for example OPEN OWNER DECISION, 13 not clear scenarios) are as of that audit and are not current. Current status: [DRAFTING-DEFECTS.md](DRAFTING-DEFECTS.md), [LEGAL-DECISIONS.md](LEGAL-DECISIONS.md), [SCENARIOS-RC3.md](SCENARIOS-RC3.md) (43 clear, 9 not clear or partly clear) and [RELEASE-READINESS.md](RELEASE-READINESS.md).

# Full repository audit and file inventory

Audit pass of 2026-12-04. Starting commit `e9c18cb8cf0cefc38bc1e7c7e2886bc83e737e58` on `main`. Every tracked file at that commit was opened and read in full. Internal drafting and technical review, not legal review. "Final status" uses: VERIFIED, CORRECTED, OPEN OWNER DECISION, OPEN LEGAL REVIEW, OPEN EXTERNAL EVIDENCE, NOT APPLICABLE. A file is VERIFIED only where the stated evidence supports it. A status of OPEN means a decision, review or evidence outside this repository is still required, even when the file itself was also corrected.

The operative RC3 license text was not changed by the audit pass. A later owner decision pass (2026-12-04) amended it; see legal/FINAL-AUDIT-REPORT.md. The root `LICENSE` and `rc3/LICENSE` stay byte-identical. `versions/rc2/LICENSE` is unchanged. The per-file rows below record the audit pass as it was.

## Current repository file count

Files tracked in the repository at the commit this inventory describes: **109** (64 at the starting commit, 12 created by the audit pass, 1 added by the later documentation sync (`templates/commercial-agreement.txt`), 1 added by the brand identity pass (`assets/nova-inc-logo.svg`) and 6 added by the RC4 required-logo pass (`rc4/LICENSE`, `legal/RC3-TO-RC4.md`, `templates/readme-license-section.md`, `tools/nsal-logo.sh`, `NSAL-CREDITS.md`, `templates/NSAL-CREDITS.md`) and 1 added by the final correction pass (`tools/nsal-verify-record.py`) and 1 added by the support and enforcement framework pass (`legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md`) and 1 added by the contributor terms pass (`legal/RC5-CONTRIBUTOR-TERMS-APPROVED-TEXT.md`) and 6 added by the RC5 preparation pass (`rc5/LICENSE`, `legal/RC4-TO-RC5.md`, `legal/RC5-BLOCKED-SOURCE-MATERIAL.md`, `legal/RC5-REMOVAL-EVIDENCE.md`, `legal/LEGAL-REVIEW-RC4-HISTORICAL.md`, `legal/RELEASE-READINESS-RC4-HISTORICAL.md`) and 5 added by the master correction pass of 2026-12-05 (`legal/CROSS-REPO-MATRIX.md`, `legal/OWNER-DECISIONS-PENDING.md`, `legal/AUDIT-1.md`, `legal/AUDIT-2.md`, `examples/fork-and-attribution/README.md`) and 2 added by the CLA activation pass (`.github/workflows/cla-acceptance.yml`, `tools/cla-acceptance-check.sh`)) and 1 added by the post-release audit pass (`legal/FINAL-POST-RELEASE-AUDIT.md`) and 2 added by the ownership and legal status rectification pass of 2026-12-06 (`legal/VERIFICATION-EVIDENCE-REGISTER.md`, `legal/RECTIFICATION-REPORT.md`). The count in the first heading below is historical and stays as recorded; the created-files heading was raised by two. `tools/nsal-check.sh inventory` compares this inventory with the actual file list and fails on a missing, duplicate or fictional path.

## Tracked files at the starting commit (64)

| Path | Purpose | Fully inspected | Current correctness | Correction made or required | Related finding or decision | Evidence or test | Final status |
|---|---|---|---|---|---|---|---|
| `.github/CODEOWNERS` | Review routing | Yes | Covered only part of the legal files; no enforcement | Added rc3, versions, decisions, docs, tools, tests, examples, policies; role placeholders noted | D13 | Read; GOVERNANCE says not enforced | CORRECTED |
| `.github/ISSUE_TEMPLATE/bug_report.md` | Issue template | Yes | Fine | None | none | Read | NOT APPLICABLE |
| `.github/ISSUE_TEMPLATE/documentation_issue.md` | Issue template | Yes | Fine | None | none | Read | NOT APPLICABLE |
| `.github/ISSUE_TEMPLATE/license_question.md` | Issue template | Yes | Fine | None | none | Read | NOT APPLICABLE |
| `.github/SECURITY.md` | GitHub-visible copy of SECURITY.md | Yes | Identical to SECURITY.md | None; check added | none | cmp | VERIFIED |
| `.github/workflows/documentation-check.yml` | CI: runs checks and fixtures | Yes | Least privilege and no third-party actions; no timeout; no workflow rule checks | Added job timeout; workflow safety check added to validator | none | nsal-check workflow; live runs 1 to 9 succeeded (GitHub API) | CORRECTED |
| `ADOPTION.md` | Steps for independent adopters | Yes | Consistent with LICENSE 6.1 and templates | None | DD-9 | Read; contact-scope check | VERIFIED |
| `CHANGELOG.md` | Release history and recorded checksums | Yes | Checksums correct. Needed an entry for the audit pass | Entry added for this pass; checksums unchanged | R3, D6 | records check; pinned check | CORRECTED |
| `CLA.md` | Draft Contributor License Agreement | Yes | Draft status clear; grant to an unverified entity not flagged; acceptance process wording said "designed"; "perpetual" vs withdrawal tension | Flagged unverified grantee; clarified acceptance process is a proposal and a contribution without record is NSAL-only; grant not weakened | D1, D6, D7, R3-2 | cla check; full read | OPEN LEGAL REVIEW |
| `CODE_OF_CONDUCT.md` | Conduct rules | Yes | Fine | None | none | Read | NOT APPLICABLE |
| `COMMERCIAL-LICENSE.md` | Commercial request process | Yes | Process steps and contact-change practice missing; verification advice was circular | Added 8 step process and change-of-contact practice; strengthened verification advice | R3-9 | Read; links | CORRECTED |
| `COMPLIANCE-GUIDE.md` | Boundaries and validator capabilities | Yes | Capability list out of date | Updated list of what the validator checks | none | Read | CORRECTED |
| `CONTRIBUTING.md` | How to contribute to this repository | Yes | Said no external contribution is merged at all; conflicted with LICENSE 6.1 and 6.3 | Reworded: NSAL-only contributions may be accepted; CLA rights not used without valid record | DD-6, D6 | Read; cla check | CORRECTED |
| `COPYRIGHT-AND-ATTRIBUTION.md` | Explains ownership concepts | Yes | Consistent with LICENSE 5 and 1.4/1.5 | None | R3-5 | Read | VERIFIED |
| `FAQ.md` | Plain answers | Yes | CLA answer did not state it is not in force; "affiliated" question missing | Added CLA and affiliated answers | R3-10, D6 | Read; claims check | CORRECTED |
| `GOVERNANCE.md` | Governance and security status | Yes | Ruleset sub-options were "not checked"; review controls missing | Re-read rulesets through public API; added review controls proposal; stated what is unverified | D13 | Public rulesets API 2026-12-04 | CORRECTED |
| `LICENSE` | Current RC3 candidate license text (controlling) | Yes | Internally consistent on re-read; byte-identical to rc3/LICENSE; sha256 matches records. Open drafting findings remain | None. Operative text NOT changed | R3-1 to R3-10, D8 to D11 | cmp, sha256sum, nsal-check identity/records/pinned, full read | OPEN LEGAL REVIEW |
| `NOTICE` | Copyright and mark claims for this repository | Yes | Mark ownership claim was not marked unverified | Added unverified qualification and no-clearance statement | D2, D12 | Read; contact-scope check | CORRECTED |
| `PATENT-POLICY.md` | Explains Section 7 | Yes | Consistent with LICENSE 7 | None | D10 | Read | OPEN LEGAL REVIEW |
| `README.md` | Landing page | Yes | Said contributions were open via CLA (contradicted CONTRIBUTING); publisher stated unqualified; lacked Commercial Use, CLA, redistribution sections | Qualified publisher; fixed contribution row; added sections, status and links | D1, D6, DD-6 | nsal-check claims, links, anchors, registers | CORRECTED |
| `REDISTRIBUTION-GUIDE.md` | Explains Sections 2 and 4 | Yes | Consistent with LICENSE 2, 4, 9.6 | None | DD-5, R3-7 | Read | VERIFIED |
| `SECURITY.md` | Security policy | Yes | Identical to .github/SECURITY.md | None | none | historical check (identical files) | VERIFIED |
| `TRADEMARK-POLICY.md` | Explains Section 8 | Yes | Makes no registration or clearance claim | None | D12 | Read | OPEN EXTERNAL EVIDENCE |
| `VERSIONING.md` | Versioning and verification | Yes | Verification commands agree with CHECKSUMS and CHANGELOG | None | none | Read | VERIFIED |
| `decisions/0001-keep-rc2-license-text.md` | ADR: keep RC2 during pass | Yes | Historical; accurate | None | none | Read | VERIFIED |
| `decisions/0002-mit-and-apache-drafting-foundations.md` | ADR: D15 | Yes | Matches owner decision of 2026-12-04 3:54 AM PST | None | D15 | Read; matches user message | VERIFIED |
| `decisions/0003-rc3-draft-location.md` | ADR: RC3 location and swap | Yes | Accurate | None | none | Read; cmp | VERIFIED |
| `docs/adoption-standard.md` | Rules for adopters | Yes | Consistent | None | DD-9 | Read | VERIFIED |
| `docs/commercial-use-matrix.md` | Commercial use table (RC3) | Yes | Missing a row for related-company Evaluation | Added row 34b (open, R3-10) | R3-10 | Read against LICENSE 1.10 to 1.13 | CORRECTED |
| `docs/contributor-rights.md` | Contributor rights model | Yes | Said "Four" for five items; acceptance text said designed | Fixed count; updated to proposal; added D7 example | D6, D7 | Read; cla check | CORRECTED |
| `docs/copyright-ownership.md` | Ownership explanation | Yes | Consistent; fact-specific cases open | None; analysis added elsewhere | R3-5 | Read | OPEN LEGAL REVIEW |
| `docs/enforcement-model.md` | Explains Section 9 | Yes | Consistent with 9.1 to 9.9 | None | DD-12 | Read | VERIFIED |
| `docs/international-considerations.md` | Research notes | Yes | Fine; no jurisdiction chosen | None | D3 to D5, D11 | Read | OPEN LEGAL REVIEW |
| `docs/legal-architecture.md` | Layers and core model | Yes | Consistent; names R3-1 to R3-10 | None | none | Read | VERIFIED |
| `docs/release-integrity.md` | Release integrity design | Yes | Design only; lacked backup, recovery, key supply, adopter verification | Added canonical checksum, retention, backup, recovery, signing key and adopter sections | I | Read | CORRECTED |
| `docs/security-standard.md` | Security control table | Yes | Consistent with GOVERNANCE | None | D13 | Read | VERIFIED |
| `examples/basic-project/LICENSE` | Example notice (not a license text) | Yes | Notice only, named LICENSE; clearly labelled example | None | DD-9 | Read; contact-scope | VERIFIED |
| `examples/commercial-request/README.md` | Example pointer | Yes | Fine | None | none | Read | VERIFIED |
| `examples/independent-adoption/README.md` | Example of two adopters | Yes | Fine; fixtures test it | None | DD-9 | Read; run-tests | VERIFIED |
| `legal/AUDIT-PACKAGE.md` | Index for counsel | Yes | Missing the new documents | Added links | none | links check | CORRECTED |
| `legal/BASELINE-REPORT.md` | Historical RC2 baseline report | Yes | Labelled historical | None | none | historical check | VERIFIED |
| `legal/COMPARATIVE-ANALYSIS.md` | MIT and Apache analysis | Yes | Accurate as a drafting note; no text reproduced | None | D15 | Read; sources noted in THIRD-PARTY-LICENSES | OPEN LEGAL REVIEW |
| `legal/DRAFTING-DEFECTS.md` | Defect register | Yes | Heading said R3-1 to R3-9 though R3-10 exists; statuses used a thin vocabulary | Heading fixed; statuses reconciled against text with evidence | DD-1 to DD-14, R3-1 to R3-10 | registers check | CORRECTED |
| `legal/GAP-ANALYSIS.md` | Historical gap analysis (RC2) | Yes | Labelled historical | None | none | historical check | VERIFIED |
| `legal/LEGAL-DECISIONS.md` | Decision register | Yes | Alternatives for D8 to D10 only; no records for others | Full records added for D1 to D15; no status changed | D0 to D15 | registers check | CORRECTED |
| `legal/LEGAL-REVIEW.md` | Review status and checklist | Yes | R3-10 range omitted | Fixed range | none | registers check | CORRECTED |
| `legal/LICENSE-COMPATIBILITY.md` | Comparison with other licenses | Yes | No per-pair analysis (R3-3) | Added template and pair register, all NOT ASSESSED | R3-3 | Read | CORRECTED |
| `legal/OWNERSHIP-EVIDENCE.md` | Ownership evidence register | Yes | Eight-row checklist without roles | Rebuilt with roles table and full evidence register; statuses reconciled to the completed verifications on 2026-12-06 | D1, D2, D12, D13 | Read; nsal-check ownership | VERIFIED |
| `legal/RC2-TO-RC3.md` | RC2 to RC3 change record | Yes | Accurate | None | none | Read | VERIFIED |
| `legal/RELEASE-READINESS.md` | Gates A to L | Yes | Lacked evidence, remaining action, role, dependency, date columns | Rebuilt; no gate passed; counts verified by script | A to L | registers check | CORRECTED |
| `legal/RISK-REGISTER.md` | Risk register | Yes | R7 mitigation out of date | Updated R7 | none | Read | CORRECTED |
| `legal/SCENARIOS-RC3.md` | 52 RC3 scenarios | Yes | Counts agree (52 rows; 13 not clear) | None | R3-1 to R3-8 | registers check | OPEN LEGAL REVIEW |
| `legal/SCENARIOS-v1.md` | Historical early scenarios | Yes | Lacked historical label | Added label | none | historical check | CORRECTED |
| `legal/SCENARIOS.md` | Historical RC2 scenarios | Yes | Lacked historical label | Added label | none | historical check | CORRECTED |
| `legal/THIRD-PARTY-LICENSES.md` | Third-party materials | Yes | Did not record the MIT and Apache references; prompt expected a references/ folder that does not exist | Recorded both references with sources and checksums; recorded absence | D15 | Fetched 2026-12-04 | OPEN OWNER DECISION |
| `rc3/LICENSE` | Preserved identical RC3 copy (ADR 0003) | Yes | Byte-identical to LICENSE | None | ADR 0003 | cmp LICENSE rc3/LICENSE; pinned checksum | VERIFIED |
| `templates/adoption-notice.txt` | Adopter notice | Yes | No Nova contact | None | DD-9 | contact-scope | VERIFIED |
| `templates/cla-acceptance-record.md` | Private acceptance record template | Yes | Fine; states no record exists | None | D6 | cla check | VERIFIED |
| `templates/commercial-request.txt` | Request template | Yes | Fine | None | none | Read | VERIFIED |
| `templates/copyright-notice.txt` | Adopter notice template | Yes | No Nova contact | None | DD-9 | contact-scope | VERIFIED |
| `templates/release-checklist.md` | Ten-gate checklist | Yes | Maps to gates A to L | None | none | Read | VERIFIED |
| `tests/run-tests.sh` | Validator fixtures | Yes | 32 fixtures but most checked only the exit code, not the reason | Rewritten: every failing fixture checks the intended message; many added | none | Executed | CORRECTED |
| `tools/nsal-check.sh` | Validator | Yes | Only keyword and structure checks; no identity, claims, CLA, register, pinned, workflow or anchor checks | Extended with those checks and fixtures | none | Executed | CORRECTED |
| `versions/rc2/LICENSE` | Historical RC2 baseline (one status sentence removed on 2026-12-05 by owner directive; see CHANGELOG) | Yes (read in full earlier; compared by checksum) | Unchanged; checksum matches the pinned and CHANGELOG records | None. Not edited | ADR 0001 | sha256 811b9ccb...; records and pinned checks; test fixture for archive change | VERIFIED |

## Files created by this pass (45)

| Path | Purpose | Fully inspected | Current correctness | Correction made or required | Related finding or decision | Evidence or test | Final status |
|---|---|---|---|---|---|---|---|
| `legal/FULL-REPOSITORY-AUDIT.md` | This inventory | n/a | n/a | Created | all | Generated from git ls-files plus new files | VERIFIED |
| `legal/COMMERCIAL-BOUNDARY-ANALYSIS.md` | R3-1, D8, D9, R3-6, R3-8, R3-10 analysis | n/a | New | Created | R3-1, R3-4, R3-6, R3-8, R3-10, D8, D9 | Read back | OPEN OWNER DECISION |
| `legal/INTEROPERABILITY-AND-REDISTRIBUTION.md` | R3-5, R3-7, DD-5 analysis | n/a | New | Created | R3-5, R3-7 | Read back | OPEN LEGAL REVIEW |
| `legal/CONTRIBUTION-ANALYSIS.md` | DD-6, R3-2, D7 analysis | n/a | New | Created | R3-2, D7 | Read back | OPEN LEGAL REVIEW |
| `legal/TRADEMARK-RESEARCH.md` | Trademark status record | n/a | New | Created | D12 | Web searches 2026-12-04; limits stated | OPEN EXTERNAL EVIDENCE |
| `legal/FINAL-AUDIT-REPORT.md` | Final audit report (Part 17) | n/a | New | Created | all | Generated by the audit pass from git and test output | VERIFIED |
| `legal/FINAL-POST-RELEASE-AUDIT.md` | Final post-release audit (2026-12-05) | n/a | New | Created | all | Written by the post-release pass from git, API, curl and test output | VERIFIED |
| `legal/VERIFICATION-EVIDENCE-REGISTER.md` | Central ownership, legal and trademark verification register | n/a | New | Created in the rectification pass (2026-12-06) | Rectification prompt Part 9 | nsal-check ownership; run-tests fixtures | VERIFIED |
| `tools/occurrence-register.py` | Occurrence register generator and verifier, per-file treatment, defect cross-reference | n/a | New | Created in master correction round 2 (2026-12-06) | NSAL-05, Part 5 | nsal-check occurrence; run-tests fixtures | VERIFIED |
| `legal/occurrence-register.json` | Machine-readable occurrence register (generated) | n/a | New | Generated by the tool | Part 5 | tools/occurrence-register.py verify | VERIFIED |
| `legal/OCCURRENCE-REGISTER.md` | Human-readable occurrence summary, per-file treatment and RC3 cross-reference (generated) | n/a | New | Generated by the tool | NSAL-05, Part 5 | tools/occurrence-register.py verify | VERIFIED |
| `legal/RECTIFICATION-REPORT.md` | Rectification findings, classification, first and second audit | n/a | New | Created in the rectification pass (2026-12-06) | Rectification prompt Parts 13 and 14 | nsal-check ownership; run-tests fixtures | VERIFIED |
| `legal/CHECKSUMS.txt` | Pinned checksums | n/a | New | Created | I | pinned check | VERIFIED |
| `docs/cla-acceptance-process.md` | CLA acceptance proposal (not active) | n/a | New | Created | D6 | cla check | OPEN OWNER DECISION |
| `templates/cla-acceptance-record.schema.json` | Machine-readable record schema | n/a | New | Created | D6 | cla check; fixtures | OPEN OWNER DECISION |
| `templates/maintainer-merge-checklist.md` | Maintainer checklist (proposal) | n/a | New | Created | D6 | Read back | OPEN OWNER DECISION |
| `tools/cla-record-check.py` | Validator for CLA records | n/a | New | Created | D6 | Unit fixtures in tests/run-tests.sh | VERIFIED |
| `examples/use-cases.md` | 15 worked use cases with clause cites | n/a | New | Created | R3-1 to R3-10 | links check | OPEN LEGAL REVIEW |
| `templates/commercial-agreement.txt` | Draft Commercial Agreement template (not legally reviewed) | n/a | New | Created in the documentation sync after the owner decision pass | NSAL 3, 7.1 | Read against LICENSE 3.1 to 3.4, 7.1, 9.8, 12.3 | OPEN LEGAL REVIEW |
| `assets/nova-inc-logo.svg` | Animated NOVA INC. logo, the license visual identity | n/a | New | Created in the brand identity pass | D2, D14 | nsal-check brand; XML well-formedness; rendered preview | VERIFIED |
| `rc4/LICENSE` | Preserved identical RC4 copy (required-logo condition, D16) | n/a | Byte-identical to LICENSE | Created in the RC4 pass | D16 | cmp LICENSE rc4/LICENSE; pinned checksum | VERIFIED |
| `legal/RC3-TO-RC4.md` | RC3 to RC4 change record | n/a | New | Created in the RC4 pass | D16 | Read back | VERIFIED |
| `rc5/LICENSE` | Preserved RC5 candidate text (the root LICENSE moved to the final 1.0 text on 2026-12-05) | n/a | New | Created in the RC5 pass | D14 | Read back | VERIFIED |
| `legal/RC4-TO-RC5.md` | RC4 to RC5 change record | n/a | New | Created in the RC5 pass | D14 | Read back | VERIFIED |
| `legal/RC5-BLOCKED-SOURCE-MATERIAL.md` | Items blocked by missing source material | n/a | New | Created in the RC5 pass | D14 | Read back | VERIFIED |
| `legal/RC5-REMOVAL-EVIDENCE.md` | Record that the removed certification wording is absent from every file | n/a | New | Created in the RC5 pass | D14 | Read back | VERIFIED |
| `legal/RC5-CONTRIBUTOR-TERMS-APPROVED-TEXT.md` | Owner's approved contributor terms (verbatim) and conflict analysis | n/a | New | Created in the contributor terms pass | D14 | Read back | VERIFIED |
| `legal/LEGAL-REVIEW-RC4-HISTORICAL.md` | Preserved RC4 legal review document (history) | n/a | New | Created in the RC5 pass | D14 | Read back | VERIFIED |
| `legal/RELEASE-READINESS-RC4-HISTORICAL.md` | Preserved RC4 release readiness document (history) | n/a | New | Created in the RC5 pass | D14 | Read back | VERIFIED |
| `templates/readme-license-section.md` | Adopter README License section with the required logo | n/a | New | Created in the RC4 pass | D16 | nsal-check brand | VERIFIED |
| `templates/NSAL-CREDITS.md` | Logo notice file template (credits) for everyone Section 11.4 binds | n/a | New | Created in the RC4 pass | D16 | nsal-check brand | VERIFIED |
| `NSAL-CREDITS.md` | This repository's own logo notice file for everyone Section 11.4 binds | n/a | New | Created in the RC4 pass | D16 | nsal-check brand | VERIFIED |
| `tools/nsal-verify-record.py` | Reusable validator for the current verification record (offline, and online against the public GitHub API or mocked fixtures) | n/a | New | Created in the final correction pass | R3 verification record | nsal-check review3; run-tests fixtures (offline and mocked online) | VERIFIED |
| `legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md` | Supplementary explanation of Nova's role, attribution comparison with NASL, lawyer request procedure and limits of support (not a license term) | n/a | New | Created in the support and enforcement framework pass | Owner master prompt of 2026-12-04 | nsal-check support; run-tests fixtures | OPEN LEGAL REVIEW |
| `legal/OWNER-DECISIONS-PENDING.md` | Decision document: owner Decisions 1 to 8 with options, consequences and draft clause wording (not applied) | n/a | New | Created in the master correction pass (2026-12-05) | Master prompt Parts 2.6, 4.10, 12.3 | tools/nsal-check.sh review3 | NEW |
| `legal/AUDIT-1.md` | First independent self audit of the master correction pass | n/a | New | Created in the master correction pass (2026-12-05) | Master prompt Part 10 | tools/nsal-check.sh required | NEW |
| `legal/AUDIT-2.md` | Second independent self audit, rebuilt from the final tree | n/a | New | Created in the master correction pass (2026-12-05) | Master prompt Part 11 | tools/nsal-check.sh required | NEW |
| `examples/fork-and-attribution/README.md` | Example: Jerry, Alex, attribution notice and false ownership scenario | n/a | New | Created in the master correction pass (2026-12-05) | Master prompt Part 6 | tools/nsal-check.sh required, links | NEW |
| `legal/CROSS-REPO-MATRIX.md` | Cross-repository comparison of NSAL and NASL with contradiction search | n/a | New | Created in the master correction pass (2026-12-05) | Master prompt Part 5 | tools/nsal-check.sh inventory | NEW |
| `tools/nsal-logo.sh` | Inserts and checks the required logo in an adopter README | n/a | New | Created in the RC4 pass | D16 | nsal-check brand; run-tests fixtures | VERIFIED |
| `legal/FILE-AUDIT-MATRIX.md` | Current per-file matrix: size, hash, link and stale-wording scan, class, change | n/a | New | Created in the final audit pass (2026-12-05) | Master prompt Part 6 | tools/nsal-check.sh inventory | NEW |
| `docs/release-artifacts.md` | Procedure for the reproducible release archive and its checksums (written for the RC5 candidate; applies to NSAL 1.0) | n/a | New | Created in the final audit pass (2026-12-05) | Master prompt Parts 10 and 11 | tools/nsal-check.sh inventory | NEW |
| `tools/make-release-archive.sh` | Builds the reproducible candidate archive and SHA256SUMS from one commit | n/a | New | Created in the final audit pass (2026-12-05) | Master prompt Parts 10 and 11 | run twice and compared with cmp | NEW |
| `.github/workflows/cla-acceptance.yml` | Pull request check that runs the CLA acceptance statement validation | n/a | New | Created in the CLA activation pass (2026-12-05) | Master prompt section 5.2 | run-tests fixtures | NEW |
| `tools/cla-acceptance-check.sh` | Validates the CLA acceptance statement in a pull request body (version and CLA.md checksum) | n/a | New | Created in the CLA activation pass (2026-12-05) | Master prompt section 5.2 | run-tests fixtures | NEW |

## Non-file items inspected

| Item | Result |
|---|---|
| Git history (5 commits on main: 794f27b, 1285a7a, e2ad93b, 69e4cf4, e9c18cb) | LICENSE history: d9d2eed, 18175a9, e9c18cb. Explains the RC2 baseline and the RC3 swap. VERIFIED |
| GitHub rulesets (public API, re-read) | `protect-main` (id 28741180) active on the default branch: linear history, pull request required, 0 required approvals, code owner review off, thread resolution required, no force push, no deletion; no required status checks rule at the time of this pass (the `check` status check was required later, see GOVERNANCE.md). `protect-release-tags` (id 28741226) active on all tags: no update, no deletion, no force push. The API shows no bypass actors without sign-in; whether any bypass exists cannot be verified here |
| GitHub Actions runs (public API) | Run on the starting commit e9c18cb: https://github.com/segz7448/NSAL/actions/runs/47336051728 (success). Run on the audit commit ec9a790: https://github.com/segz7448/NSAL/actions/runs/47367816185 (success). Run on the strict-pass commit eca7f90: https://github.com/segz7448/NSAL/actions/runs/47372452062 (success). Each run was checked for the head SHA it ran on and for step conclusions; test counts inside CI logs were not read |
| Tags and releases | 0 tags, 0 releases |
| Branches | `main` (protected). Unprotected and left alone: `directive-v2`, `phase6-governance`, `rc3-mit-apache`, `rc3-root-license`, the audit working branches `nsal-rc3-audit-v2` and `nsal-strict-pass`, and `segz7448-patch-1` (the PR #8 head branch, kept). The junk branch `nsal-rc3-audit` was deleted by the owner on 2026-12-04. Deleting the rest needs the owner |
| `references/` folder named in the audit brief | Does not exist in the repository. See THIRD-PARTY-LICENSES.md. OPEN OWNER DECISION |
