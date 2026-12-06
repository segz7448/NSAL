# File audit matrix (RC5 candidate)

Current record for main `033a3f5` plus the final audit pass. Internal engineering audit, not legal review. It replaces the 2026-12-04 snapshot in [FULL-REPOSITORY-AUDIT.md](FULL-REPOSITORY-AUDIT.md) as the current per-file record; that file stays as history.

## Method and limits

Every tracked file was processed by a program: size, line count, SHA-256, relative-link resolution (Markdown), and a scan of every line for stale-status wording (not supplied, not provided, not incorporated, not in RC5, not operative, awaiting approval, noncommercial-only, separate commercial agreement required, pending legal review, publication or ownership pending) and for Removed certification words. The operative documents and the legal records named in the final correction pass were then read and corrected by hand. A program match is a lead, not a verdict: each hit was classified as current, historical or an open owner item. This matrix does not claim a human read every line of the 800 KB repository. The test suite (`tests/run-tests.sh`) and `tools/nsal-check.sh all .` cover consistency rules across files.

## Totals

- Tracked files: 106
- Folders: 20
- Bytes: 861772
- Broken relative Markdown links: 0
- Files changed since `3990362` by the final correction passes: 55

## Matrix

| File | Purpose | Class | Lines | Bytes | SHA-256 (12) | Links | Broken | Stale-wording hits | Removed certification words | Condition | Change |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `.github/CODEOWNERS` | Legal and governance files need review by the code owner. | Tooling and tests | 29 | 849 | 231f6c4e2261 | 0 | 0 | 0 | 0 | Historical or tooling; no hits | No change needed |
| `.github/ISSUE_TEMPLATE/bug_report.md` | n/a | Tooling and tests | 14 | 225 | de71450f28d0 | 0 | 0 | 0 | 0 | Historical or tooling; no hits | No change needed |
| `.github/ISSUE_TEMPLATE/documentation_issue.md` | n/a | Tooling and tests | 12 | 212 | 6a6b0fabc0d2 | 0 | 0 | 0 | 0 | Historical or tooling; no hits | No change needed |
| `.github/ISSUE_TEMPLATE/license_question.md` | n/a | Tooling and tests | 14 | 361 | ceef398968b2 | 0 | 0 | 0 | 0 | Historical or tooling; no hits | No change needed |
| `.github/SECURITY.md` | Security Policy | Tooling and tests | 20 | 1063 | e53d81b4ffbf | 0 | 0 | 0 | 0 | Historical or tooling; no hits | No change needed |
| `.github/workflows/cla-acceptance.yml` | name: cla-acceptance | Tooling and tests | 29 | 950 | 6813bd66a560 | 0 | 0 | 0 | 0 | Historical or tooling; no hits | Corrected in the final correction passes (#22, #23, this pass) |
| `.github/workflows/documentation-check.yml` | name: documentation-check | Tooling and tests | 45 | 1879 | 33d5605227dc | 0 | 0 | 0 | 0 | Historical or tooling; no hits | Corrected in the final correction passes (#22, #23, this pass) |
| `ADOPTION.md` | Adopting NSAL | Operative documentation | 22 | 3954 | 88b3f09557e0 | 8 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `CHANGELOG.md` | Changelog | Historical record | 267 | 64764 | 203f855edf97 | 7 | 0 | 0 | 0 | Historical or tooling; no hits | Corrected in the final correction passes (#22, #23, this pass) |
| `CLA.md` | Contributor License Agreement (Version 1.0, in force for new submissions from 2026-12-05) | Operative documentation | 105 | 8783 | b31654fbf6d9 | 6 | 0 | 1 | 0 | Hits are open owner items (ownership, entity details), not stale claims | Corrected in the final correction passes (#22, #23, this pass) |
| `CODE_OF_CONDUCT.md` | Code of Conduct | Operative documentation | 11 | 488 | eeffbb3b0802 | 0 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `COMMERCIAL-LICENSE.md` | Commercial Authorization | Operative documentation | 47 | 5476 | dd0374650513 | 9 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `COMPLIANCE-GUIDE.md` | Security and compliance guide (not part of the license) | Operative documentation | 25 | 3057 | 1ca8ecf403f9 | 2 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `CONTRIBUTING.md` | Contributing | Operative documentation | 13 | 1896 | de2e74982f43 | 3 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `COPYRIGHT-AND-ATTRIBUTION.md` | Copyright and attribution guide (explanation, not part of the license) | Operative documentation | 22 | 2018 | 315340c15d2e | 6 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `FAQ.md` | FAQ | Operative documentation | 61 | 6946 | 8255a413ae8d | 9 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `GOVERNANCE.md` | Governance | Operative documentation | 122 | 22528 | b16a3538ba0e | 7 | 0 | 1 | 0 | Hits are open owner items (ownership, entity details), not stale claims | Corrected in the final correction passes (#22, #23, this pass) |
| `LICENSE` | Nova Source Available License (NSAL) | Operative license text | 420 | 26312 | d55d1b8d572e | 0 | 0 | 0 | 0 | CHECK | Corrected in the final correction passes (#22, #23, this pass) |
| `NOTICE` | Nova Source Available License (NSAL) repository | Operative documentation | 13 | 1965 | f7d0aa939a74 | 0 | 0 | 1 | 0 | Hits are open owner items (ownership, entity details), not stale claims | Corrected in the final correction passes (#22, #23, this pass) |
| `NSAL-CREDITS.md` | NSAL credits and logo notice | Operative documentation | 10 | 1157 | ec4440d61e67 | 0 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `PATENT-POLICY.md` | Patent policy (explanation, not part of the license) | Operative documentation | 11 | 1566 | 1bc137963d49 | 3 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `README.md` | Nova Source Available License (NSAL) | Operative documentation | 151 | 18300 | dadf8f30b3d8 | 109 | 0 | 1 | 0 | Hits are open owner items (ownership, entity details), not stale claims | Corrected in the final correction passes (#22, #23, this pass) |
| `REDISTRIBUTION-GUIDE.md` | Redistribution guide (explanation, not part of the license) | Operative documentation | 22 | 1793 | 271f2d247d1d | 1 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `SECURITY.md` | Security Policy | Operative documentation | 20 | 1063 | e53d81b4ffbf | 0 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `TRADEMARK-POLICY.md` | Trademark policy (explanation, not part of the license) | Operative documentation | 18 | 2330 | ea74f9ce571f | 1 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `VERSIONING.md` | Versioning and Verification | Operative documentation | 34 | 1919 | 6af1250bcdb4 | 4 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `assets/nova-inc-logo.svg` | <svg xmlns="http://www.w3.org/2000/svg" width="168" height="36" viewBox="0 0 168 36" role= | Operative documentation | 122 | 13380 | 8cb7a37e806e | 0 | 0 | 0 | 0 | Binary or asset; byte hash recorded | No change needed |
| `decisions/0001-keep-rc2-license-text.md` | ADR 0001: keep LICENSE rc2 unchanged during the directive pass | Historical record | 12 | 1123 | 9ad20bfeaf33 | 1 | 0 | 0 | 0 | Historical or tooling; no hits | No change needed |
| `decisions/0002-mit-and-apache-drafting-foundations.md` | ADR 0002: MIT and Apache 2.0 are the principal drafting foundations | Historical record | 13 | 1082 | 8bbef3f2dbc5 | 2 | 0 | 0 | 0 | Historical or tooling; no hits | No change needed |
| `decisions/0003-rc3-draft-location.md` | ADR 0003: where RC3 lives while it is a draft | Historical record | 16 | 2081 | bc4afe954d97 | 0 | 0 | 0 | 0 | Historical or tooling; no hits | Corrected in the final correction passes (#22, #23, this pass) |
| `docs/adoption-standard.md` | Independent adoption standard | Operative documentation | 54 | 4688 | a261be1f4ff2 | 4 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `docs/cla-acceptance-process.md` | CLA acceptance process (adopted mechanism, ACTIVE for new submissions from 2026-12-05) | Operative documentation | 74 | 8820 | d90ae5932b57 | 13 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `docs/commercial-use-matrix.md` | Commercial use matrix (NSAL 1.0 RC3) | Operative documentation | 49 | 5359 | 314c2d439e2a | 6 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `docs/contributor-rights.md` | Contributor rights model | Operative documentation | 62 | 5710 | 83328529efeb | 5 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `docs/copyright-ownership.md` | Copyright ownership in modified, combined and contributed works | Operative documentation | 31 | 2164 | b7f44d69bc20 | 1 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `docs/enforcement-model.md` | Termination and enforcement model (explanation, not part of the license) | Operative documentation | 22 | 1939 | 22af1cf67492 | 2 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `docs/international-considerations.md` | International considerations (research notes, not legal advice) | Operative documentation | 18 | 2266 | 1c857c05d6df | 2 | 0 | 1 | 0 | Hits are open owner items (ownership, entity details), not stale claims | No change needed |
| `docs/legal-architecture.md` | Legal architecture | Operative documentation | 26 | 2178 | 06bf16aaad62 | 3 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `docs/release-artifacts.md` | Release candidate archive and checksums | Operative documentation | 21 | 1935 | cda37a69a684 | 3 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `docs/release-integrity.md` | Release integrity system | Operative documentation | 73 | 9391 | 3fff2b6b63c8 | 10 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `docs/security-standard.md` | Repository security standard | Operative documentation | 32 | 3042 | 800f8b37b5b8 | 1 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `examples/basic-project/LICENSE` | Copyright (c) 2026 Example Author | Operative documentation | 9 | 406 | c8339d9cd0bb | 0 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `examples/commercial-request/README.md` | Example: commercial request | Operative documentation | 4 | 326 | ffe44f22212e | 2 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `examples/fork-and-attribution/README.md` | Example: Jerry's project, Alex's fork, attribution and false ownership | Operative documentation | 54 | 2652 | 38c3978da259 | 2 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `examples/independent-adoption/README.md` | Example: independent adoption | Operative documentation | 15 | 915 | 5c4f1a993dd9 | 0 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `examples/use-cases.md` | Worked use cases (RC3) | Operative documentation | 27 | 4260 | 0d4cf46733e8 | 7 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/AUDIT-1.md` | Audit 1: first self audit of the master correction pass (2026-12-05) | Historical record | 53 | 5740 | aceb22c28bb0 | 3 | 0 | 0 | 0 | Historical or tooling; no hits | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/AUDIT-2.md` | Audit 2: second audit, trying to disprove the completion claims (2026-12-05) | Historical record | 49 | 4792 | 7415e0a54947 | 2 | 0 | 0 | 0 | Historical or tooling; no hits | No change needed |
| `legal/AUDIT-PACKAGE.md` | Independent legal review package (index) | Legal record | 39 | 3878 | 25f87b36ce25 | 35 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `legal/BASELINE-REPORT.md` | Baseline report (before the master engineering directive) | Historical record | 34 | 2171 | 1cdf03a7742f | 2 | 0 | 0 | 0 | Historical or tooling; no hits | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/CHECKSUMS.txt` | Pinned SHA-256 records. Integrity only, not authenticity. Checked by tools/nsal-check.sh. | Legal record | 8 | 514 | b183caca1b01 | 0 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/COMMERCIAL-BOUNDARY-ANALYSIS.md` | Commercial Use boundary analysis (RC3) | Legal record | 107 | 13383 | 3c6f977a021c | 5 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `legal/COMPARATIVE-ANALYSIS.md` | Comparative analysis: MIT and Apache 2.0 as NSAL's reference licenses | Legal record | 57 | 8192 | c952b6ed7c33 | 4 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/CONTRIBUTION-ANALYSIS.md` | Contributions, the CLA and contributor withdrawal (RC3) | Legal record | 41 | 4400 | e28cbd35b741 | 4 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `legal/CROSS-REPO-MATRIX.md` | Cross-repository matrix: NSAL and NASL | Legal record | 26 | 3326 | 8344c18fe1a1 | 1 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/DRAFTING-DEFECTS.md` | Drafting defects: RC2 register (DD-1 to DD-14) and RC3 findings (R3-1 to R3-13) | Legal record | 57 | 14475 | 988bc44293ac | 17 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/FILE-AUDIT-MATRIX.md` | File audit matrix (RC5 candidate) | Legal record | 125 | 24610 | 65682c1807a1 | 0 | 0 | 0 | 0 | This file; its own hash is not recorded | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/FINAL-AUDIT-REPORT.md` | NSAL RC3 final audit report | Legal record | 293 | 23772 | bd4c8874889d | 5 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/FINAL-POST-RELEASE-AUDIT.md` | NSAL 1.0 final post-release audit | Legal record | 108 | 11879 | aa65a6d956b9 | 13 | 0 | 0 | 0 | No stale-wording hit | New in the post-release audit pass |
| `legal/RECTIFICATION-REPORT.md` | Rectification findings, classification and two audits | Legal record | 63 | 10369 | 96ef822db61a | 0 | 0 | 0 | 0 | No stale-wording hit in current status | New in the rectification pass (2026-12-06) |
| `legal/VERIFICATION-EVIDENCE-REGISTER.md` | Central verification evidence register | Legal record | 22 | 5390 | e0c55ea9a6f3 | 0 | 0 | 0 | 0 | No stale-wording hit in current status | New in the rectification pass (2026-12-06) |
| `legal/FULL-REPOSITORY-AUDIT.md` | Full repository audit and file inventory | Historical record | 137 | 24529 | 986de9f4282b | 4 | 0 | 0 | 0 | Historical or tooling; no hits | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/GAP-ANALYSIS.md` | Gap analysis against the master engineering directive | Historical record | 38 | 4819 | 0ac2658b2bc1 | 19 | 0 | 0 | 0 | Historical or tooling; no hits | No change needed |
| `legal/INTEROPERABILITY-AND-REDISTRIBUTION.md` | Modification versus interoperability, and redistribution (RC3) | Legal record | 62 | 6731 | 0bb0e635d0b5 | 4 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `legal/LEGAL-DECISIONS.md` | Legal decisions register | Legal record | 182 | 30308 | 85764f098f1e | 10 | 0 | 2 | 0 | Hits are open owner items (ownership, entity details), not stale claims | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/LEGAL-REVIEW-RC4-HISTORICAL.md` | Legal review status and checklist | Historical record | 55 | 5099 | 000042e6be4b | 3 | 0 | 0 | 0 | Historical or tooling; no hits | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/LEGAL-REVIEW.md` | Legal review status | Legal record | 22 | 2444 | 6854a51dbdbf | 5 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/LICENSE-COMPATIBILITY.md` | Comparison with other licenses | Legal record | 57 | 5486 | 10bcdc936b73 | 2 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/OWNER-DECISIONS-PENDING.md` | Owner decisions pending (master correction pass, 2026-12-05) | Legal record | 99 | 15486 | 8ec80ebda602 | 14 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/OWNERSHIP-EVIDENCE.md` | Ownership evidence register | Legal record | 45 | 5251 | 65877721dd68 | 1 | 0 | 14 | 0 | Hits are open owner items (ownership, entity details), not stale claims | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/RC2-TO-RC3.md` | RC2 to RC3 change record | Historical record | 22 | 2346 | 6624209f6ac1 | 5 | 0 | 0 | 0 | Historical or tooling; no hits | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/RC3-TO-RC4.md` | RC3 to RC4 change record | Historical record | 18 | 2489 | a70b1a903af1 | 7 | 0 | 0 | 0 | Historical or tooling; no hits | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/RC4-TO-RC5.md` | RC4 to RC5 | Historical record | 15 | 1024 | faa6154f1556 | 2 | 0 | 1 | 0 | Historical or tooling; stale-wording hits are not current claims | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/RC5-BLOCKED-SOURCE-MATERIAL.md` | RC5: items blocked by missing source material | Legal record | 45 | 5075 | bef97b519c9d | 2 | 0 | 3 | 0 | Hits are open owner items (ownership, entity details), not stale claims | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/RC5-CONTRIBUTOR-TERMS-APPROVED-TEXT.md` | RC5 contributor terms and income-sharing pool: approved text and conflict analysis (local, | Legal record | 196 | 18490 | cfc708a98835 | 1 | 0 | 5 | 0 | Hits are open owner items (ownership, entity details), not stale claims | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/RC5-REMOVAL-EVIDENCE.md` | RC5 removal evidence: removed certification wording | Legal record | 14 | 1775 | dacd90d60df0 | 0 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/RELEASE-READINESS-RC4-HISTORICAL.md` | Release readiness assessment (gates A to L) | Historical record | 147 | 21126 | 5e12c10cd361 | 31 | 0 | 5 | 0 | Historical or tooling; stale-wording hits are not current claims | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/RELEASE-READINESS.md` | Release readiness assessment (gates A to L) | Legal record | 148 | 26534 | 1b304f1a691e | 47 | 0 | 2 | 0 | Hits are open owner items (ownership, entity details), not stale claims | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/RISK-REGISTER.md` | Outstanding risks register | Legal record | 24 | 3180 | 8d2702ee578e | 0 | 0 | 1 | 0 | Hits are open owner items (ownership, entity details), not stale claims | No change needed |
| `legal/SCENARIOS-RC3.md` | RC3 scenario suite | Legal record | 73 | 12903 | 11acedb54a18 | 7 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `legal/SCENARIOS-v1.md` | Scenario validation (self-check, not legal advice) | Historical record | 32 | 2625 | 4054839593f1 | 0 | 0 | 0 | 0 | Historical or tooling; no hits | No change needed |
| `legal/SCENARIOS.md` | Scenario test report | Legal record | 45 | 5855 | d3bb3d7e2719 | 2 | 0 | 1 | 0 | Hits are open owner items (ownership, entity details), not stale claims | No change needed |
| `legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md` | Nova support and enforcement framework (explanation, not part of the license) | Legal record | 363 | 35289 | ea1b5370a9e2 | 31 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `legal/THIRD-PARTY-LICENSES.md` | Third-party licenses and reference materials | Legal record | 15 | 2082 | a678625b02f5 | 0 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `legal/TRADEMARK-RESEARCH.md` | Trademark status | Legal record | 14 | 890 | 82af8f7cfc9f | 1 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `rc3/LICENSE` | Nova Source Available License (NSAL) | Preserved historical text | 355 | 21749 | 7999a7ee096f | 0 | 0 | 1 | 0 | Preserved history (status paragraph sentences removed 2026-12-05 by owner directive) | Corrected in the final correction passes (#22, #23, this pass) |
| `rc4/LICENSE` | Nova Source Available License (NSAL) | Preserved historical text | 420 | 26377 | c155e50fec07 | 0 | 0 | 1 | 0 | Preserved history (status paragraph sentences removed 2026-12-05 by owner directive) | Corrected in the final correction passes (#22, #23, this pass) |
| `rc5/LICENSE` | Nova Source Available License (NSAL) | Operative license text | 420 | 26353 | 78647f2d9b87 | 0 | 0 | 0 | 0 | Operative; byte-compared, RC5 label present | No change needed |
| `templates/NSAL-CREDITS.md` | NSAL credits and logo notice | Template | 10 | 1158 | 13eb4f8c7ee9 | 0 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `templates/adoption-notice.txt` | [PROJECT NAME] is source-available software, not open source. | Template | 9 | 687 | 0f4db278b856 | 0 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `templates/cla-acceptance-record.md` | CLA acceptance record (template, kept privately, not in the public repository) | Template | 18 | 487 | d077a6185266 | 0 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `templates/cla-acceptance-record.schema.json` | { | Template | 34 | 2110 | a5ff623c8611 | 0 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `templates/commercial-agreement.txt` | DRAFT TEMPLATE. NOT PART OF THE REVIEWED LICENSE TEXT. NOT LEGAL ADVICE. | Template | 74 | 5613 | 5ec8c5628999 | 0 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `templates/commercial-request.txt` | Subject: Commercial license request for [PROJECT] [VERSION] | Template | 13 | 463 | bc23954594bb | 0 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `templates/copyright-notice.txt` | Copyright (c) [YEAR] [COPYRIGHT HOLDER] | Template | 8 | 583 | 581e3676b135 | 0 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `templates/maintainer-merge-checklist.md` | Maintainer merge checklist for external contributions (active for new submissions from 202 | Template | 16 | 1544 | e148c4c390d4 | 1 | 0 | 0 | 0 | No stale-wording hit | Corrected in the final correction passes (#22, #23, this pass) |
| `templates/readme-license-section.md` | License | Template | 8 | 989 | 499b37b87493 | 0 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `templates/release-checklist.md` | Release checklist (per NSAL version) | Template | 22 | 1082 | 22730663d379 | 1 | 0 | 0 | 0 | No stale-wording hit | No change needed |
| `tests/run-tests.sh` | Deterministic fixtures for tools/nsal-check.sh and tools/cla-record-check.py. | Tooling and tests | 530 | 88793 | 22af50a12655 | 0 | 0 | 2 | 0 | Historical or tooling; stale-wording hits are not current claims | Corrected in the final correction passes (#22, #23, this pass) |
| `tools/cla-acceptance-check.sh` | CLA acceptance check for pull requests (active for new submissions from 2026-12-05). | Tooling and tests | 49 | 3538 | e90d4ec0dfa2 | 0 | 0 | 0 | 0 | Historical or tooling; no hits | Corrected in the final correction passes (#22, #23, this pass) |
| `tools/cla-record-check.py` | """Validate an NSAL CLA acceptance record (JSON). It never proves identity, consent or leg | Tooling and tests | 188 | 8688 | 1c6f0e8264a6 | 0 | 0 | 0 | 0 | Historical or tooling; no hits | No change needed |
| `tools/make-release-archive.sh` | Build a reproducible release-candidate archive of the adopter-facing files from a commit. | Tooling and tests | 20 | 1261 | 51ea9fc2e48b | 0 | 0 | 0 | 0 | Historical or tooling; no hits | Corrected in the final correction passes (#22, #23, this pass) |
| `tools/nsal-check.sh` | nsal-check.sh: mechanical checks only. It does not establish legal compliance. | Tooling and tests | 831 | 70556 | dae8b5e17749 | 0 | 0 | 4 | 0 | Historical or tooling; stale-wording hits are not current claims | Corrected in the final correction passes (#22, #23, this pass) |
| `tools/nsal-logo.sh` | nsal-logo.sh: insert, carry and check the NOVA INC. logo that NSAL Section 11.4 requires. | Tooling and tests | 77 | 5030 | ea066f078cdf | 0 | 0 | 0 | 0 | Historical or tooling; no hits | No change needed |
| `tools/nsal-verify-record.py` | """Validate the current verification record of NSAL (legal/FINAL-AUDIT-REPORT.md). | Tooling and tests | 381 | 20916 | b895666efc9d | 0 | 0 | 0 | 0 | Historical or tooling; no hits | Corrected in the final correction passes (#22, #23, this pass) |
| `versions/rc2/LICENSE` | Nova Source Available License (NSAL) | Preserved historical text | 165 | 8423 | ba43cca7ace1 | 0 | 0 | 1 | 0 | Preserved history (status paragraph sentences removed 2026-12-05 by owner directive) | Corrected in the final correction passes (#22, #23, this pass) |
