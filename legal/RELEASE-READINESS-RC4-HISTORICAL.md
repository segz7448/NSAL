> **Historical record (RC4 era, 2026-12-05).** Preserved unchanged below this note for history. It predates the recorded attorney review milestone and the RC5 candidate. The current record is [RELEASE-READINESS.md](RELEASE-READINESS.md).

# Release readiness assessment (gates A to L)

Originally assessed 2026-12-04 by the audit pass on the RC3 text (starting commit `e9c18cb8cf0cefc38bc1e7c7e2886bc83e737e58`, kept as history). The root LICENSE then advanced to RC4 (PR #14, decision D16). Reassessed 2026-12-05 against the RC4 candidate (root `LICENSE` and `rc4/LICENSE`, SHA-256 `c155e50fec071c461e0bad1ec68e41ff4b9b581066bc1adb70804cadb35a818c`, main `db4c265`). RC4 differs from RC3 only in the header, 4.1(b), 9.1, 11.1 and new 11.4 to 11.6, so each gate result below carries over unchanged; no gate was re-opened or closed by that change. A failed gate stays failed. **NSAL 1.0 is not ready for release.** No tag or release exists and none may be created without the owner's explicit authorization. No gate is marked passed, because every gate still needs evidence that does not exist (independent legal review, ownership evidence, trademark clearance, signing, a tested website and publication step). The owner decisions D0 to D16 are all recorded as decided or declared on 2026-12-04, DD-8 and DD-10 are decided by the owner, and R3-1 to R3-13 are closed by owner decision with counsel review waived. Those are owner decisions, not legal findings, and they do not open any gate by themselves.

| Gate | Requirement | Result | Evidence | Remaining action | Responsible role | Blocking dependency | Verified |
|---|---|---|---|---|---|---|---|
| A | Legal architecture coherent and documented | FAIL | RC3 text and docs/legal-architecture.md exist; registers reconciled and checked by script (14 DD, 13 R3). DD-8 and DD-10 are decided by the owner; 12 RC2 defects are addressed in draft; all 13 R3 findings are closed by owner decision (counsel review waived). None is confirmed by counsel | Independent legal review of the decided text; no owner decision is outstanding | Counsel | Gate L | 2026-12-04 internal |
| B | Commercial and noncommercial boundaries precise | PARTIAL | Matrix (36 rows incl. 34b); boundary analysis written. Rows 11, 29, 32, 33, 34b decided by the owner 2026-12-04 (R3-4, R3-6, R3-8, R3-10, D8, D9); counsel has not reviewed the wording | Counsel review of the decided wording (waived by the owner, not done) | Counsel | none from the owner | 2026-12-04 internal |
| C | Copyright ownership for adopters and contributors | PARTIAL | Section 5 split by owner (docs/copyright-ownership.md); OWNERSHIP-EVIDENCE register built; R3-5 closed by owner decision; Nova Inc. is the owner-declared owner and only name claimant (D1, D2), not independently verified; no address, registration number or ownership evidence is established | Supply ownership evidence if independent verification is wanted | Owner, counsel | Ownership evidence (OWNERSHIP-EVIDENCE.md) | 2026-12-04 internal |
| D | Redistribution rights and restrictions consistent | FAIL | DD-5 addressed in draft (2.2, 4); analysis in INTEROPERABILITY-AND-REDISTRIBUTION.md; compatibility pairs all NOT ASSESSED by owner decision (R3-3 closed); R3-7 closed by owner decision (2.2 stands) | Independent legal review of the redistribution text and any compatibility claim an adopter wants | Counsel | Gate L | 2026-12-04 internal |
| E | Contributor protection transparent and auditable | FAIL | CLA draft, not in force. Acceptance process, schema, validator and checklist are drafted and tested but not active. D6 and D7 decided by the owner (process adopted, private storage, grant kept as drafted); the process is not active and no acceptance record exists. R3-2 closed by owner decision (6.1 amended) | Run the process for the first contribution; counsel review of the CLA (waived, not done) | Owner, counsel | First valid record; legal review | 2026-12-04 internal |
| F | Patent and trademark boundaries defined and reviewed | FAIL | Defined in writing, not reviewed. Marks not cleared. Preliminary web search only (TRADEMARK-RESEARCH.md) | Formal trademark clearance and counsel review of D10 (D10 and D12 decided by the owner; review and clearance not done) | Counsel | Trademark clearance; legal review | 2026-12-04 internal |
| G | Termination and liability consistent and reviewed | FAIL | Drafted; not reviewed (DD-12 addressed in draft) | Counsel review | Counsel | Gate L | 2026-12-04 internal |
| H | Repository security controls implemented and verified | PARTIAL | Rulesets protect-main and protect-release-tags verified through the public rulesets API on 2026-12-04 (both active). The required status check `check` (GitHub Actions) is enabled and verified on protect-main; the pull request requirement, linear history, no force pushes and no deletion are also in the ruleset. `protect-release-tags` has the rules update, deletion and non-fast-forward only: it protects existing tags and does not restrict tag creation. Re-read live on 2026-12-05 (main `db4c265`): 0 tags, 0 releases, 0 open pull requests, 18 merged pull requests, 16 branches (GOVERNANCE.md), commit signature of main reported verified by GitHub (web-flow signature, not a Nova key). Not enabled: required approving reviews (count 0), code owner review, a second reviewer. Absent: release signing key, signed release, backup mirror. Unverified: the bypass-list state (the public API does not show it) | Owner chooses to enforce approving reviews and code owner review, names a second reviewer, supplies a signing key and a backup mirror, and checks the bypass list (D13 names the owner as maintainer; no second reviewer) | Owner | Repository settings; signing key | 2026-12-04 rulesets read through the public API in the correction pass; other items from earlier signed-in check |
| I | Release can be independently authenticated | FAIL | No tag, no signature, no release. Checksums pinned in legal/CHECKSUMS.txt and CHANGELOG for integrity only | Choose signing method, create key, sign, test verification | Owner, release approver | Owner key supply | 2026-12-04 internal |
| J | Independent developers can adopt without Nova taking ownership | PARTIAL | Universal text names no Licensor; fixtures test adoption without Nova's contact; D14 decided by the owner (every repository file is covered by NSAL 1.0 RC3) | Outside reader test | Owner | none from the owner | 2026-12-04 internal |
| K | Documentation understandable and consistent | PARTIAL | Cross-checked by tools/nsal-check.sh and tests/run-tests.sh (links, anchors, versions, registers, claims); not read by an outside reader | Outside reader review | Owner | none technical | 2026-12-04 internal |
| L | Qualified external legal review obtained | FAIL | Not obtained | Commission independent review | Owner | Budget and counsel selection | 2026-12-04 internal |

## Current position by gate

| Gate | Current position |
|---|---|
| A: Legal architecture | Owner decisions recorded; legal review not performed |
| B: Commercial boundary | Owner policy decisions recorded; not independently legally reviewed |
| C: Ownership | Owner declaration exists; independent evidence absent |
| D: Redistribution | R3-7 decided; compatibility pairs remain NOT ASSESSED |
| E: Contributors | D6 and D7 decided; CLA process still inactive |
| F: Patent and trademark | Owner decisions recorded; trademark clearance not performed |
| G: Termination and liability | Drafted; not legally reviewed |
| H: Security | Main and release-tag rulesets exist; the required `check` status check is enabled and verified. Required approving reviews, code-owner review, a second reviewer, release signing and a backup mirror remain absent, and the bypass-list state is unverified |
| I: Authentication | No signing key or signed release |
| J: Adoption and repository licensing | D14 decided; independent reader verification remains outstanding |
| K: Documentation | Checked by script; no outside reader review |
| L: Legal review | Waived by owner, not performed |

## Review levels (separate; a lower level never stands in for a higher one)

| Level | Status |
|---|---|
| 1. Internal drafting review | Done in this pass and earlier passes (AI-assisted, not legal advice) |
| 2. Technical repository review | Done by script and public API reads. A passing script is not legal review |
| 3. Operational process implementation | CLA process drafted, not active; release signing and backup not implemented |
| 4. Owner decisions | Done: D0 to D16 decided or declared by the owner on 2026-12-04 (D1 and D2 are declarations, not independently verified); DD-8 and DD-10 decided; R3-1 to R3-13 closed by owner decision |
| 5. Ownership evidence | Not supplied |
| 6. Trademark clearance | Not done; preliminary search only |
| 7. Independent legal review | Not done |
| 8. Formal legal approval | Not done |
| 9. Release authentication | Not possible yet (no key, no signature) |
| 10. Official publication | Not done, not authorized |

A checksum does not establish authenticity. A written CLA is not an operational acceptance process. A complete legal document does not establish ownership. A successful workflow does not authorize a release.

Gate summary for the RC4 candidate (carried over from the RC3 assessment, see the first paragraph): 0 PASS, 5 PARTIAL (B, C, H, J, K), 7 FAIL (A, D, E, F, G, I, L). NSAL 1.0 is not ready for release. No tag or release exists.

## Outstanding matters rechecked (2026-12-04, main `51ed70b`)

Each item below was checked against this repository and, where stated, the public GitHub API. A state stays as recorded: a better document does not close a gate, and the support framework ([SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md](SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md)) does not bypass any of them.

| Matter | Current state | Evidence |
|---|---|---|
| Ownership evidence | Not supplied. Nova Inc. is owner-declared only | [OWNERSHIP-EVIDENCE.md](OWNERSHIP-EVIDENCE.md); D1, D2 |
| Trademark clearance | Not done. Preliminary search only. The logo is an owner-declared, unregistered mark | [TRADEMARK-RESEARCH.md](TRADEMARK-RESEARCH.md); D12 |
| Independent legal review | Not done | Gate L; [LEGAL-REVIEW.md](LEGAL-REVIEW.md) |
| Owner counsel waiver | Recorded for the owner's own decisions on 2026-12-04. It is not independent legal review and is not described as one | [LEGAL-DECISIONS.md](LEGAL-DECISIONS.md) |
| CLA | Draft, not in force. No acceptance record exists. Not waived | [CLA.md](../CLA.md); [cla-acceptance-process.md](../docs/cla-acceptance-process.md) |
| Signing key and signed release | None exists. None created | Gate I; 0 tags and 0 releases read from the API |
| Backup mirror | None exists | Gate H; [GOVERNANCE.md](../GOVERNANCE.md) |
| Outside reader review | Not done | Gates J and K |
| Publication | Not done, not authorized | Release checklist gate 10 |
| Release authorization | Not given | [release-checklist.md](../templates/release-checklist.md) |
| Scenario cases | 10 of 56 scenarios are not clear or only partly clear (the earlier audit counted 9 of 52, before RC4 added rows 53 to 56) | [SCENARIOS-RC3.md](SCENARIOS-RC3.md) |
| Commercial Agreement | A draft template. Not signed, not independently reviewed, not approved | [commercial-agreement.txt](../templates/commercial-agreement.txt) |
| Lawyer requests for documents | Procedure documented in 7 steps using routes the repository already has (public License question issue, the README contact for Nova-owned projects, private vulnerability reporting). No response time or outcome is promised | [SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md](SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md) Section 10 |

## Why release is still blocked

Owner decisions are no longer the blocker. The blockers are:

1. Ownership evidence is not supplied. Nova Inc. is owner-declared and not independently verified; no address, registration number or ownership evidence exists.
2. Trademark clearance is not done (preliminary search only).
3. No independent legal review exists. Counsel review was waived by the owner, which does not make it done.
4. No signing key, signature or authenticated release exists.
5. The CLA process is adopted but not active, and no record exists.
6. Repository controls are only partly enforced (the `check` status check is required on main; no required reviews, no second reviewer, no backup mirror).
7. No outside reader review. The website exists and was verified on 2026-12-05 (record below); no release or tag has been published.
8. Owner approval of publication (release checklist gate 10) is not given.

## Reassessment on 2026-12-05 (master correction pass): exact deliverables, evidence and owners

Candidate: NSAL 1.0 RC4 (root `LICENSE` = `rc4/LICENSE`). Status words follow the master prompt: VERIFIED, PASSED, PARTIAL, BLOCKED, FAILED, NOT STARTED, NOT APPLICABLE. The table above keeps its own labels (FAIL means FAILED here). No gate is PASSED. Every status below has a reason and an evidence reference. This table starts each row with the word Gate so that the gate-count check reads only the table above.

| Gate | Status | Exact deliverable | Evidence that exists | Evidence still needed | Owner |
|---|---|---|---|---|---|
| Gate A: legal architecture | BLOCKED | Counsel's written opinion on the architecture of the RC4 text | [legal-architecture.md](../docs/legal-architecture.md), registers DD-1 to DD-14 and R3-1 to R3-13 closed by owner decision | Independent legal review (Gate L) | Counsel, commissioned by the owner |
| Gate B: commercial boundaries | PARTIAL | Counsel review of Sections 1.10, 3, 4.4 and the matrix | [commercial-use-matrix.md](../docs/commercial-use-matrix.md), [COMMERCIAL-BOUNDARY-ANALYSIS.md](COMMERCIAL-BOUNDARY-ANALYSIS.md), owner decisions | Counsel review (waived by the owner, not done) | Counsel |
| Gate C: copyright ownership | PARTIAL | Documents showing Nova Inc.'s authority to publish and license | [OWNERSHIP-EVIDENCE.md](OWNERSHIP-EVIDENCE.md): owner declaration only (D1, D2) | Entity details and ownership documents (Decision 5 in [OWNER-DECISIONS-PENDING.md](OWNER-DECISIONS-PENDING.md)) | Owner |
| Gate D: redistribution and compatibility | BLOCKED | Counsel review of Section 2.2 and 4; compatibility assessments an adopter needs | [INTEROPERABILITY-AND-REDISTRIBUTION.md](INTEROPERABILITY-AND-REDISTRIBUTION.md); all compatibility pairs NOT ASSESSED by owner decision | Gate L | Counsel |
| Gate E: contributor protection | BLOCKED | An owner decision on the CLA (Decision 3), then, if activated, a running acceptance process with a first valid record | [CLA.md](../CLA.md) draft, [cla-acceptance-process.md](../docs/cla-acceptance-process.md), schema, [cla-record-check.py](../tools/cla-record-check.py): drafted and tested, not active, no acceptance record exists | Decision 3; legal review of the CLA; a real record | Owner, counsel |
| Gate F: patent and trademark | BLOCKED | Official register searches and counsel clearance | [TRADEMARK-RESEARCH.md](TRADEMARK-RESEARCH.md): preliminary web search only; D10 and D12 decided by the owner at the owner's risk | Trademark clearance (Decision 6) and counsel review | Owner, counsel |
| Gate G: termination and liability | BLOCKED | Counsel review of Sections 9 and 10 | Drafted, not reviewed | Gate L | Counsel |
| Gate H: repository security | PARTIAL | Enforced review, a second reviewer or an owner-accepted single-maintainer position, tag creation control (rule added 2026-12-05, see GOVERNANCE.md), signing key, backup mirror | Rulesets read live 2026-12-05: `protect-main` (pull request, linear history, required check `check`, no force push, no deletion, review count 0, code owner review off, stale approvals not dismissed) and `protect-release-tags` (creation, update, deletion, non-fast-forward since 2026-12-05 17:02 UTC; bypass list empty; enforcement not tested by creating a tag) | Owner's choices on approvals and tag creation; bypass list (not visible without sign-in); key; mirror | Owner |
| Gate I: release authentication | PARTIAL | Executed signed tag or signed release plus verified checksums | Procedure written in [release-integrity.md](../docs/release-integrity.md) (2026-12-05); no key, no signature, no tag, no release | A signing key the owner creates and holds, then a signed release | Owner, release approver |
| Gate J: independent adoption | PARTIAL | An outside reader adopts NSAL from the documents alone | Fixtures test adoption; D14 decided; [examples/fork-and-attribution](../examples/fork-and-attribution/README.md) added | The outside reader test | Owner |
| Gate K: documentation | PARTIAL | Outside reader review of the documents | Script checks (links, anchors, versions, registers); two internal audits ([AUDIT-1.md](AUDIT-1.md), [AUDIT-2.md](AUDIT-2.md)) | Outside reader review | Owner |
| Gate L: external legal review | BLOCKED | Counsel's written review of the final operative text | None | Decision 4 and a counsel engagement | Owner |

An owner waiver of counsel review is not independent legal review and is never counted as one.

### Recheck of release prerequisites on 2026-12-05 (main `db4c265`)

| Prerequisite | State | Evidence |
|---|---|---|
| Correct RC4 candidate | Verified: root `LICENSE` and `rc4/LICENSE` byte-identical (both SHA-256 `71b306e1...28cf` at the time; the value changed on 2026-12-05, see CHANGELOG); RC3 and RC2 preserved | `cmp`, `sha256sum`, git blob ids `a98b010` (root and rc4), `c499066` (rc3), `5434eef` (rc2) |
| Current legal decisions | D0 to D16 decided or declared; D14 corrected to name RC4 as operative; Decisions 1 to 8 of this pass are pending | [LEGAL-DECISIONS.md](LEGAL-DECISIONS.md), [OWNER-DECISIONS-PENDING.md](OWNER-DECISIONS-PENDING.md) |
| Ownership evidence | Not supplied | Gate C |
| Trademark clearance | Not done | Gate F |
| Contributor agreement decision | Pending (Decision 3); CLA not active | Gate E |
| Independent adoption review | Not done | Gate J |
| Qualified legal review | Not done | Gate L |
| Release signing key, signed tag or release | None exist | Gate I |
| Backup mirror | None exists | Gate H |
| Archive and checksums | Checksums pinned for integrity ([CHECKSUMS.txt](CHECKSUMS.txt)); no release archive exists | Gate I |
| Tag creation authorization, release authorization | Not given | [release-checklist.md](../templates/release-checklist.md) |
| Website and canonical distribution | Owner designated https://license.novamail.store on 2026-12-05 (owner message phonemsg-01M93JAA0Z0VWQG6S3PPG1MFP6). Verified 2026-12-05, see the website verification record below: DNS, HTTPS, certificate, status codes, and the NSAL text byte-identical to LICENSE. No release archive or signed release exists; the page offers the candidate text only | Decision 7 (answered), Gate I |

## Website verification record (2026-12-05)

Subject: https://license.novamail.store, designated the official licensing website by the owner on 2026-12-05 (owner declaration, not independent verification). Performed by the engineering agent from a sandbox with `curl`, `openssl`, `dig` and a browser at about 9:01 AM PST. Status words follow the master prompt.

| Check | Observed result | Status |
|---|---|---|
| DNS | Resolves to Cloudflare addresses (104.21.31.164, 172.67.178.72, plus IPv6) | VERIFIED |
| HTTPS and certificate | TLS certificate for `novamail.store` with subject alternative names `novamail.store`, `license.novamail.store`, `*.license.novamail.store`; issuer Google Trust Services (WE1); valid 2026-12-05 to 2027-03-05 | VERIFIED |
| HTTP | `http://license.novamail.store/` answers 200 and does not redirect to HTTPS (observed `HTTP/1.1 200 OK`) | PARTIAL: not a security failure for static text, but no forced HTTPS |
| Pages | `/`, `/nsal/`, `/nasl/`, `/verify.json`, `/sitemap.xml` return 200; `/nope` returns a 404 page | VERIFIED |
| NSAL text | `/nsal/LICENSE.txt` is byte-identical to repository `LICENSE` and `rc4/LICENSE` (`cmp` identical; SHA-256 `c155e50fec071c461e0bad1ec68e41ff4b9b581066bc1adb70804cadb35a818c`) | VERIFIED |
| Version label | The NSAL page states "Version 1.0 RC4 (candidate)", status "Release Candidate, pending legal review", commit 12418e246963 | VERIFIED |
| Banner and claims | Home and NSAL pages state: not legally reviewed, no certification or registry claims, no legal approval from automated checks; NSAL described as source-available and requiring a written agreement for commercial use; NASL as the permissive license; contact `osh@novamail.store` only for Nova-owned projects | VERIFIED by reading the page text |
| `verify.json` | Lists NSAL commit `12418e24696305d7f55063a4fa8589e508eea32c` and SHA-256 equal to the value above | VERIFIED |
| Desktop and phone rendering | Not repeated by this agent in this record; the site builder reported screenshots to the owner's assistant | NOT STARTED here |
| Release archive | None exists | NOT APPLICABLE until a release is authorized |

Limits: this is a technical check of one moment. It does not show who controls the Cloudflare account, and it is not legal review.
