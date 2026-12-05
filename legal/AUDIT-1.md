# Audit 1: first self audit of the master correction pass (2026-12-05)

Scope: the NSAL repository, local tree based on main `db4c2650b201402aa8f50ccc86bb7987cbcbfce0`. Nothing committed or pushed. This is a self audit, not a legal review. Statuses use the prompt's words.

| Check | Evidence | Status |
| --- | --- | --- |
| Operative licenses unchanged | `git hash-object` gives a98b010 (`LICENSE`, `rc4/LICENSE`), c499066 (`rc3/LICENSE`), 5434eef (`versions/rc2/LICENSE`); `git diff` on the four files is empty | VERIFIED |
| No tag, release, ruleset change | None made; 0 tags, 0 releases on the live repository | VERIFIED |
| Live baseline | Run 47489591673, workflow `documentation-check`, job `check`, success, on `db4c265`, read through the GitHub API | VERIFIED |
| `tools/nsal-check.sh all .` | All checks print `ok`, exit 0 | PASSED |
| `tests/run-tests.sh` | passed=372 failed=0 | PASSED |
| Link and anchor check | `links` and `anchors` ok; 7 of 9 external URLs sampled returned 200; the two trademark-search pages did not answer from this environment | PARTIAL |
| D14 and RC3/RC4 labels | D14 says RC4 operative; RC3-era documents carry a version note | VERIFIED |
| Branch inventory | 18 branches in GOVERNANCE (16 when audited locally; PR #19 added two, see GOVERNANCE), structure checked by the verifier, compared with the live list online | VERIFIED |
| Support framework, examples, pending decisions | Present, 14 sections kept, checked by `support` and `review3` | PASSED |
| Cross-repo matrix | `legal/CROSS-REPO-MATRIX.md`, NASL read only | PARTIAL, NASL side owned by another agent |
| Clean-copy test | Snapshot of the final tree in a new repository: `all` exit 0, tests 372/372, online `review3` ok. The snapshot has no history, so Git relationship checks were skipped | PASSED with that limit |
| Part 13 final GitHub verification | Needs a merge; no push is approved | NOT STARTED |
| Legal review, external review, release | None exist | NOT STARTED |

Open for the owner: Decisions 1 to 8 in [OWNER-DECISIONS-PENDING.md](OWNER-DECISIONS-PENDING.md).
