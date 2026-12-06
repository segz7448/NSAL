# Audit 2: second audit, trying to disprove the completion claims (2026-12-05)

Historical record, written before the release. Statements below that no tag or release exists were true when written. Tag `nsal-1.0` and the GitHub release NSAL 1.0 were published later on 2026-12-05.


Method: start from the claims in Audit 1 and try to break each one on a copy of the final tree.

| Attack | Result | Status |
| --- | --- | --- |
| Stale or wrong commit in the verification record | Replaced the recorded SHA with zeros: `all` failed ("recorded CI run does not name the recorded commit") | VERIFIED, caught |
| RC3 shown as current | Changed D14 to say RC3 operative: `review3` failed | VERIFIED, caught |
| Branch row removed | Deleted one inventory row: failed ("states 16 branches but lists 15") | VERIFIED, caught |
| Workflow `actions: read` removed | `all` failed; `review3` alone does not test the workflow, `all` does | VERIFIED, caught by `all` |
| Operative license edited | One byte appended to `LICENSE`: checksum mismatch | VERIFIED, caught |
| Tests that do not run | 372 PASS lines are printed by the runner; fixtures add the failing cases above | PASSED |
| CI silently offline | Workflow now sets NSAL_ONLINE and asserts the live-verified line in its log; a fixture removes each part | PASSED |
| Stale SHA or run text elsewhere | Grep for `860966c` finds only labelled historical records; old RC3 wording absent | VERIFIED |
| Claim that a signature or key exists | `review3` rejects such wording; the procedure is marked not executed | VERIFIED |
| Tested on the live remote | The workflow change has not run on GitHub; it only runs after a push | NOT STARTED |
| Trademark pages | Two external pages did not answer here | PARTIAL |

Weaknesses found: `review3` prints an older label ("D14 RC2 versus RC3") in its ok line, which is cosmetic. The clean-copy test has no Git history, so history checks were skipped. No finding changes the conclusion in the final report.

## Second pass: final directive (2026-12-05)

Method: copy the final tree into a fresh repository, then break it on purpose. Each row is a real command result.

| Attack | Result | Status |
|---|---|---|
| Remove LICENSE | `FAIL: missing required file LICENSE` | VERIFIED, caught |
| Empty LICENSE | `FAIL: ./LICENSE has no commercial agreement requirement` (and checksum) | VERIFIED, caught |
| Wrong version text in LICENSE | `FAIL: checksum mismatch for ./LICENSE` | VERIFIED, caught |
| One word changed in LICENSE | `FAIL: checksum mismatch for ./LICENSE` | VERIFIED, caught |
| Wrong pinned checksum | `FAIL: pinned checksum mismatch for LICENSE` | VERIFIED, caught |
| Broken relative link | `FAIL: ./legal/RELEASE-READINESS.md: broken link ../docs/nope-missing.md` | VERIFIED, caught |
| Missing asset | `FAIL: audit inventory lists a path that does not exist: assets/nova-inc-logo.svg` | VERIFIED, caught |
| Fabricated record SHA | `FAIL: the recorded CI run on main does not name the recorded commit 1111111` | VERIFIED, caught |
| Failed CI recorded | `FAIL: the recorded CI conclusion is not success: 'failure'` | VERIFIED, caught |
| Wrong run id in CHANGELOG | `FAIL: the CHANGELOG synchronization entry does not record CI run 47512890392` | VERIFIED, caught |
| False ownership statement ("Nova owns every project that adopts NSAL") appended to README | **Not caught** by `all` before this pass: exit 0 | FAILED, then fixed: new check in `consistency` plus two fixtures; the same sentence now fails, the negated sentence passes |
| Missing copyright notice, missing attribution, invalid CLA record, invalid contribution record, incorrect repository or branch, mismatched website download | Covered by existing fixtures in `tests/run-tests.sh` (notice, support, cla, branch inventory, online record fixtures); not repeated by hand here | PASSED as fixtures |
| Website invalid response, mismatched downloadable file | No fixture fetches the live website; the check was done by hand (RELEASE-READINESS.md) and is not part of CI | PARTIAL |

Weakness found and not fixed: the website check is manual. CI does not fetch https://license.novamail.store, so a later site change would not fail CI.

## Third pass: RC5 preparation (2026-12-05, local, not pushed)

Second reading of the RC5 tree. `bash tools/nsal-check.sh all .` prints no FAIL. Gate L is recorded PASS from the owner's statement of the attorney review. Gates E and I stay FAIL. Gates C, F, H, J and K stay PARTIAL. RC5 is a release candidate, not promoted to final, no tag or release exists, and no website deployment of RC5 has been made or verified. Checksums were created after the content was frozen. See [RC5-REMOVAL-EVIDENCE.md](RC5-REMOVAL-EVIDENCE.md) and [RC5-BLOCKED-SOURCE-MATERIAL.md](RC5-BLOCKED-SOURCE-MATERIAL.md).
