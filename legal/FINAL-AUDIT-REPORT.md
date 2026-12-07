# NSAL RC3 final audit report

Status: prepared as a local working draft during the audit and correction passes of 2026-12-04 and subsequently committed (see "Current verification" and the historical record "Earlier verification record"). Internal drafting and technical review. Not legal advice. Historical note added 2026-12-06: the statements "not legal review, not legal approval, not a release" describe this draft report as written on 2026-12-04, not the project; NSAL 1.0 was published on 2026-12-05 (tag `nsal-1.0`) and the legal review and approval are recorded as completed in legal/LEGAL-REVIEW.md.

## Owner decision pass (2026-12-04, after PR #9)

Based on main at `29a073f`. On the owner's instructions (ownership belongs to Nova Inc.; complete the license decisions; no lawyer; governing law Delaware plus United States federal law, exclusive Delaware courts, no additional forum) this pass decided D1 to D14 and closed R3-1 to R3-13, recorded in legal/LEGAL-DECISIONS.md and legal/DRAFTING-DEFECTS.md. **The operative RC3 text was changed** (1.10 donations paragraph, 1.13 affiliated organizations defined by control, 6.1 survival ends only under Section 9, 9.1 names Section 5.4, notes removed from 7.3 and 12.7). `LICENSE` and `rc3/LICENSE` are byte-identical with SHA-256 `7999a7ee096f6d8dccf39b70b52de7cd8193876ee1e92b7bd16be42e2667a319`. `versions/rc2/LICENSE` is unchanged. These are owner decisions and declarations: not legal review, not independent verification of ownership, no trademark clearance, not a release. Earlier sections below describe the earlier passes as recorded and keep their original hashes where they say so.

## Commits

- Starting commit: `e9c18cb8cf0cefc38bc1e7c7e2886bc83e737e58` (main). Historical baseline, kept as recorded.
- Audit pass: `ec9a790`, merged to main as PR #5 (squash).
- Strict compliance pass: `eca7f90`, merged to main as PR #6 (squash).
- Correction pass: `02ef886b345ca9228d965ef917053e0fbe65ca77`, merged to main as PR #7 (squash), CI run https://github.com/segz7448/NSAL/actions/runs/47376148302 (success).
- Task 12 pass: `b596bcf26ba477e4eb82cbc9868453f21eb658b6`, merged to main as PR #8 (squash), CI run https://github.com/segz7448/NSAL/actions/runs/47379281825 (success). The PR SHA run was https://github.com/segz7448/NSAL/actions/runs/47379084397 (success). The follow-up commit that carries this version of the report cannot record its own CI result; that is recorded in CHANGELOG.md after it lands.

## Current verification (main ab0a34a)

Read from the GitHub API (public endpoints) on 2026-12-07 (about 4:40 AM PST), after PR #55 (squash merged 2026-12-07). This is the last externally verified main snapshot. The correction commit that carries this record is a later commit, and this record cannot name its own CI result.

| Item | Record |
|---|---|
| Main head verified | `ab0a34aded13d138285500d514f1b102fcf0a6e0` ("NSAL: second code owners (mceeomoba, novamailinc) in CODEOWNERS and records (#55)"), squash merge of PR #55 (https://github.com/segz7448/NSAL/pull/55), read from the GitHub API on 2026-12-07 |
| CI on main | https://github.com/segz7448/NSAL/actions/runs/47789461702 (push, `ab0a34a`, branch `main`, workflow `documentation-check`, created 2026-12-07T09:23:30Z), conclusion **success** |
| CI head SHA | `ab0a34aded13d138285500d514f1b102fcf0a6e0` |
| CI conclusion | success |
| Required job | `check` (conclusion success, read from the jobs API of run 47789461702 on 2026-12-07) |
| Tests | **437 of 437** validator fixtures passed (`bash tests/run-tests.sh`), and `bash tools/nsal-check.sh all .` printed no FAIL, both run locally on the tree of the correction branch that carries this record on 2026-12-07 (a local result, not a CI result) |
| Tracked files | 109 |
| Root LICENSE SHA-256 | `d55d1b8d572e043e8395abaedd43557368bd56ff238f18b7594eda54fff6ac77` (the final NSAL 1.0 text) |
| rc5/LICENSE SHA-256 | `78647f2d9b87b28ec46630f7b294d88c64cd41104d8aca61372ec48b1325b034` |
| rc4/LICENSE SHA-256 | `c155e50fec071c461e0bad1ec68e41ff4b9b581066bc1adb70804cadb35a818c` |
| rc3/LICENSE SHA-256 | `7999a7ee096f6d8dccf39b70b52de7cd8193876ee1e92b7bd16be42e2667a319` |
| RC2 LICENSE SHA-256 | `ba43cca7ace104f517513cb7cd77ed57d159790e2ce4817ca2dde972bb295f39` |
| Root and rc5 | Differ by design: the root `LICENSE` is the final NSAL 1.0 text and `rc5/LICENSE` is the preserved RC5 candidate. rc4/LICENSE is preserved history and differs |
| Root and RC3 | Differ by design: the root is the final NSAL 1.0 text. rc3/LICENSE is preserved unchanged and versions/rc2/LICENSE is unchanged |
| Tags | 1 |
| Releases | 1 |
| Required status check | `check` and `cla` (GitHub Actions) are required status checks on the active ruleset `protect-main`; required code-owner review (one approving review) was added on 2026-12-06 by owner decision and read back through the public rules API and the settings page; Repository admin is a bypass actor so the single code owner is not locked out of merging (GOVERNANCE.md has the detail) |
| This commit | This report cannot record the CI of its own commit. The correction commit's CI result is recorded after it runs |

A passing CI run and passing fixtures show that the repository checks pass. They are not legal review, legal approval or release authorization, and every gate in [RELEASE-READINESS.md](RELEASE-READINESS.md) stays as recorded there.

The operative license files were not changed by this correction: the diff of the correction commit does not touch LICENSE, rc5/LICENSE, rc4/LICENSE, rc3/LICENSE or versions/rc2/LICENSE.

### Historical record (main 88aacee, PR #53, superseded by the table above)

Read from the GitHub API (public endpoints) on 2026-12-06 (about 9:25 PM PST), after PR #53 (squash merged 2026-12-06). This is the last externally verified main snapshot. The correction commit that carries this record is a later commit, and this record cannot name its own CI result.

| Item | Record |
|---|---|
| Main head verified | `88aaceeb27532f405e3d7988e75b52cfeae69d3c` ("NSAL: recompute file audit matrix hashes, record verification at aff04d3 (#53)"), squash merge of PR #53 (https://github.com/segz7448/NSAL/pull/53), read from the GitHub API on 2026-12-06 |
| CI on main | https://github.com/segz7448/NSAL/actions/runs/47703736293 (push, `88aacee`, branch `main`, workflow `documentation-check`, created 2026-12-06T21:24:45Z), conclusion **success** |
| CI head SHA | `88aaceeb27532f405e3d7988e75b52cfeae69d3c` |
| CI conclusion | success |
| Required job | `check` (conclusion success, read from the jobs API of run 47703736293 on 2026-12-06) |
| Tests | **437 of 437** validator fixtures passed (`bash tests/run-tests.sh`), and `bash tools/nsal-check.sh all .` printed no FAIL, both run locally on the tree of the correction branch that carries this record on 2026-12-06 (a local result, not a CI result) |
| Tracked files | 109 |
| Root LICENSE SHA-256 | `d55d1b8d572e043e8395abaedd43557368bd56ff238f18b7594eda54fff6ac77` (the final NSAL 1.0 text) |
| rc5/LICENSE SHA-256 | `78647f2d9b87b28ec46630f7b294d88c64cd41104d8aca61372ec48b1325b034` |
| rc4/LICENSE SHA-256 | `c155e50fec071c461e0bad1ec68e41ff4b9b581066bc1adb70804cadb35a818c` |
| rc3/LICENSE SHA-256 | `7999a7ee096f6d8dccf39b70b52de7cd8193876ee1e92b7bd16be42e2667a319` |
| RC2 LICENSE SHA-256 | `ba43cca7ace104f517513cb7cd77ed57d159790e2ce4817ca2dde972bb295f39` |
| Root and rc5 | Differ by design: the root `LICENSE` is the final NSAL 1.0 text and `rc5/LICENSE` is the preserved RC5 candidate. rc4/LICENSE is preserved history and differs |
| Root and RC3 | Differ by design: the root is the final NSAL 1.0 text. rc3/LICENSE is preserved unchanged and versions/rc2/LICENSE is unchanged |
| Tags | 1 |
| Releases | 1 |
| Required status check | `check` and `cla` (GitHub Actions) are required status checks on the active ruleset `protect-main`; required code-owner review (one approving review) was added on 2026-12-06 by owner decision and read back through the public rules API and the settings page; Repository admin is a bypass actor so the single code owner is not locked out of merging (GOVERNANCE.md has the detail) |
| This commit | This report cannot record the CI of its own commit. The correction commit's CI result is recorded after it runs |

A passing CI run and passing fixtures show that the repository checks pass. They are not legal review, legal approval or release authorization, and every gate in [RELEASE-READINESS.md](RELEASE-READINESS.md) stays as recorded there.

The operative license files were not changed by this correction: the diff of the correction commit does not touch LICENSE, rc5/LICENSE, rc4/LICENSE, rc3/LICENSE or versions/rc2/LICENSE.

### Historical record (main aff04d3, PR #52, superseded by the table above)

Read from the GitHub API (public endpoints) on 2026-12-06 (about 1:10 PM PST), after PR #52 (squash merged 2026-12-06). This is the last externally verified main snapshot. The correction commit that carries this record is a later commit, and this record cannot name its own CI result.

| Item | Record |
|---|---|
| Main head verified | `aff04d3550598cd0f5334dab6c7906eb59c6eb09` ("NSAL: final production reconciliation (stale ruleset and review status, 5b201a0 verification record) (#52)"), squash merge of PR #52 (https://github.com/segz7448/NSAL/pull/52), read from the GitHub API on 2026-12-06 |
| CI on main | https://github.com/segz7448/NSAL/actions/runs/47702031102 (push, `aff04d3`, branch `main`, workflow `documentation-check`, created 2026-12-06T21:08:45Z), conclusion **success** |
| CI head SHA | `aff04d3550598cd0f5334dab6c7906eb59c6eb09` |
| CI conclusion | success |
| Required job | `check` (conclusion success, read from the jobs API of run 47702031102 on 2026-12-06) |
| Tests | **437 of 437** validator fixtures passed (`bash tests/run-tests.sh`), and `bash tools/nsal-check.sh all .` printed no FAIL, both run locally on the tree of the correction branch that carries this record on 2026-12-06 (a local result, not a CI result) |
| Tracked files | 109 |
| Root LICENSE SHA-256 | `d55d1b8d572e043e8395abaedd43557368bd56ff238f18b7594eda54fff6ac77` (the final NSAL 1.0 text) |
| rc5/LICENSE SHA-256 | `78647f2d9b87b28ec46630f7b294d88c64cd41104d8aca61372ec48b1325b034` |
| rc4/LICENSE SHA-256 | `c155e50fec071c461e0bad1ec68e41ff4b9b581066bc1adb70804cadb35a818c` |
| rc3/LICENSE SHA-256 | `7999a7ee096f6d8dccf39b70b52de7cd8193876ee1e92b7bd16be42e2667a319` |
| RC2 LICENSE SHA-256 | `ba43cca7ace104f517513cb7cd77ed57d159790e2ce4817ca2dde972bb295f39` |
| Root and rc5 | Differ by design: the root `LICENSE` is the final NSAL 1.0 text and `rc5/LICENSE` is the preserved RC5 candidate. rc4/LICENSE is preserved history and differs |
| Root and RC3 | Differ by design: the root is the final NSAL 1.0 text. rc3/LICENSE is preserved unchanged and versions/rc2/LICENSE is unchanged |
| Tags | 1 |
| Releases | 1 |
| Required status check | `check` and `cla` (GitHub Actions) are required status checks on the active ruleset `protect-main`; required code-owner review (one approving review) was added on 2026-12-06 by owner decision and read back through the public rules API and the settings page; Repository admin is a bypass actor so the single code owner is not locked out of merging (GOVERNANCE.md has the detail) |
| This commit | This report cannot record the CI of its own commit. The correction commit's CI result is recorded after it runs |

A passing CI run and passing fixtures show that the repository checks pass. They are not legal review, legal approval or release authorization, and every gate in [RELEASE-READINESS.md](RELEASE-READINESS.md) stays as recorded there.

The operative license files were not changed by this correction: the diff of the correction commit does not touch LICENSE, rc5/LICENSE, rc4/LICENSE, rc3/LICENSE or versions/rc2/LICENSE.

### Historical record (main 5b201a0, PR #51, superseded by the table above)

Read from the GitHub API (public endpoints) on 2026-12-06 (about 1:00 PM PST), after PR #51.

| Item | Record |
|---|---|
| Main head verified | `5b201a04701f2e920cb7250291e030f88eb84d58` (PR #51), squash merge of PR #51 (https://github.com/segz7448/NSAL/pull/51) |
| CI on main | https://github.com/segz7448/NSAL/actions/runs/47687702973 (push, `5b201a0`, branch `main`, workflow `documentation-check`, created 2026-12-06T18:50:25Z), conclusion **success** |
| CI head SHA | `5b201a04701f2e920cb7250291e030f88eb84d58` |
| CI conclusion | success |
| Required job | `check` (conclusion success) |
| Tests | **437 of 437** validator fixtures passed, run locally on 2026-12-06 |
| Tracked files | 109 |

### Historical record (main 8a2e967, PR #50, superseded by the table above)

Read from the GitHub API (public endpoints) on 2026-12-06 (about 10:35 AM PST), after PR #50 (squash merged 2026-12-06).

| Item | Record |
|---|---|
| Main head verified | `8a2e9676a83d34de6aeae6f9c574c19abf8319e4` (PR #50), squash merge of PR #50 (https://github.com/segz7448/NSAL/pull/50), read from the GitHub API on 2026-12-06 |
| CI on main | https://github.com/segz7448/NSAL/actions/runs/47680763681 (push, `8a2e967`, branch `main`, workflow `documentation-check`, created 2026-12-06T17:42:41Z), conclusion **success** |
| CI head SHA | `8a2e9676a83d34de6aeae6f9c574c19abf8319e4` |
| CI conclusion | success |
| Required job | `check` (conclusion success, read from the jobs API of run 47680763681 on 2026-12-06) |
| Tests | **437 of 437** validator fixtures passed (`bash tests/run-tests.sh`), and `bash tools/nsal-check.sh all .` printed no FAIL, run locally on 2026-12-06 |
| Tracked files | 109 |

### Historical record (main 598bb41, PR #49, superseded by the table above)

Read from the GitHub API (public endpoints) on 2026-12-06 (about 9:25 AM PST), after PR #49 (squash merged 2026-12-06). This is the last externally verified main snapshot. The correction commit that carries this record is a later commit, and this record cannot name its own CI result.

| Item | Record |
|---|---|
| Main head verified | `598bb417372025ddf9135baede3ee5f24ccaf47a` ("NSAL: record required cla check and release note, correct stale RC5 and ruleset wording (#49)"), squash merge of PR #49 (https://github.com/segz7448/NSAL/pull/49), read from the GitHub API on 2026-12-06 |
| CI on main | https://github.com/segz7448/NSAL/actions/runs/47677810320 (push, `598bb41`, branch `main`, workflow `documentation-check`, completed 2026-12-06), conclusion **success** |
| CI head SHA | `598bb417372025ddf9135baede3ee5f24ccaf47a` |
| CI conclusion | success |
| Required job | `check` (conclusion success, read from the jobs API of run 47677810320 on 2026-12-06) |
| Tests | **437 of 437** validator fixtures passed (`bash tests/run-tests.sh`), and `bash tools/nsal-check.sh all .` printed no FAIL, both run locally on the tree of the correction branch that carries this record on 2026-12-06 (a local result, not a CI result) |
| Tracked files | 109 |
| Root LICENSE SHA-256 | `d55d1b8d572e043e8395abaedd43557368bd56ff238f18b7594eda54fff6ac77` (the final NSAL 1.0 text) |
| rc5/LICENSE SHA-256 | `78647f2d9b87b28ec46630f7b294d88c64cd41104d8aca61372ec48b1325b034` |
| rc4/LICENSE SHA-256 | `c155e50fec071c461e0bad1ec68e41ff4b9b581066bc1adb70804cadb35a818c` |
| rc3/LICENSE SHA-256 | `7999a7ee096f6d8dccf39b70b52de7cd8193876ee1e92b7bd16be42e2667a319` |
| RC2 LICENSE SHA-256 | `ba43cca7ace104f517513cb7cd77ed57d159790e2ce4817ca2dde972bb295f39` |
| Root and rc5 | Differ by design: the root `LICENSE` is the final NSAL 1.0 text and `rc5/LICENSE` is the preserved RC5 candidate. rc4/LICENSE is preserved history and differs |
| Root and RC3 | Differ by design: the root is the final NSAL 1.0 text. rc3/LICENSE is preserved unchanged and versions/rc2/LICENSE is unchanged |
| Tags | 1 |
| Releases | 1 |
| Required status check | `check` and `cla` (GitHub Actions) are required status checks on the active ruleset `protect-main`; `check` was read back through the rulesets API and the `cla` addition was read back on the ruleset settings page on 2026-12-06 (GOVERNANCE.md has the detail) |
| This commit | This report cannot record the CI of its own commit. The correction commit's CI result is recorded after it runs |

A passing CI run and passing fixtures show that the repository checks pass. They are not legal review, legal approval or release authorization, and every gate in [RELEASE-READINESS.md](RELEASE-READINESS.md) stays as recorded there.

The operative license files were not changed by this correction: the diff of the correction commit does not touch LICENSE, rc5/LICENSE, rc4/LICENSE, rc3/LICENSE or versions/rc2/LICENSE.

### Historical record (main b20f320, PR #46, superseded by the table above)

Read from the GitHub API (public endpoints) on 2026-12-06 (about 8:15 AM PST), after PR #46 (the master correction round 2, squash merged 2026-12-06). This is the last externally verified main snapshot. The correction commit that carries this record is a later commit, and this report cannot record the CI result of its own commit. That result is recorded in CHANGELOG.md only after GitHub has produced it.

| Item | Record |
|---|---|
| Main head verified | `b20f3209afbff833b51ce39f54c2cc42ef76264a` ("NSAL: master correction round 2 (release status, CLA status, governance record) (#46)"), squash merge of PR #46 (https://github.com/segz7448/NSAL/pull/46), read from the GitHub API on 2026-12-06 |
| CI on main | https://github.com/segz7448/NSAL/actions/runs/47672258178 (push, `b20f320`, branch `main`, workflow `documentation-check`, completed 2026-12-06), conclusion **success** |
| CI head SHA | `b20f3209afbff833b51ce39f54c2cc42ef76264a` |
| CI conclusion | success |
| Required job | `check` (conclusion success, read from the run page of run 47672258178 on 2026-12-06) |
| Tests | **425 of 425** validator fixtures passed (`bash tests/run-tests.sh`), and `bash tools/nsal-check.sh all .` printed no FAIL, both run locally on the tree of the correction branch that carries this record (the same tree as `fcb24ca` plus the changes of this pass) on 2026-12-06 (a local result, not a CI result). The CI job passed on the same tree |
| Tracked files | 106 |
| Root LICENSE SHA-256 | `d55d1b8d572e043e8395abaedd43557368bd56ff238f18b7594eda54fff6ac77` (the final NSAL 1.0 text) |
| rc5/LICENSE SHA-256 | `78647f2d9b87b28ec46630f7b294d88c64cd41104d8aca61372ec48b1325b034` |
| rc4/LICENSE SHA-256 | `c155e50fec071c461e0bad1ec68e41ff4b9b581066bc1adb70804cadb35a818c` |
| rc3/LICENSE SHA-256 | `7999a7ee096f6d8dccf39b70b52de7cd8193876ee1e92b7bd16be42e2667a319` |
| RC2 LICENSE SHA-256 | `ba43cca7ace104f517513cb7cd77ed57d159790e2ce4817ca2dde972bb295f39` |
| Root and rc5 | Differ by design in this pass: the root `LICENSE` is the final NSAL 1.0 text and `rc5/LICENSE` is the preserved RC5 candidate. rc4/LICENSE is preserved history and differs |
| Root and RC3 | Differ by design: the root is the final NSAL 1.0 text. rc3/LICENSE is preserved unchanged and versions/rc2/LICENSE is unchanged |
| Tags | 1 |
| Releases | 1 |
| Required status check | `check` (GitHub Actions) is enabled and verified on the active ruleset `protect-main`, read from the rulesets API |
| This commit | This report cannot record the CI of its own commit. The correction commit's CI result is recorded after it runs |

A passing CI run and passing fixtures show that the repository checks pass. They are not legal review, legal approval or release authorization, and every gate in [RELEASE-READINESS.md](RELEASE-READINESS.md) stays as recorded there.

The operative license files were not changed by this correction: the diff of the correction commit does not touch LICENSE, rc4/LICENSE, rc3/LICENSE or versions/rc2/LICENSE.

### Historical record (main db4c265, PR #18, superseded by the table above)

Read from the GitHub API (public endpoints) and a clean clone of main on 2026-12-05 (about 2:30 AM PST), after PR #18, by the master correction pass. This is the last externally verified main snapshot. The correction commit that carries this record is a later commit, and this report cannot record the CI result of its own commit. That result is recorded in CHANGELOG.md only after GitHub has produced it. Live GitHub state is checked by `NSAL_ONLINE=1 bash tools/nsal-check.sh review3 .`; without it, `tools/nsal-check.sh` checks only formats, uniqueness, internal consistency, local checksums and local Git relationships.

| Item | Record |
|---|---|
| Main head verified | `db4c2650b201402aa8f50ccc86bb7987cbcbfce0` ("NSAL: sync verification record, branch inventory and push status to main 860966c (#18)"), squash merge of PR #18 (https://github.com/segz7448/NSAL/pull/18); GitHub reports the commit signature verified (reason valid, GitHub web-flow signature, not a Nova release key) |
| CI on main | https://github.com/segz7448/NSAL/actions/runs/47489591673 (push, `db4c265`, branch `main`, workflow `documentation-check`, started 2026-12-05T06:34:01Z), conclusion **success** |
| CI head SHA | `db4c2650b201402aa8f50ccc86bb7987cbcbfce0` |
| CI conclusion | success |
| Required job | `check` (conclusion success, read from the jobs API of run 47489591673) |
| Tests | **328 of 328** validator fixtures passed (`bash tests/run-tests.sh`), and `bash tools/nsal-check.sh all .` printed no FAIL, both run locally in a clean clone of `db4c265` on 2026-12-05 |
| Tracked files | 86 |
| Root LICENSE SHA-256 | `c155e50fec071c461e0bad1ec68e41ff4b9b581066bc1adb70804cadb35a818c` |
| rc4/LICENSE SHA-256 | `c155e50fec071c461e0bad1ec68e41ff4b9b581066bc1adb70804cadb35a818c` |
| rc3/LICENSE SHA-256 | `7999a7ee096f6d8dccf39b70b52de7cd8193876ee1e92b7bd16be42e2667a319` |
| RC2 LICENSE SHA-256 | `ba43cca7ace104f517513cb7cd77ed57d159790e2ce4817ca2dde972bb295f39` |
| Root and rc4 equality | Verified: root LICENSE and rc4/LICENSE are byte-identical (RC4) |
| Root and RC3 | Differ by design: the root is RC4 since PR #14. rc3/LICENSE is preserved unchanged and versions/rc2/LICENSE is unchanged |
| Tags | 0 |
| Releases | 0 |
| Required status check | `check` (GitHub Actions) is enabled and verified on the active ruleset `protect-main`, read from the rulesets API |
| This commit | This report cannot record the CI of its own commit. The correction commit's CI result is recorded after it runs |

A passing CI run and passing fixtures show that the repository checks pass. They are not legal review, legal approval or release authorization, and every gate in [RELEASE-READINESS.md](RELEASE-READINESS.md) stays as recorded there.

The operative license files were not changed by this correction: the diff of the correction commit does not touch LICENSE, rc4/LICENSE, rc3/LICENSE or versions/rc2/LICENSE.

### Historical record (main 860966c, earlier pass, superseded by the table above)

Main was `860966c04ca6d244afe0b7cfee41cb641fd3da50` (PR #17), CI run https://github.com/segz7448/NSAL/actions/runs/47486417602 succeeded (workflow `documentation-check`, job `check`), and 328 fixtures passed locally at that time. Its branch inventory omitted the branch of PR #18. Kept as history only.

### Historical record (main 6d22468, earlier pass, superseded by the table above)

Main was `6d224686e11846a32e38a8b3a0a064dc89d04e08` (PR #15), CI run https://github.com/segz7448/NSAL/actions/runs/47430167853 succeeded, and 250 fixtures passed locally at that time. Kept as history only.

### Historical record (main 76ced11, RC4 local pass, superseded by the table above)

Main was `76ced11970668dd78f3c86146a5d35cda97b9e9b` (PR #13), CI run https://github.com/segz7448/NSAL/actions/runs/47416183362 succeeded, and the RC4 pass was then a local change with 250 fixtures passing locally. PR #14 merged it as `17f68ffddf3c1c332a1770ea108927b89326d2f7` (CI run https://github.com/segz7448/NSAL/actions/runs/47429182247, success). Kept as history only.

### Historical record (main 51ed70b, earlier pass, superseded by the table above)

Main was `51ed70b9000c57614e6d6736e81930d8cca33e16` (PR #16), CI run https://github.com/segz7448/NSAL/actions/runs/47435561320 succeeded, and 287 fixtures passed locally at that time. Kept as history only.

### Historical record (main 0ba142b, earlier pass, superseded by the table above)

Main was `0ba142b72df2345b81364ea916a14adc72447e9c` (PR #12), CI run https://github.com/segz7448/NSAL/actions/runs/47409313942 succeeded, and 200 fixtures passed locally at that time. Kept as history only.

### Historical record (main 7f54fc4, earlier pass, superseded by the table above)

Main was `7f54fc4e58a88be6ca4f6fda48c1c00df9432815` (PR #11), CI run https://github.com/segz7448/NSAL/actions/runs/47398317256 succeeded, and 185 fixtures passed locally at that time. Kept as history only.

### Historical record (main ddd2f02, earlier pass, superseded by the table above)

Main was `ddd2f02be4b1f4dace48aefb59f3125194074b4d` (PR #10), CI run https://github.com/segz7448/NSAL/actions/runs/47389812342 succeeded, and 129 fixtures passed locally at that time. Kept as history only.

## Earlier verification record (historical, main b596bcf)

Historical record, kept unchanged as evidence of the state after PR #8. It is not the current state; see "Current verification" above. Facts below were read from the GitHub public API and the repository on 2026-12-04, after the Task 12 pass (PR #8) landed. The follow-up commit that carries this update cannot record its own CI result; that is recorded in CHANGELOG.md after it lands.

| Item | Record |
|---|---|
| Starting commit | `e9c18cb8cf0cefc38bc1e7c7e2886bc83e737e58` |
| Audit commit | `ec9a7900317844f64e06ca9bf8e4d3d3eb450c31` (PR #5) |
| Strict-pass commit | `eca7f901137042e2673769fb38cadc28077b29a0` (PR #6) |
| Branch | `main` |
| Report committed? | Yes. `legal/FINAL-AUDIT-REPORT.md` is tracked on main (created in the audit commit, rewritten in the strict-pass commit). |
| Pushed? | Yes. The remote `main` head was `b596bcf` when checked through the API. |
| Latest workflow run on main | https://github.com/segz7448/NSAL/actions/runs/47379281825 on `b596bcf`, event push, conclusion **success**. |
| Earlier runs | Correction pass `02ef886` (PR #7): https://github.com/segz7448/NSAL/actions/runs/47376148302 (success). Strict pass `eca7f90` (PR #6): https://github.com/segz7448/NSAL/actions/runs/47372452062 (success). Audit commit `ec9a790`: https://github.com/segz7448/NSAL/actions/runs/47367816185 (success). Starting commit: https://github.com/segz7448/NSAL/actions/runs/47336051728 (success). |
| CI steps on the latest run | Set up job, fetch repository, contact and version consistency, repository checks (`nsal-check.sh all`), validator fixtures (`tests/run-tests.sh`) and complete job all concluded success. |
| Tests executed locally | See "Current verification" above; the older 128 test record is historical. |
| Tests executed by CI | The CI steps above succeeded. The number of fixtures that passed inside the CI log was not read, so **no count of tests run by CI is claimed**. Local counts are not CI counts. |
| Operative license changed? | Not at the state this table records (main `b596bcf`). The later owner decision pass changed it; see above. |
| Tag or release? | None. The API listed 0 tags and 0 releases. |

This report does not constitute legal approval or a release.

## What each kind of review does and does not establish (2026-12-05 pass)

| Kind | What it covers | Where recorded | Status |
| --- | --- | --- | --- |
| Technical audit | Scripts, tests, workflow, links, anchors, file inventory, license blob hashes | This report, `tests/run-tests.sh`, `tools/nsal-check.sh all` | PASSED locally; live state VERIFIED at main `db4c265`, not at the local tree |
| Documentation audit | Version labels (RC3 vs RC4), cross-repo matrix, support framework, pending decisions | [AUDIT-1.md](AUDIT-1.md), [AUDIT-2.md](AUDIT-2.md), [CROSS-REPO-MATRIX.md](CROSS-REPO-MATRIX.md) | PASSED locally, see the audits for open points |
| Legal review | Whether a lawyer has reviewed the license text | [LEGAL-REVIEW.md](LEGAL-REVIEW.md): recorded as completed and passed (owner-sourced record, 2026-12-05); the repository did not conduct the review | PASSED as recorded (owner-sourced) |
| External review | Independent review outside this project | Recorded through the owner's statements (attorney Caleb Williams, APEX, [LEGAL-REVIEW.md](LEGAL-REVIEW.md)). Independent verification is recorded as completed (owner-confirmed 2026-12-06, [VERIFICATION-EVIDENCE-REGISTER.md](VERIFICATION-EVIDENCE-REGISTER.md) VER-NSAL-001); this repository does not itself perform independent verification | RECORDED (owner-sourced; independent verification recorded as completed 2026-12-06) |
| Release authorization | Owner approval, signed tag, release | Tag `nsal-1.0` and the GitHub release NSAL 1.0 published 2026-12-05 on owner instruction; unsigned (no signing key, [RISK-REGISTER.md](RISK-REGISTER.md) R10) | PUBLISHED (unsigned) |

A technical or documentation pass is not a legal review and does not authorize a release.

## Answers required by the audit prompt (Part 17) (historical: answers as of the RC3 audit pass, 2026-12-04; the CLA was activated for new submissions on 2026-12-05, see docs/cla-acceptance-process.md)

| Question | Answer |
|---|---|
| Operative RC3 text changed? | **Not in the earlier passes.** The owner decision pass amended it (see the section above). `versions/rc2/LICENSE` is unchanged. |
| Root `LICENSE` and `rc3/LICENSE` byte-identical? | **Yes.** SHA-256 `7999a7ee096f6d8dccf39b70b52de7cd8193876ee1e92b7bd16be42e2667a319` (amended by the owner decision pass; the earlier pass recorded `602cc2ecf25ad1d9c3f36752b030515b04c9f2f3483453a1c6cf63dab1d394bc`). |
| RC2 unchanged? | **Yes.** SHA-256 `ba43cca7ace104f517513cb7cd77ed57d159790e2ce4817ca2dde972bb295f39`. |
| CLA acceptance process implemented? | **No.** A proposal (docs/cla-acceptance-process.md), a record schema, a validator and a maintainer checklist exist and are tested. No method or private storage is chosen, the CLA is a draft and not in force, and counsel has not reviewed it. A contribution without a valid record is an NSAL-only contribution. |
| Release gates blocked? | All twelve (A to L): none passes. See legal/RELEASE-READINESS.md. |
| CI | See "Current verification" above. |

## RC3 findings

At the time of the earlier passes all 13 R3 findings and DD-8, DD-10 were open. The owner decision pass closed them by owner decision (2026-12-04); none is marked resolved with independent evidence. 12 of the 14 RC2 defects are ADDRESSED IN DRAFT, which does not mean legally resolved. Analyses were written for R3-1 (boundary), R3-2 (withdrawal), R3-3 (compatibility template, all pairs NOT ASSESSED), R3-5, R3-6, R3-7, R3-8 and R3-10 (definition options, none added to the text). R3-4 and R3-9 are covered in the boundary analysis and COMMERCIAL-LICENSE.md. Details: legal/DRAFTING-DEFECTS.md.

## Owner decisions

D0 to D16 are decided or declared by the owner as of 2026-12-04. Each has a full record in legal/LEGAL-DECISIONS.md with alternatives and the decision taken.

## External evidence missing (historical: as of the RC3 audit pass, 2026-12-04; superseded, see legal/OWNERSHIP-EVIDENCE.md, legal/VERIFICATION-EVIDENCE-REGISTER.md and legal/RECTIFICATION-REPORT.md for the current status, where ownership, legal review, legal approval and trademark clearance are recorded as COMPLETED)

Independent verification of the legal entity (D1) and ownership evidence (D2; only the owner's declaration exists), trademark clearance (D12; only a preliminary web search exists in legal/TRADEMARK-RESEARCH.md; superseded 2026-12-05: the owner stated clearance has been done, recorded as completed, owner-stated, not independently verified), independent legal review (waived by the owner), CLA private storage and a first record (D6), a second reviewer (none named, D13), a signing key and a backup mirror (none created), the branch-protection bypass list (not visible without sign-in), and reference copies of MIT and Apache (the `references/` folder named in the prompt does not exist; none were added).

## Why the strict pass changed more files

The owner reported recurring errors. This pass re-read the full prompt (Parts 1 to 18), checked each requirement against the repository, and found: (1) the validator did not check that Evaluation periods, "all company use is free" style claims, or copyright years agree across documents (new check `consistency`, four new fixtures); (2) this report did not carry the Part 17 lists; (3) the file inventory header counted only the starting files and omitted this report. All three are fixed.

## Correction pass after the strict pass (owner findings A to F and tasks 1 to 12)

- README: the legal section now names the root `LICENSE` as the canonical RC3 source, `rc3/LICENSE` as a preserved byte-identical copy and `versions/rc2/LICENSE` as history (check `canonical`).
- legal/LEGAL-DECISIONS.md: the D12 row now says preliminary web searches were recorded and official register searches and professional clearance are not completed. Status was later set to DECIDED by owner instruction (2026-12-04); the row still says clearance is not completed (check `statusclaims`). Every D1 to D14 record now has an "Evidence required to close it" line, and D14 has an inventory of repository materials by category. No decision was made.
- legal/FINAL-AUDIT-REPORT.md and legal/FULL-REPOSITORY-AUDIT.md: stale publication and CI wording replaced with the recorded state. The audit now states the current file count separately from the historical heading counts (checks `inventory` and `staleci`).
- legal/TRADEMARK-RESEARCH.md: lists the jurisdictions and databases searched and not searched, with dates, and separates copyright ownership from trademark ownership.
- legal/DRAFTING-DEFECTS.md, legal/LEGAL-REVIEW.md, COMMERCIAL-LICENSE.md: three new license questions recorded as R3-11 (5.4 against 9.1), R3-12 (12.1 against the notice template) and R3-13 (7.1 patent grant and Commercial Agreements). R3 counts updated everywhere. The license text is unchanged. COMMERCIAL-LICENSE.md also gained the adopter steps for a changed contact (R3-9) and a patent permission paragraph.
- .github/workflows/documentation-check.yml: fetches the exact `github.sha` and verifies `HEAD` equals it (check `workflow`). This can only be proven in a real CI run of the pull request.
- tools/cla-record-check.py: states which of three checks ran (completeness, CLA checksum match, acceptance before merge) and what was not verified; new `--mode enforce` requires `--cla` and `--merge-time`; new `--compare` reports duplicate and conflicting records. The CLA process stays a proposal and is not active. (Historical: written 2026-12-04. The CLA was activated for new submissions on 2026-12-05 and `cla` is a required status check on `protect-main` since 2026-12-06.)

## Tests actually run (historical local record at the Task 12 pass, 128 of 128)

Historical local output kept as evidence. It is not the current result; see "Current verification".

```
ok: required legal documents present
ok: links resolve
ok: license files at root: 1
ok: no stale RC2 references in current documents
ok: Nova contact absent from universal text, templates and adopter examples
ok: no broad commercial permission words in ./rc3/LICENSE (a word check, not a legal review)
ok: no broad commercial permission words in ./LICENSE (a word check, not a legal review)
ok: checksum matches for ./versions/rc2/LICENSE (integrity only, not authenticity)
ok: checksum matches for ./LICENSE (integrity only, not authenticity)
ok: checksum matches for ./rc3/LICENSE (integrity only, not authenticity)
ok: pinned checksums match the files and the CHANGELOG
ok: license identity: official name, RC3 status, removed certification wording, no NASL or dual option
ok: no affirmative certification, registry, final-release or legal-approval claims
ok: CLA: draft, not in force, no assignment, relicensing disclosed, record schema complete
ok: registers: 14 DD, 13 R3, D0 to D16, scenario and gate counts agree, R3-13 present
ok: workflow: read-only, no suppressed failures, pinned actions, runs checks and tests
ok: markdown anchors resolve
ok: historical documents labelled; duplicate SECURITY files match
ok: consistency: Evaluation period, no contradictory commercial claims, copyright year and holder
ok: canonical: README names root LICENSE as canonical; rc3/LICENSE is only a copy
ok: staleci: no stale commit, push or CI wording; publication section and run URL present
ok: inventory: every file listed once, none missing or invented, heading and current counts agree (76 files)
ok: statusclaims: D12 states preliminary research only and is DECIDED by owner instruction; D1 to D14 each have closing evidence
ok: license text version: 1.0
ok: version references agree
passed=128 failed=0
```

Also run: root and RC3 `cmp`, `sha256sum` of both and of RC2, PyYAML parse of the workflow, and a run from a clean copy of the tree.

## Files

### Changed (33)
- `.github/CODEOWNERS`
- `.github/workflows/documentation-check.yml`
- `ADOPTION.md`
- `CHANGELOG.md`
- `CLA.md`
- `COMMERCIAL-LICENSE.md`
- `COMPLIANCE-GUIDE.md`
- `CONTRIBUTING.md`
- `FAQ.md`
- `GOVERNANCE.md`
- `NOTICE`
- `PATENT-POLICY.md`
- `README.md`
- `docs/adoption-standard.md`
- `docs/commercial-use-matrix.md`
- `docs/contributor-rights.md`
- `docs/enforcement-model.md`
- `docs/international-considerations.md`
- `docs/legal-architecture.md`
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

### Left unchanged (31)
- `.github/ISSUE_TEMPLATE/bug_report.md`
- `.github/ISSUE_TEMPLATE/documentation_issue.md`
- `.github/ISSUE_TEMPLATE/license_question.md`
- `.github/SECURITY.md`
- `CODE_OF_CONDUCT.md`
- `COPYRIGHT-AND-ATTRIBUTION.md`
- `LICENSE`
- `REDISTRIBUTION-GUIDE.md`
- `SECURITY.md`
- `TRADEMARK-POLICY.md`
- `VERSIONING.md`
- `decisions/0001-keep-rc2-license-text.md`
- `decisions/0002-mit-and-apache-drafting-foundations.md`
- `decisions/0003-rc3-draft-location.md`
- `docs/copyright-ownership.md`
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
