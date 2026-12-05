# Audit 2: second audit, trying to disprove the completion claims (2026-12-05)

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
