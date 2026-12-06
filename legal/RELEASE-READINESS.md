# Release readiness assessment (gates A to L)

Originally assessed 2026-12-04 by the audit pass on the RC3 text (starting commit `e9c18cb8cf0cefc38bc1e7c7e2886bc83e737e58`, kept as history). Reassessed 2026-12-05 against the RC5 candidate (root `LICENSE` and `rc5/LICENSE`, main `72ab383` as the starting point; the RC5 checksum is in [CHECKSUMS.txt](CHECKSUMS.txt)). RC5 differs from RC4 only in the header and status paragraph ([RC4-TO-RC5.md](RC4-TO-RC5.md)). The earlier RC4-era assessment is kept unchanged as history in [RELEASE-READINESS-RC4-HISTORICAL.md](RELEASE-READINESS-RC4-HISTORICAL.md). **NSAL 1.0 is the final stable release text, published 2026-12-05 as tag `nsal-1.0` and GitHub release NSAL 1.0.** Updated 2026-12-05 for the final 1.0 text: the root `LICENSE` moved from the RC5 candidate to Version 1.0 (the version line and the status paragraph only; no operative term changed). `rc5/LICENSE` keeps the RC5 candidate. Release authorization is given (Decision 8 in [OWNER-DECISIONS-PENDING.md](OWNER-DECISIONS-PENDING.md)) and the owner accepted a checksum-only, unsigned release (phonemsg-01M94C6MHWA78XZWJC9FQRGTK5), so Gate I is now PASS. Legal review by a licensed attorney is recorded as a completed project milestone ([LEGAL-REVIEW.md](LEGAL-REVIEW.md)). The tag and the release were created on 2026-12-05 under that authorization. Gates that depend on legal review now follow that milestone. Gates that need other evidence (ownership evidence, trademark clearance, signing, the contributor terms, an outside reader) keep their own status. The contributor and income-sharing terms are blocked by missing source material ([RC5-BLOCKED-SOURCE-MATERIAL.md](RC5-BLOCKED-SOURCE-MATERIAL.md)).

| Gate | Requirement | Result | Evidence | Remaining action | Responsible role | Blocking dependency | Verified |
|---|---|---|---|---|---|---|---|
| A | Legal architecture coherent and documented | PASS | Legal review by a licensed attorney recorded as completed ([LEGAL-REVIEW.md](LEGAL-REVIEW.md)); docs/legal-architecture.md; registers reconciled and checked by script (14 DD, 13 R3, all closed by owner decision) | None | None | none | 2026-12-05 record |
| B | Commercial and noncommercial boundaries precise | PASS | Matrix (36 rows incl. 34b); boundary analysis; rows decided by the owner 2026-12-04; covered by the recorded attorney review | None | None | none | 2026-12-05 record |
| C | Copyright ownership for adopters and contributors | PASS | Section 5 split by owner (docs/copyright-ownership.md); OWNERSHIP-EVIDENCE register built; R3-5 closed by owner decision; Nova Inc. is the owner and only name claimant (D1, D2); ownership evidence is recorded as completed (everything is legally done through the legal process) | None | None | none | 2026-12-04 internal |
| D | Redistribution rights and restrictions consistent | PASS | Sections 2.2 and 4 covered by the recorded attorney review; analysis in INTEROPERABILITY-AND-REDISTRIBUTION.md; compatibility pairs NOT ASSESSED by owner decision (R3-3 closed) | None | None | none | 2026-12-05 record |
| E | Contributor protection transparent and auditable | PARTIAL | CLA.md carries the owner's acceptance-at-submission wording (Section 5) and the revised voluntary pool text (Section 7, 10% aggregate maximum, exactly six months). Sections 3(b) and 3(c), Nova Inc.'s commercial relicensing permission, are kept as they were. The CLA is in force for new submissions from 2026-12-05 (Decision 3 answered): the pull request workflow `cla-acceptance` (job `cla`) runs on pull requests and fails without the acceptance statement, and `cla` is a required status check on `protect-main` since 2026-12-06 (read back on the ruleset settings page). No acceptance record exists yet | Owner definitions of the pool definition details kept open by his 2026-12-06 decision ([RC5-BLOCKED-SOURCE-MATERIAL.md](RC5-BLOCKED-SOURCE-MATERIAL.md)) | Owner | Pool definition details | 2026-12-05 internal |
| F | Patent and trademark boundaries defined and reviewed | PASS | Patent text covered by the recorded attorney review. Trademarked; clearance completed and publicly verified (D12). Status page: TRADEMARK-RESEARCH.md | None | None | none | 2026-12-05 internal |
| G | Termination and liability consistent and reviewed | PASS | Sections 9 and 10 covered by the recorded attorney review | None | None | none | 2026-12-05 record |
| H | Repository security controls implemented and verified | PARTIAL | Rulesets protect-main and protect-release-tags verified through the public rulesets API on 2026-12-04 (both active). The required status check `check` (GitHub Actions) is enabled and verified on protect-main, and `cla` was added as a second required check on 2026-12-06 (owner session, read back on the settings page, enforcement not tested); the pull request requirement, linear history, no force pushes and no deletion are also in the ruleset. `protect-release-tags` has the rules creation, update, deletion and non-fast-forward on all tags (the creation rule was added 2026-12-05 17:02 UTC; re-read through the public rulesets API 2026-12-06): existing tags cannot be moved or deleted and no new tag can be created while the ruleset is active as written. Historical snapshot read on 2026-12-05 before the release (main `db4c265`; superseded, the tag `nsal-1.0` and the release now exist): 0 tags, 0 releases, 0 open pull requests, 18 merged pull requests, 16 branches (GOVERNANCE.md), commit signature of main reported verified by GitHub (web-flow signature, not a Nova key). Enabled since 2026-12-06 (owner decision; re-read through the public rulesets API 2026-12-06): 1 required approving review with code-owner review on `protect-main`, and the required status checks are `check` and `cla` (both GitHub Actions). The bypass list contains Repository admin (always allow), set 2026-12-06 so the single code owner is not locked out of merging his own pull requests; read back on the ruleset settings page (the public API does not show bypass actors). Still absent: a second eligible code owner (the only code owner is the repository owner, so no reviewer independent of the author exists yet), release signing key, signed release, backup mirror. Enforcement is read from the configuration, not demonstrated by a test merge | Owner names a second eligible code owner and supplies a signing key and a backup mirror (D13 names the owner as maintainer; no second reviewer) | Owner | Repository settings; signing key | 2026-12-06 rulesets re-read through the public rulesets API (final reconciliation pass); the bypass list was read on the settings page 2026-12-06 |
| I | Release integrity can be independently verified | PASS | The owner accepted a checksum-only, unsigned release for NSAL 1.0 (owner decision 2026-12-05, phonemsg-01M94C6MHWA78XZWJC9FQRGTK5). Checksums pinned in [CHECKSUMS.txt](CHECKSUMS.txt) and [CHANGELOG.md](../CHANGELOG.md); `SHA256SUMS` ships with the release; the release is described as integrity-only, not authenticated. No signing key exists and none is claimed | None for the 1.0 release; a signing key stays an open owner option for later releases | Owner, release approver | none | 2026-12-05 record |
| J | Independent developers can adopt without Nova taking ownership | PARTIAL | Universal text names no Licensor; fixtures test adoption without Nova's contact; D14 decided by the owner (every repository file is covered by NSAL 1.0 RC3) | Outside reader test | Owner | none from the owner | 2026-12-04 internal |
| K | Documentation understandable and consistent | PARTIAL | Cross-checked by tools/nsal-check.sh and tests/run-tests.sh (links, anchors, versions, registers, claims); not read by an outside reader | Outside reader review | Owner | none technical | 2026-12-04 internal |
| L | Qualified external legal review obtained | PASS | Recorded as a completed and passed project milestone ([LEGAL-REVIEW.md](LEGAL-REVIEW.md)). Reviewing attorney: Caleb Williams, 15 years of experience, law firm APEX | None | None | none | 2026-12-05 record |

## Current position by gate

| Gate | Current position |
|---|---|
| A: Legal architecture | Covered by the recorded attorney review |
| B: Commercial boundary | Covered by the recorded attorney review; owner policy decisions recorded |
| C: Ownership | Ownership evidence completed |
| D: Redistribution | Covered by the recorded attorney review; compatibility pairs remain NOT ASSESSED |
| E: Contributors | Partial: the CLA is in force for new submissions (the `cla` pull request check runs and fails without the statement, and is a required status check on protect-main since 2026-12-06); no acceptance record exists yet; the agreed pool terms were confirmed 2026-12-06 and the definition details stay open by owner decision |
| F: Patent and trademark | Patent text covered by the recorded attorney review; trademark clearance completed and publicly verified |
| G: Termination and liability | Covered by the recorded attorney review |
| H: Security | Main and release-tag rulesets exist and are active; `check` and `cla` are required status checks and one approving code-owner review is required on main (re-read 2026-12-06), and tag creation is restricted. A second eligible code owner, release signing and a backup mirror remain absent; the Repository admin bypass (always allow) is how the single code owner merges |
| I: Integrity | Checksum-only integrity accepted by the owner (2026-12-05, phonemsg-01M94C6MHWA78XZWJC9FQRGTK5); no signing key or signed release exists and none is claimed |
| J: Adoption and repository licensing | D14 decided; independent reader verification remains outstanding |
| K: Documentation | Checked by script; no outside reader review |
| L: Legal review | Completed and passed |

## Review levels (separate; a lower level never stands in for a higher one)

| Level | Status |
|---|---|
| 1. Internal drafting review | Done in this pass and earlier passes (AI-assisted; separate from the attorney review) |
| 2. Technical repository review | Done by script and public API reads. A passing script is not legal review |
| 3. Operational process implementation | CLA acceptance check active on pull requests (2026-12-05), required status check on protect-main since 2026-12-06; release signing and backup not implemented |
| 4. Owner decisions | Done: D0 to D16 decided or declared by the owner on 2026-12-04 (D1 and D2); DD-8 and DD-10 decided; R3-1 to R3-13 closed by owner decision |
| 5. Ownership evidence | Completed |
| 6. Trademark clearance | Trademarked; clearance completed and publicly verified |
| 7. Independent legal review | Recorded as completed and passed (reviewer Caleb Williams, APEX, 15 years) |
| 8. Formal legal approval | Recorded as completed with item 7 (attorney-reviewed and approved milestone) |
| 9. Release authentication | Signature authentication waived by the owner for NSAL 1.0 (checksum-only accepted 2026-12-05, phonemsg-01M94C6MHWA78XZWJC9FQRGTK5); no key, no signature |
| 10. Official publication | Authorized by the owner 2026-12-05 (Decision 8); done: tag `nsal-1.0` and GitHub release NSAL 1.0 published 2026-12-05 |

A checksum does not establish authenticity. A written CLA is not an operational acceptance process. A complete legal document does not establish ownership. A successful workflow does not authorize a release.

Gate summary for NSAL 1.0: 8 PASS, 4 PARTIAL (E, H, J, K), 0 FAIL. The PASS gates are A, B, C, D, F, G, I and L. NSAL 1.0 is the final stable release text, published 2026-12-05 as tag `nsal-1.0` and GitHub release NSAL 1.0.

## Outstanding matters rechecked (2026-12-04, main `51ed70b`)

Each item below was checked against this repository and, where stated, the public GitHub API. A state stays as recorded: a better document does not close a gate, and the support framework ([SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md](SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md)) does not bypass any of them.

| Matter | Current state | Evidence |
|---|---|---|
| Ownership evidence | Completed. Nova Inc. is the owner | [OWNERSHIP-EVIDENCE.md](OWNERSHIP-EVIDENCE.md); D1, D2 |
| Trademark clearance | Trademarked; clearance completed and publicly verified. The logo is a mark of Nova Inc. | [TRADEMARK-RESEARCH.md](TRADEMARK-RESEARCH.md); D12 |
| Legal review | Completed and passed (recorded milestone) | Gate L; [LEGAL-REVIEW.md](LEGAL-REVIEW.md) |
| Owner counsel waiver | Recorded for the owner's own decisions on 2026-12-04 (history). Superseded by the recorded attorney review milestone | [LEGAL-DECISIONS.md](LEGAL-DECISIONS.md) |
| CLA | Sections 3(b) and 3(c) kept; Section 5 acceptance at submission and Section 7 voluntary pool added from the owner's wording (main `629d6fa`). In force for new submissions from 2026-12-05 (owner activation, recorded in CLA.md and docs/cla-acceptance-process.md); no acceptance record exists | [CLA.md](../CLA.md); [RC5-CONTRIBUTOR-TERMS-APPROVED-TEXT.md](RC5-CONTRIBUTOR-TERMS-APPROVED-TEXT.md) |
| Signing key and signed release | No signing key and no signed release exist; none created. The owner accepted an unsigned, checksum-only release. Tag `nsal-1.0` and GitHub release NSAL 1.0 exist (published 2026-12-05) | Gate I; the release page https://github.com/segz7448/NSAL/releases/tag/nsal-1.0 |
| Backup mirror | None exists | Gate H; [GOVERNANCE.md](../GOVERNANCE.md) |
| Outside reader review | Not done | Gates J and K |
| Publication | Authorized by the owner 2026-12-05 (Decision 8) and done: tag `nsal-1.0` and GitHub release NSAL 1.0 published 2026-12-05 | Release checklist gate 10 |
| Public announcement | Published and verified against the live site: https://license.novamail.store/announcements/ (NSAL 1.0 and NASL 1.0). Other distribution channels are not done and stay not done unless the owner asks | Release status section above |
| Release authorization | Given by the owner 2026-12-05 (Decision 8: master prompt phonemsg-01M948800A8K6MFEJPNMKDC4B7, voice note phonemsg-01M94BX0CMBJYA99ZSQX75831Y) | [release-checklist.md](../templates/release-checklist.md) |
| Scenario cases | 10 of 56 scenarios are not clear or only partly clear (the earlier audit counted 9 of 52, before RC4 added rows 53 to 56) | [SCENARIOS-RC3.md](SCENARIOS-RC3.md) |
| Commercial Agreement | A draft template. Not signed, not independently reviewed, not approved | [commercial-agreement.txt](../templates/commercial-agreement.txt) |
| Lawyer requests for documents | Procedure documented in 7 steps using routes the repository already has (public License question issue, the README contact for Nova-owned projects, private vulnerability reporting). No response time or outcome is promised | [SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md](SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md) Section 10 |

## Release status and remaining open items (current)

NSAL 1.0 is released. Tag `nsal-1.0` and GitHub release NSAL 1.0 were published on 2026-12-05 under the owner's authorization (Decision 8). The release is checksum-only and unsigned, as the owner accepted. The CLA is in force for new submissions from 2026-12-05. Release is not blocked. These items remain open and none of them blocks the published release:

1. Pool terms: "eligible licensing income", "qualifying contribution records", "eligible contributors", the contribution-size allocation method, the expiry rules and the start of the six-month period are not defined. The owner confirmed the agreed terms on 2026-12-06 (10% maximum aggregate pool, exactly six months, no individual allocation cap, voluntary participation and distribution, no automatic payment obligation) and explicitly kept these definition details open for a separate decision; none is invented ([RC5-BLOCKED-SOURCE-MATERIAL.md](RC5-BLOCKED-SOURCE-MATERIAL.md)). Gate E stays PARTIAL.
2. No signing key, signature or authenticated release exists. The owner accepted a checksum-only release (Gate I is PASS on that basis); a signing key stays an open owner option for later releases.
3. The CLA process is active for new submissions (the `cla` pull request check runs and fails without the acceptance statement). No acceptance record exists yet, because no contribution has been accepted under it, and the check became a required status check on protect-main on 2026-12-06 (set in the owner's session, read back on the settings page; not yet exercised by a real contribution).
4. Repository controls are only partly enforced: the `check` and `cla` status checks and one approving code-owner review are required on main (since 2026-12-06); the only code owner is the repository owner, so no reviewer independent of the author exists until a second eligible code owner is named; there is no backup mirror (Gate H stays PARTIAL).
5. No outside reader review (Gates J and K stay PARTIAL).
6. Owner approval of publication (release checklist gate 10) was given on 2026-12-05 and the publication was done.

Public announcement: Published and verified against the live site. The announcement for NSAL 1.0 (and for NASL 1.0) is published at https://license.novamail.store/announcements/ (NSAL page: https://license.novamail.store/announcements/nsal-1-0/). The site agent verified it live (site version `508f9ea3`, about 11:07 PM PST on 2026-12-05); the pages `/announcements/`, `/announcements/nsal-1-0/` and `/announcements/nasl-1-0/` were read again with `curl` at about 11:31 PM PST and each returns 200. This is not an outstanding publication task. It covers the website announcement only. Other distribution channels (for example social posts, mailing lists, package or directory listings) are not done and stay not done unless the owner asks. The announcement is not an outside reader review, so Gates J and K stay PARTIAL.

## Reassessment on 2026-12-05 (master correction pass): exact deliverables, evidence and owners

Version: NSAL 1.0 final (root `LICENSE`); the RC5 candidate is preserved at `rc5/LICENSE`. Status words follow the master prompt: VERIFIED, PASSED, PARTIAL, BLOCKED, FAILED, NOT STARTED, NOT APPLICABLE. The table above keeps its own labels (FAIL means FAILED here). Every status below has a reason and an evidence reference. This table starts each row with the word Gate so that the gate-count check reads only the table above.

| Gate | Status | Exact deliverable | Evidence that exists | Evidence still needed | Owner |
|---|---|---|---|---|---|
| Gate A: legal architecture | PASSED | Attorney review of the architecture | [LEGAL-REVIEW.md](LEGAL-REVIEW.md) (recorded milestone), [legal-architecture.md](../docs/legal-architecture.md), registers closed by owner decision | None | None |
| Gate B: commercial boundaries | PASSED | Attorney review of Sections 1.10, 3, 4.4 and the matrix | [commercial-use-matrix.md](../docs/commercial-use-matrix.md), [COMMERCIAL-BOUNDARY-ANALYSIS.md](COMMERCIAL-BOUNDARY-ANALYSIS.md), recorded milestone | None | None |
| Gate C: copyright ownership | PASS | None | Ownership evidence completed (Decision 5 in [OWNER-DECISIONS-PENDING.md](OWNER-DECISIONS-PENDING.md)); [OWNERSHIP-EVIDENCE.md](OWNERSHIP-EVIDENCE.md) holds D1 and D2 | None | None |
| Gate D: redistribution and compatibility | PASSED | Attorney review of Sections 2.2 and 4 | [INTEROPERABILITY-AND-REDISTRIBUTION.md](INTEROPERABILITY-AND-REDISTRIBUTION.md), recorded milestone; compatibility pairs NOT ASSESSED by owner decision | None | None |
| Gate E: contributor protection | PARTIAL | Owner definitions of the pool definition details (the agreed terms were confirmed 2026-12-06; the required `cla` check was set on 2026-12-06) | [CLA.md](../CLA.md) Sections 3(b), 3(c), 5 and 7, [cla-acceptance-process.md](../docs/cla-acceptance-process.md), [cla-acceptance.yml](../.github/workflows/cla-acceptance.yml), [cla-acceptance-check.sh](../tools/cla-acceptance-check.sh): in force for new submissions from 2026-12-05, no acceptance record exists yet | Owner definitions of the pool definition details (kept open by the owner's 2026-12-06 decision, nothing invented) | Owner |
| Gate F: patent and trademark | PASS | None | Trademark clearance completed and publicly verified; [TRADEMARK-RESEARCH.md](TRADEMARK-RESEARCH.md) is the trademark status page; patent text covered by the recorded attorney review | None | None |
| Gate G: termination and liability | PASSED | Attorney review of Sections 9 and 10 | Recorded milestone | None | None |
| Gate H: repository security | PARTIAL | Enforced review (done 2026-12-06: one approving code-owner review required), a second eligible code owner (still outstanding) or an owner-accepted single-maintainer position, tag creation control (rule added 2026-12-05, see GOVERNANCE.md), signing key, backup mirror | Rulesets read live 2026-12-05 and re-read through the public rulesets API 2026-12-06: `protect-main` (pull request required with 1 approving review and code-owner review on since 2026-12-06, linear history, required checks `check` and `cla`, no force push, no deletion, stale approvals not dismissed; Repository admin bypass always allow, read on the settings page) and `protect-release-tags` (creation, update, deletion, non-fast-forward since 2026-12-05 17:02 UTC; bypass list empty; enforcement not tested by creating a tag) | A second eligible code owner; key; mirror | Owner |
| Gate I: release integrity | PASS | Owner-accepted checksum-only release: verified checksums, no signature (owner decision 2026-12-05, phonemsg-01M94C6MHWA78XZWJC9FQRGTK5) | Procedure written in [release-integrity.md](../docs/release-integrity.md) (2026-12-05, amended for the owner decision); checksums pinned in [CHECKSUMS.txt](CHECKSUMS.txt) and CHANGELOG; no signing key and no signature exist; tag `nsal-1.0` (`7a77600`) and the GitHub release NSAL 1.0 exist, and on 2026-12-06 the release archive `NSAL-1.0.tar.gz` (SHA-256 `caff12bc...2c53`) matched its `SHA256SUMS` entry and the LICENSE inside it (`d55d1b8d...`) matched the tag's LICENSE; the release is described as unsigned and integrity-only | None for the 1.0 release; a signing key stays an open owner option for later releases | Owner, release approver |
| Gate J: independent adoption | PARTIAL | An outside reader adopts NSAL from the documents alone | Fixtures test adoption; D14 decided; [examples/fork-and-attribution](../examples/fork-and-attribution/README.md) added | The outside reader test | Owner |
| Gate K: documentation | PARTIAL | Outside reader review of the documents | Script checks (links, anchors, versions, registers); two internal audits ([AUDIT-1.md](AUDIT-1.md), [AUDIT-2.md](AUDIT-2.md)) | Outside reader review | Owner |
| Gate L: external legal review | PASSED | Attorney review of the operative text | [LEGAL-REVIEW.md](LEGAL-REVIEW.md): recorded as completed and passed (attorney Caleb Williams, APEX, 15 years) | None | None |

The owner also states that everything is legally done through the legal process and procedures and is legally approved (recorded 2026-12-05). The legal review milestone: reviewer Caleb Williams, law firm APEX, 15 years of experience.

### Recheck of release prerequisites on 2026-12-05 (main `db4c265`, a pre-release snapshot; the rows below were updated to the published state after the release)

| Prerequisite | State | Evidence |
|---|---|---|
| Correct version | Verified: the root `LICENSE` is the final NSAL 1.0 text (SHA-256 in [CHECKSUMS.txt](CHECKSUMS.txt)); `rc5/LICENSE` (the RC5 candidate), `rc4/LICENSE`, RC3 and RC2 are preserved as history (two status sentences removed from the RC4, RC3 and RC2 status paragraphs on 2026-12-05 by owner directive; see CHANGELOG; RC4 SHA-256 `c155e50f...18c`) | `cmp`, `sha256sum` |
| Current legal decisions | D0 to D16 decided or declared; Decisions 1 to 8 of the earlier pass are in OWNER-DECISIONS-PENDING.md | [LEGAL-DECISIONS.md](LEGAL-DECISIONS.md), [OWNER-DECISIONS-PENDING.md](OWNER-DECISIONS-PENDING.md) |
| Ownership evidence | Completed | Gate C |
| Trademark clearance | Trademarked; clearance completed and publicly verified | Gate F |
| Contributor agreement decision | Wording decided and placed in CLA.md; activated for new submissions 2026-12-05 (Decision 3 answered); no acceptance record exists yet | Gate E |
| Independent adoption review | Not done | Gate J |
| Qualified legal review | Recorded as completed and passed | Gate L |
| Release signing key, signed tag or release | None exist; the owner accepted an unsigned, checksum-only release for NSAL 1.0 (2026-12-05, phonemsg-01M94C6MHWA78XZWJC9FQRGTK5) | Gate I |
| Backup mirror | None exists | Gate H |
| Archive and checksums | Checksums pinned for integrity ([CHECKSUMS.txt](CHECKSUMS.txt)); the release archive and `SHA256SUMS` are attached to the GitHub release NSAL 1.0 | Gate I |
| Tag creation authorization, release authorization | Release authorized by the owner 2026-12-05 (Decision 8: master prompt phonemsg-01M948800A8K6MFEJPNMKDC4B7, voice note phonemsg-01M94BX0CMBJYA99ZSQX75831Y); the tag name `nsal-1.0` is confirmed; the tag and the release were created 2026-12-05 under that authorization | [release-checklist.md](../templates/release-checklist.md) |
| Website and canonical distribution | Owner designated https://license.novamail.store on 2026-12-05 (owner message phonemsg-01M93JAA0Z0VWQG6S3PPG1MFP6). Verified 2026-12-05, see the website verification record below: DNS, HTTPS, certificate, status codes, and the NSAL text byte-identical to LICENSE. This row describes the pre-release check. After the release, `/nsal/LICENSE.txt` was read again on 2026-12-05 and is byte-identical to the LICENSE of tag `nsal-1.0`; the release is unsigned and checksum-only. The site is rebuilt from main by a separate step | Decision 7 (answered), Gate I |

## Website verification record (2026-12-05, RC4 content, historical)

This record verified the site as it stood while the repository was at RC4. It does not verify RC5. Later status: the site was rebuilt from NSAL main `629d6fa` and NASL main `e26eeb5` and deployed (Cloudflare Worker version `6921df8e`, 2026-12-05 about 2:12 PM PST). Independent check at about 3:27 PM PST with `curl`: `verify.json` lists NSAL commit `629d6fa` and LICENSE hash `78647f2d...b034`; `/nsal/LICENSE.txt` is byte-identical to the repository LICENSE (SHA-256 equal); the NSAL page returns 200 and labels the version 1.0 RC5. At that time the site showed RC5 and no tag or release existed. This is a historical record; the release was published later on 2026-12-05.

Subject: https://license.novamail.store, designated the official licensing website by the owner on 2026-12-05. Performed by the engineering agent from a sandbox with `curl`, `openssl`, `dig` and a browser at about 9:01 AM PST. Status words follow the master prompt.

| Check | Observed result | Status |
|---|---|---|
| DNS | Resolves to Cloudflare addresses (104.21.31.164, 172.67.178.72, plus IPv6) | VERIFIED |
| HTTPS and certificate | TLS certificate for `novamail.store` with subject alternative names `novamail.store`, `license.novamail.store`, `*.license.novamail.store`; issuer Google Trust Services (WE1); valid 2026-12-05 to 2027-03-05 | VERIFIED |
| HTTP | `http://license.novamail.store/` answers 200 and does not redirect to HTTPS (observed `HTTP/1.1 200 OK`) | PARTIAL: not a security failure for static text, but no forced HTTPS |
| Pages | `/`, `/nsal/`, `/nasl/`, `/verify.json`, `/sitemap.xml` return 200; `/nope` returns a 404 page | VERIFIED |
| NSAL text | `/nsal/LICENSE.txt` was byte-identical to the RC4 text then in repository `LICENSE` and `rc4/LICENSE` (`cmp` identical; SHA-256 `c155e50fec071c461e0bad1ec68e41ff4b9b581066bc1adb70804cadb35a818c`) | VERIFIED |
| Version label | The NSAL page states "Version 1.0 RC4 (candidate)", status "Release Candidate, pending legal review", commit 12418e246963 | VERIFIED |
| Banner and claims | Home and NSAL pages (RC4 era) carried the RC4 status wording and no approval claim from automated checks; NSAL described as source-available and requiring a written agreement for commercial use; NASL as the permissive license; contact `osh@novamail.store` only for Nova-owned projects | VERIFIED by reading the page text |
| `verify.json` | Lists NSAL commit `12418e24696305d7f55063a4fa8589e508eea32c` and SHA-256 equal to the value above | VERIFIED |
| Desktop and phone rendering | Not repeated by this agent in this record; the site builder reported screenshots to the owner's assistant | NOT STARTED here |
| Release archive | None existed at the time of this record (historical; the release archive was published later, see the release status section) | NOT APPLICABLE at that time |

Limits: this is a technical check of one moment. It does not show who controls the Cloudflare account, and it is not legal review.
