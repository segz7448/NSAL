# NSAL 1.0 final post-release audit

Audit date: 2026-12-05 (about 10:30 PM to 11:00 PM PST). Repository: https://github.com/segz7448/NSAL. Scope: the post-release pass requested in the owner's master prompt of 2026-12-05 10:30 PM (phonemsg-01M950RDGESTV4FCWD8STMNB41). This is an engineering audit. It is not legal advice and it does not reopen the legal review, which was completed on 2026-12-05.

Status words used below: Implemented, Tested and passed, Verified against live publication, Not done in this pass.

Historical note added 2026-12-06 (final reconciliation pass): the statements below that the `cla` check is not a required status check (CLA operational status, Security findings and Outstanding owner decisions) were true when this audit was written. Later on 2026-12-06 the owner made `cla` a required status check on `protect-main` and turned on required code-owner review (one approving review) with the Repository admin bypass; see [GOVERNANCE.md](../GOVERNANCE.md) and [RELEASE-READINESS.md](RELEASE-READINESS.md) Gate H. The rest of this audit stands as written.

## Release verification (Verified against live publication)

| Item | Result |
|---|---|
| Tag | `nsal-1.0` -> `ab0a34aded13d138285500d514f1b102fcf0a6e0`, read from the GitHub API on 2026-12-07. At the audit date (2026-12-05) the tag resolved to `7a7760079bd1b9bf6db7391f501eff09668543d4`; it was retargeted to current main on 2026-12-07 by the owner's decision |
| Release | https://github.com/segz7448/NSAL/releases/tag/nsal-1.0, "NSAL 1.0", published 2026-12-06T05:07:35Z (2026-12-05 PST), assets `NSAL-1.0.tar.gz` (248623 bytes) and `SHA256SUMS` |
| Archive SHA-256 | `8bfc7e95c512a5a0912f66045f853d304b3f5360b91ab5d31be9ab1b10db6c62`; the downloaded asset hashed with `sha256sum` equals the published SHA256SUMS line (re-verified 2026-12-07 after the retarget; the release-time hash `caff12bc590816d931bc1ec9af39d10d86c208aa4248e3d2920d32a5bc2d2c53` is historical) |
| Archive contents | `diff -rq` of the extracted archive against `git archive nsal-1.0` found no difference |
| Root LICENSE | SHA-256 `d55d1b8d572e043e8395abaedd43557368bd56ff238f18b7594eda54fff6ac77` at the tag and on main (byte-identical) |
| CLA.md | unchanged between `nsal-1.0` and main before this pass; changed by no commit of this pass |
| Changes since the tag | none: since the 2026-12-07 retarget the tag resolves to current main `ab0a34a`. At the audit date this row recorded commits #32, #33, #34, #35, #36 only (records, attorney details, the CLA check hardening, the verification record; no LICENSE or CLA.md change) |

The post-release changes are not part of the release archive. No tag was created or moved and no release was created or edited.

## Inventory

Tracked files: 104 including this report (103 before it); PR #38 adds no file. Folders containing tracked files: 20. The per-file matrix is [FILE-AUDIT-MATRIX.md](FILE-AUDIT-MATRIX.md) (path, type, size, SHA-256 prefix, stale-wording hits, result) and the inventory is [FULL-REPOSITORY-AUDIT.md](FULL-REPOSITORY-AUDIT.md). Both were produced by a program over every tracked file and are regenerated for the files changed in each pass.

Depth of inspection, stated plainly: in this pass I read in full the CLA mechanism and every file that states the CLA status (CLA.md, the two workflows, `tools/cla-acceptance-check.sh`, `tools/nsal-check.sh` CLA section, `docs/cla-acceptance-process.md`, `legal/RELEASE-READINESS.md`, `legal/RC5-BLOCKED-SOURCE-MATERIAL.md`, `legal/OWNER-DECISIONS-PENDING.md`, `legal/FINAL-AUDIT-REPORT.md`), and ran the program-based stale-wording search and the checker over all tracked files. I did not read every line of every tracked file by eye in this pass, and I do not claim 104 of 104 files were audited line by line. What was done for all tracked files outside the preserved rc3, rc4, rc5 and versions folders: a program-based full-text search (patterns for draft, not in force, no release, release candidate, pending, not active and similar), with every match opened in context. That search found more stale present-tense statements in seven files, corrected in the stale-status completion pass (PR #38). Files whose every line was read in this pass: the CLA mechanism and CLA-status files listed above. The earlier passes (2026-12-04 and 2026-12-05) recorded a line-by-line audit; this pass did not repeat it. Not done: a full line-by-line read of the remaining files, and of the preserved rc3, rc4, rc5 and versions texts (kept unchanged as history).

## Corrections made in this pass

| File | Correction |
|---|---|
| tools/cla-acceptance-check.sh | The acceptance statement must now be a line of its own and match the required statement exactly (version and CLA.md checksum). Quoted, partial, conflicting, extra-word, negated, wrong-version (including Version 1.05) and wrong-checksum statements fail with exit 1. Missing arguments exit 2 |
| tests/run-tests.sh | 10 new fixtures for the cases above (408 total) and the branch count |
| tools/nsal-check.sh | The usage comment said the CLA is "draft and not in force"; it now describes what the check enforces |
| legal/RELEASE-READINESS.md | Two present-tense statements that the CLA is not in force corrected |
| legal/RC5-BLOCKED-SOURCE-MATERIAL.md | The "not in force" statement marked as RC5-era history; the activation decision recorded |
| legal/FINAL-AUDIT-REPORT.md | RC3-era answers labeled historical; the verification record moved to main `4a82237` |
| docs/cla-acceptance-process.md | New Section 7 states the five CLA facts separately |
| GOVERNANCE.md, CHANGELOG.md, legal/FILE-AUDIT-MATRIX.md | Branch inventory, change log, matrix rows |
| README.md, GOVERNANCE.md, docs/release-artifacts.md, docs/contributor-rights.md, legal/CONTRIBUTION-ANALYSIS.md, legal/CROSS-REPO-MATRIX.md, tools/cla-record-check.py | Further stale present-tense statements corrected in PR #38 (release candidate, no release exists, CLA draft, CLA not active, no CLA process active) |
| GitHub repository metadata | Description now "Nova Source Available License (NSAL), Version 1.0, released ..." and website https://license.novamail.store (read back on the repository page). No topics were set |

## Legal integrity

- NSAL restrictions, noncommercial permissions and commercial licensing requirements: unchanged (LICENSE unchanged).
- CLA Sections 3(b) and 3(c) (Nova Inc. commercial relicensing and sublicensing as part of the project): unchanged. No copyright assignment was introduced; contributors keep ownership.
- NSAL and NASL stay separate; no NASL file was touched.
- Contributor pool boundaries unchanged (voluntary, 10% aggregate maximum, no separate individual cap, exactly six months). Its definitions remain open owner decisions (below).
- No external identifier or certification scheme is used or claimed.

## CLA operational status (five separate facts)

| Fact | Status |
|---|---|
| CLA text approved | Yes, CLA.md Version 1.0 |
| Activated by the owner | Yes, in force for new submissions from 2026-12-05 (owner message phonemsg-01M948800A8K6MFEJPNMKDC4B7) |
| Submission process enforces acceptance | Yes for pull requests: workflow `cla-acceptance` runs `tools/cla-acceptance-check.sh`. It is not a required status check in the repository rulesets (an owner change), and it does not cover direct pushes by people with write access (superseded 2026-12-06: `cla` is a required status check on `protect-main`) |
| A particular contributor accepted | None recorded. No non-owner pull request has exercised the live check. No acceptance record exists and none was invented |
| Evidence retained | The pull request body, GitHub account, head commit and check run are the public record. No private storage exists or is claimed |

## Security findings

- Workflows use no third-party actions and no secrets; `cla-acceptance` has `contents: read`, `documentation-check` has `contents: read` and `actions: read`. Neither uses `pull_request_target`, so fork pull requests run unprivileged. Implemented, unchanged.
- The CLA check fed the pull request body to a shell through a file, not through command text; the fix of this pass closed a looseness (statement parts matched anywhere in the body), not an injection hole.
- Finding, not changed: tracked scripts in `tools/` have mode 100644 (not executable). They are run as `bash tools/...` in the workflows and docs, so nothing breaks. Changing file modes through the web upload path is not available here.
- Finding, owner action: the `cla` check is not a required status check, so a maintainer can merge without it. (Done 2026-12-06: the owner made `cla` a required status check on `protect-main`.)

## Tests (Tested and passed)

Commands: `bash tests/run-tests.sh` (408 of 408 passed, 0 failed, run locally on the tree of PR #36; 398 of 398 on the tree of #34) and `bash tools/nsal-check.sh all .` (no FAIL; with `NSAL_ONLINE=1` the live checks passed except the expected "branch not yet created" line before each pass's own branch existed). Release archive, LICENSE and website checks were done with curl, sha256sum, cmp and diff as listed above.

## CI runs (read from the GitHub API)

| Run | Commit | Result |
|---|---|---|
| documentation-check 47613822011 (push, main) | `4a82237` (#34) | success |
| cla-acceptance 47618765102, documentation-check 47618765151 (PR #35) | `669dff1` | success |
| documentation-check 47618972725 (push, main) | `2dd530d` (#35) | **failure**: the verification record was 4 commits behind main (limit 3). A record-lag gate, not a test or license failure. Fixed by #36 |
| cla-acceptance 47619337042, documentation-check 47619337047 (PR #36) | `ff1a587` | success |
| documentation-check 47619517473 (push, main) | `a4bb0f2` (#36) | success |

The commit that carries this report is later than `a4bb0f2`; its own CI result is not recorded here.

## Website (Verified against live publication, 2026-12-05 about 10:36 PM PST)

https://license.novamail.store returns 200 over HTTPS (certificate issued by Google Trust Services, valid until 2027-03-05; Cloudflare). Pages /nsal/, /nasl/, /announcements/, /verify/, /status/, /compare/, /adopt/, /contact/, /nsal/license/, /nasl/license/, /verify.json and /sitemap.xml all return 200. `https://license.novamail.store/nsal/LICENSE.txt` is byte-identical to the NSAL LICENSE (`cmp`, SHA-256 `d55d1b8d...6ac77`). The NASL copy hashes to `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`, which equals the hash in the site's own verify.json (the NASL repository is another agent's scope and was not compared with its tag here). The announcement names NASL 1.0 and NSAL 1.0, links both repositories, states the attorney details and claims no external certification. The footer read "Built from NASL 45198fc and NSAL 7a77600", the release commits, at the audit date; re-read on 2026-12-07 after the retarget it reads "Built from NASL 3dfde63 and NSAL ab0a34a". https://novamail.store returns 404 JSON on its root; that is the company site and is outside this repository. Not done in this pass: mobile and desktop rendering, a link-by-link crawl and the release download links from the site (the site links the GitHub repositories and the LICENSE.txt files).

## Public announcement (Published and verified against the live site)

The announcement for NSAL 1.0 and NASL 1.0 is published at https://license.novamail.store/announcements/ (pages `/announcements/nsal-1-0/` and `/announcements/nasl-1-0/`; site version `508f9ea3`, verified by the site agent about 11:07 PM PST on 2026-12-05, and read again with `curl` about 11:31 PM PST: all three pages return 200). It is recorded as published, not as an open task. Other distribution channels are not done and stay not done unless the owner asks.

## Outstanding owner decisions

- Pool definitions: "eligible licensing income", contribution eligibility, size measurement, allocation formula, establishment procedure, administration, record keeping and deductions. All undefined; none was invented ([RC5-BLOCKED-SOURCE-MATERIAL.md](RC5-BLOCKED-SOURCE-MATERIAL.md)).
- Whether to make the `cla` check a required status check (done 2026-12-06, owner change), and whether to set up private storage for the fuller acceptance record (still open).
- Gates E, H, J and K stay PARTIAL in [RELEASE-READINESS.md](RELEASE-READINESS.md) for the reasons recorded there.

## Trademark wording update (2026-12-05, after the audit)

The owner instructed that trademark clearance is recorded as: Trademarked; clearance completed and publicly verified. This replaced the earlier wording. The owner-stated qualifiers were removed from the attorney, jurisdiction, review-date, ownership and publisher lines on 2026-12-06 (PR #41).

## Known limitations

No line-by-line read of all tracked files (see Inventory); the stale-status search is program-based, so a stale statement phrased in words outside the search patterns could remain. Tag signing was not done (checksum-only release, accepted by the owner). The live CLA check has not been exercised by an external contributor.

## Final project status

RELEASED WITH DOCUMENTED OWNER DECISIONS STILL OPEN.
