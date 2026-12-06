# Audit 1: first self audit of the master correction pass (2026-12-05)

Historical record, written before the release. Statements below that no tag or release exists were true when written. Tag `nsal-1.0` and the GitHub release NSAL 1.0 were published later on 2026-12-05.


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

## Second pass: final directive (2026-12-05, about 9:00 to 9:10 AM PST)

Scope: NSAL at main `12418e24696305d7f55063a4fa8589e508eea32c` (PR #19, CI run 47512890391, job `check`, success) plus the local changes of this pass. Same method as above. Self audit, not a legal review.

| Check | Evidence | Status |
|---|---|---|
| Live main and CI | Commit 12418e2 on main, run 47512890391 success; PR #19 merged 2026-12-05T11:08:02Z | VERIFIED |
| License files | Root LICENSE and rc4/LICENSE SHA-256 `71b306e1...b328cf`; rc3 `a372979b...`; rc2 `811b9ccb...` (values at the time of this pass; later changed by owner directive, see CHANGELOG) | VERIFIED |
| Live rulesets | `protect-main` active, rules unchanged; `protect-release-tags` now has creation, update, deletion, non-fast-forward (rulesets API, updated 2026-12-05T17:02:26Z); bypass list empty | VERIFIED |
| Other live settings | Secret protection and push protection on, private vulnerability reporting on, dependency graph and Dependabot alerts on, workflow token read-only, no code scanning, no required reviews or code owner review (settings pages, signed in as the owner) | VERIFIED |
| Tag creation rule enforced | Not tested by creating a tag; read from configuration only | PARTIAL |
| Website | DNS, TLS, 200 pages, NSAL text byte-identical to LICENSE; see RELEASE-READINESS.md | VERIFIED; plain HTTP is not redirected: PARTIAL |
| Section 12 of the directive | The NSAL LICENSE has Sections 1 to 11; there is no Section 12 in the actual text, so none was checked | NOT APPLICABLE |
| C4 commercial contact | `osh@novamail.store` appears for Nova-owned projects in COMMERCIAL-LICENSE.md, README.md, FAQ.md and examples; the adopter templates carry no Nova contact on purpose (contact-scope check) | VERIFIED |
| Tests | `tests/run-tests.sh` passed=374 failed=0; `tools/nsal-check.sh all .` no FAIL | PASSED |
| Online verifier | `NSAL_ONLINE=1 bash tools/nsal-check.sh review3 .` against the live API: ok (record 12418e2) | PASSED |

## Third pass: RC5 preparation (2026-12-05, local, not pushed)

Independent adversarial checks run on the RC5 tree, based on main `72ab383`:

- License diff against main: only the version line and the status paragraph changed in `LICENSE`. No operative section changed, no restriction weakened. `rc5/LICENSE` is byte-identical to `LICENSE`. `rc4/LICENSE`, `rc3/LICENSE` and `versions/rc2/LICENSE` are byte-unchanged.
- Removed certification wording: a case-insensitive search of the whole tree returns no match; see [RC5-REMOVAL-EVIDENCE.md](RC5-REMOVAL-EVIDENCE.md). The `obsolete` and `identity` checks fail on any match anywhere.
- Contributor and sharing wording: a search for "10%", "pool", "percent" and "royalty" finds only the existing royalty-free license grants. No pool, cap, expiry, formula or definition was written. The items are recorded as blocked in [RC5-BLOCKED-SOURCE-MATERIAL.md](RC5-BLOCKED-SOURCE-MATERIAL.md).
- NASL and NSAL separation: `identity` rejects NASL identity and any MIT OR Apache option in the NSAL license files. The repositories were not merged.
- Legal review: recorded as a completed milestone based on the project's stated legal history. This audit did not conduct a legal review.
- Mutation tests: `bash tests/run-tests.sh` passes 376 of 376 fixtures. New fixtures cover RC5 identity, removed certification wording in any file, a pending-legal-review claim, an rc5 checksum mismatch and root versus rc5 differences.
