# Rectification report (ownership, legal verification, trademark and documentation), 2026-12-06

Scope: NSAL repository only (segz7448/NSAL, Nova Source Available License 1.0, copyright owner Nova Inc., official website https://license.novamail.store, contact osh@novamail.store). NASL is a separate repository and was not touched. Starting point: main `0868aedfcaa626a1c8fb591ca4b0510438f5a622`, CI green, no open pull request, tag `nsal-1.0` at `7a77600` (unchanged by this pass; superseded 2026-12-07, when the tag was retargeted to `ab0a34a` by owner decision).

Authority: the owner's master rectification prompt of 2026-12-06 (iMessage phonemsg-01M95DTCGVM7PAZDKZDGFSZ49Q) and the owner's earlier statements of 2026-12-05. The completed matters are recorded as the owner confirmed them. No evidence, name, number, date or URL was invented. No operative license text, CLA term, checksum pin, tag or release was changed.

## A. What was already correct before this pass

Earlier passes of 2026-12-05 and 2026-12-06 (PR #38 to #44) had already: recorded the attorney review as completed (LEGAL-REVIEW.md), recorded Decisions 4 to 8 as answered (OWNER-DECISIONS-PENDING.md), replaced the preliminary trademark record with a status page (TRADEMARK-RESEARCH.md), removed the "recorded, not independently verified" sentence from CLA.md line 5, set D1 to D14 and D12 as DECIDED, and made README, RELEASE-READINESS Gates C and F, and the check scripts say the same.

## B. Findings and corrections

| ID | File | Section | Original wording | Problem | Correction | Validation | Final status |
|---|---|---|---|---|---|---|---|
| F-01 | legal/OWNERSHIP-EVIDENCE.md | Introduction | "No evidence below has been supplied. Rows stay open until evidence exists" | Presented completed ownership evidence as outstanding | Introduction rewritten: ownership, public, independent, legal, trademark and publisher authority verification COMPLETED (owner-confirmed 2026-12-05); no confidential document published | `nsal-check ownership`, fixtures own-ns, own-open, own-nostat | RESOLVED |
| F-02 | legal/OWNERSHIP-EVIDENCE.md | Roles table | Author "Unverified (D2)"; License steward "Unverified"; Authorized legal representative "Unverified"; publisher "entity details not supplied" | Contradicted the completed verification | Each role restated separately with its current position; Adopting project owner and Contributor roles added; adopters keep their own ownership | same | RESOLVED |
| F-03 | legal/OWNERSHIP-EVIDENCE.md | Evidence register table | 12 rows "NOT SUPPLIED" with "Not verified"; two rows "legal ownership unverified" | Completed matters shown as outstanding | Each row now "COMPLETED" with the one absent field named as "reference not recorded here" | fixtures own-nv | RESOLVED |
| F-04 | legal/OWNERSHIP-EVIDENCE.md | Consistency of the entity name | "said its details and ownership basis are unverified" | Stale | Rewritten; states the administrative gap (entity type, jurisdiction, address not stated) without reversing the verification | read back | RESOLVED |
| F-05 | legal/LEGAL-DECISIONS.md | D1 current wording | "say entity details are unverified" | Stale | Reworded to the administrative gap and the completed verification | stalestatus, ownership | RESOLVED |
| F-06 | legal/LEGAL-DECISIONS.md | D2 current wording and consequences | "ownership basis unverified; marks claimed"; "unverified claims may be false statements" | Stale | Reworded: ownership verification completed; marks trademarked, clearance completed and publicly verified (D12) | read back | RESOLVED |
| F-07 | legal/OWNER-DECISIONS-PENDING.md | Status line | "Status: PENDING OWNER DECISION" for the whole page | Implied that Decisions 3 to 8 were pending | States that only Decisions 1 and 2 (possible new license wording) are pending | read back | RESOLVED |
| F-08 | legal/OWNER-DECISIONS-PENDING.md | Decisions 4 to 8, row 6 | "holds the preliminary web search only" | TRADEMARK-RESEARCH.md is now a status page | "is the trademark status page" | read back | RESOLVED |
| F-09 | legal/RELEASE-READINESS.md | Gate F evidence | "is the preliminary web search only" | Same | Same | read back | RESOLVED |
| F-10 | legal/RISK-REGISTER.md | R3 | "Nova Inc. entity details not supplied", High / High | Overstated; ownership verification is completed | Reworded as an administrative field only, Low / Low | registers check | RESOLVED |
| F-11 | README.md | Current status | No pointer to the register; no statement that adoption transfers no ownership | Public status incomplete | Added register and report links, official website, contact, no-transfer and no-lawyer statements | `nsal-check ownership` | RESOLVED |
| F-12 | legal/VERIFICATION-EVIDENCE-REGISTER.md | new | none existed | No central evidence register | Created: 8 verifications with the required columns; absent references named, not invented | `nsal-check ownership` | RESOLVED |
| F-13 | tools/nsal-check.sh, tests/run-tests.sh | validators | No check for contradictory ownership status | Gap | Added `ownership` check (in `all`) and 11 fixtures that fail on NOT SUPPLIED, rows-stay-open, Not verified, dropped COMPLETED, missing register, pending row, repeated ID, invented registration number, missing column, dropped no-transfer statement, NOTICE "Not verified" | run-tests.sh | RESOLVED |
| F-14 | legal/FULL-REPOSITORY-AUDIT.md, legal/FILE-AUDIT-MATRIX.md | inventory | 104 files | Two files added | Counts and rows updated to 106 | `nsal-check inventory` | RESOLVED |

## C. Negative-status search and classification

Search over every tracked file (case-insensitive): the phrases in the prompt, plus variants (not verified, not established, not provided, unverified, unconfirmed, pending, awaiting, not supplied, blocked, unregistered, owner-declared, by declaration). Classes: A outdated status, B historical, C genuine missing administrative information, D genuine unresolved technical issue, E negative legal provision that stays, F test fixture, G correct as is.

| Group of files | Class | Action |
|---|---|---|
| legal/OWNERSHIP-EVIDENCE.md, LEGAL-DECISIONS.md D1 and D2, OWNER-DECISIONS-PENDING.md, RELEASE-READINESS.md Gate F, RISK-REGISTER.md R3 | A | Corrected (F-01 to F-10) |
| CHANGELOG.md, legal/RELEASE-READINESS-RC4-HISTORICAL.md, legal/LEGAL-REVIEW-RC4-HISTORICAL.md, legal/FULL-REPOSITORY-AUDIT.md, legal/GAP-ANALYSIS.md, legal/BASELINE-REPORT.md, legal/AUDIT-1.md, legal/AUDIT-2.md, legal/FINAL-AUDIT-REPORT.md, legal/FINAL-POST-RELEASE-AUDIT.md, legal/RC*-TO-RC*.md, legal/SCENARIOS*.md | B | Kept as dated records; already labelled historical; not rewritten |
| Entity type, jurisdiction and address of Nova Inc. (OWNERSHIP-EVIDENCE.md, NOTICE, GOVERNANCE.md, CLA.md, docs/international-considerations.md, R3) | C | Kept as the single administrative gap; stated without reversing the verification |
| Pool terms not defined (RELEASE-READINESS.md, RC5-BLOCKED-SOURCE-MATERIAL.md, CLA.md Section 7 notes); Gate E PARTIAL; required status check for the `cla` job; backup mirror; signing key waived | C and D | Kept; genuine open items outside ownership and legal status |
| Decisions 1 and 2 (possible new LICENSE wording) | C | Kept as the only pending owner decisions |
| LICENSE, rc3, rc4, rc5 and versions/rc2 license texts (for example "pending" or "unverified" in legal provisions, Section 8.3 trademark restrictions) | E | Unchanged, checksums pinned |
| tools/nsal-check.sh, tools/nsal-verify-record.py, tests/run-tests.sh | F | Fixtures keep the negative wording they test |
| Remaining current documents (README, GOVERNANCE, docs/*, COMMERCIAL-LICENSE "unverified senders") | G | Correct as written (security guidance, branch records, self-declared conformance) |

## D. Items that cannot be resolved from the record

None blocks the confirmed status. These are administrative fields the owner may add if wanted: the exact legal name, entity type, jurisdiction and address of Nova Inc.; a non-sensitive reference for each verification in the register; the verifier names beyond the attorney the owner named; any trademark registration number, office and date. Also open and unrelated to ownership: the pool term definitions (owner), the required `cla` status check (ruleset change by the owner), Decisions 1 and 2.

## E. Audit one: implementation verification (run 2026-12-06 on the changed tree before the pull request)

- Read back every changed file: README.md, legal/OWNERSHIP-EVIDENCE.md, legal/LEGAL-DECISIONS.md (D1, D2), legal/OWNER-DECISIONS-PENDING.md, legal/RELEASE-READINESS.md, legal/RISK-REGISTER.md, legal/FULL-REPOSITORY-AUDIT.md, legal/FILE-AUDIT-MATRIX.md, tools/nsal-check.sh, tests/run-tests.sh, and the two new files.
- Repeated the negative-status search over every tracked file. Every remaining hit in a current document is class B, C, E or G in section C.
- `bash tools/nsal-check.sh all .` (offline mode): no FAIL, one note that the run-to-commit binding was not compared with the GitHub API offline.
- `bash tests/run-tests.sh .`: 420 passed, 0 failed (409 existing fixtures and 11 new ownership fixtures, each failing fixture checked for its intended message).
- CI `documentation-check` on the pull request is the certification run and is recorded in the CHANGELOG entry after it completes.

## F. Audit two: independent regression review (run after audit one, from the resulting tree)

- Repository-wide search repeated from the final tree: no current document calls a completed ownership, legal review, legal approval, trademark or publisher authority matter outstanding. Remaining negative wording is historical (CHANGELOG, HISTORICAL files, dated audits), a genuine administrative gap (entity type, jurisdiction and address), a genuine open item (pool definition details, Decisions 1 and 2), a security statement (unverified senders), or a legal provision.
- legal/OWNERSHIP-EVIDENCE.md read from beginning to end: no sentence says ownership is both confirmed and unconfirmed.
- Operative texts: SHA-256 of LICENSE (`d55d1b8d...`), rc3/LICENSE (`7999a7ee...`), rc4/LICENSE (`c155e50f...`), rc5/LICENSE (`78647f2d...`) and versions/rc2/LICENSE (`ba43cca7...`) match legal/CHECKSUMS.txt, and `git diff` shows no change to any of them, to NOTICE or to CLA.md.
- No completed legal or ownership process was reopened and no historical record was rewritten.
- Tag `nsal-1.0` (`7a77600`) and the release were not touched (superseded 2026-12-07: the tag was retargeted to `ab0a34aded13d138285500d514f1b102fcf0a6e0` and the release assets rebuilt).

## G. Master correction round 2 (2026-12-06, NSAL findings NSAL-01 to NSAL-09)

Starting commit `fcb24caf0ed25b40d3384659fcdf6cce2e635030` (main). The directive named `github.com/kilomene/NSAL`; that repository does not exist (web and API answer 404). The released NSAL is `segz7448/NSAL`, not a fork, and all work is here.

Live discovery (public GitHub API and public site, 2026-12-06 about 16:01 UTC):

| Item | Result |
|---|---|
| Tag `nsal-1.0` | Resolved to commit `7a7760079bd1b9bd6db7391f501eff09668543d4`, unchanged, at the report date. Superseded 2026-12-07: resolves to `ab0a34aded13d138285500d514f1b102fcf0a6e0`. 1 tag |
| GitHub release NSAL 1.0 | Published 2026-12-06T05:07:35Z, not draft, not prerelease; assets `NSAL-1.0.tar.gz` and `SHA256SUMS` |
| Release archive | SHA-256 `caff12bc590816d931bc1ec9af39d10d86c208aa4248e3d2920d32a5bc2d2c53`, equal to the `SHA256SUMS` line and to the digest GitHub reports, at the report date. Superseded 2026-12-07: the rebuilt archive hashes to `8bfc7e95c512a5a0912f66045f853d304b3f5360b91ab5d31be9ab1b10db6c62` |
| LICENSE in archive, at the tag and on main | SHA-256 `d55d1b8d572e043e8395abaedd43557368bd56ff238f18b7594eda54fff6ac77`, all three identical; root LICENSE differs from `rc5/LICENSE`, as intended |
| Site `https://license.novamail.store/nsal/LICENSE.txt` | HTTP 200, 2026-12-06T16:01:48Z, SHA-256 `d55d1b8d...6ac77`, equal to the repository LICENSE. The site's `verify.json` lists NSAL main `fcb24caf` and release tag `nsal-1.0` at `7a77600` (superseded 2026-12-07: `verify.json` lists NSAL main and release commit `ab0a34aded13d138285500d514f1b102fcf0a6e0`). The deployment identifier (Worker version) is not visible from public endpoints and is not asserted here |
| Rulesets | `protect-main` active (pull request required, 0 required approvals, code owner review off, linear history, no force push, no deletion, required checks `check` and, since 2026-12-06 in the owner's session, `cla`). `protect-release-tags` active on all tags (creation, update, deletion, non-fast-forward; `bypass_actors` null). Updated 2026-12-06 (final reconciliation): `protect-main` re-read through the public rulesets API now lists 1 required approving review with code-owner review on (owner decision 2026-12-06) and the required checks `check` and `cla`; Repository admin is a bypass actor (always allow, read back on the settings page) |
| CI | `documentation-check` on main `fcb24ca`: success (run 47644216118). `cla-acceptance` runs on pull requests only |
| Open pull requests and issues | 0 and 0 before this round |

Findings and dispositions:

| ID | Finding | Result |
|---|---|---|
| NSAL-01 | README claims no release or tag | Already corrected before this round (README states tag `nsal-1.0` and the release). Verified. New validator `releasestatus` and 4 fixtures keep it that way |
| NSAL-02 | RELEASE-READINESS contradictions | One remaining contradiction fixed: Gate I said "no tag, no release". Gate E and the CLA rows no longer say the check "enforces" acceptance. Historical gate snapshots stay labeled historical |
| NSAL-03 | CLA published versus accepted | docs/cla-acceptance-process.md now has a six-term status table (published, validated, required, received, stored, verified). No acceptance record exists and none was created. The `cla` check became a required check on 2026-12-06 (owner session, read back on the settings page) |
| NSAL-04 | Ownership evidence | Already reconciled in PR #45 and preserved. No evidence added or invented |
| NSAL-05 | RC3 defect register | Register holds R3-1 to R3-13 and DD-1 to DD-14; every R3 identifier referenced in the repository is within R3-1 to R3-13 (checked by search 2026-12-06). The earlier "R3-10 not in R3-1 to R3-9" finding is historical |
| NSAL-06 | Contributor pool terms | No term changed. The owner confirmed the agreed pool terms on 2026-12-06; the allocation formula, eligibility criteria, accounting rules, qualifying income definitions and administrative procedures stay open by his explicit decision |
| NSAL-07 | Archive and checksums | Verified as in the table. The release is unsigned; no signature is claimed |
| NSAL-08 | Website | Served LICENSE matches the repository, as in the table |
| NSAL-09 | Governance | GOVERNANCE.md tag ruleset row was stale (said no tags exist, ruleset history). Updated from the live API. No setting changed |

Done 2026-12-06 in the owner's signed-in session (authenticator confirmed by the owner): the required status check `cla` was added to `protect-main`, and a dated post-release note was appended to the nsal-1.0 release body (original text kept; tag commit `7a77600` and assets unchanged; verified on the release page). Superseded 2026-12-07: the tag moved to `ab0a34a`, the assets were rebuilt and a release-retarget note was appended to the release body. Decided 2026-12-06: the owner required one approving code-owner review on `protect-main`, with the Repository admin bypass so the single code owner can merge (D13 names one maintainer). Still outstanding: a second eligible code owner.


## H. Occurrence register, per-file treatment and audit two (2026-12-06, follow-up to section G)

Added `tools/occurrence-register.py` (`generate` and `verify`), `legal/occurrence-register.json` (machine-readable) and `legal/OCCURRENCE-REGISTER.md` (generated view). The register records a treatment for each of the 109 tracked files and classifies every line that matches the status wording search (665 lines; this report originally said 663, corrected in the audit-two completion pass of 2026-12-06). It also holds the cross-reference of defect identifiers DD-1 to DD-14 and R3-1 to R3-13 to the files that mention them. `tools/nsal-check.sh occurrence` (part of `all`) runs `verify`, which fails on an unregistered or vanished occurrence, a missing, extra or duplicate path, an empty tracked file, malformed tracked JSON, and a defect identifier outside the two ranges.

What was read, and what was not. Classification is rule-based (by file treatment and line pattern). I read by hand the matched lines of the current documents (129 lines), the CLA mechanism files and every file edited in rounds 1 and 2. I did not read all 106 earlier-tracked files line by line; the rest are classified by rule only. This record does not claim a full manual read.

Findings from the manual read: the `legal/CROSS-REPO-MATRIX.md` rows were stale and are now labeled a historical snapshot. The line in `legal/RELEASE-READINESS.md` that states "not published" sits inside a historical record of the website state and is correct as history. The other current-document lines are correct or are genuinely open: pool definition details, Decisions 1 and 2, outside-reader review, no backup and no signing key.

Negative tests added: broken relative link, missing file, empty file, malformed JSON, duplicate path, ghost path, new unreviewed occurrence, vanished occurrence and a stray defect identifier. Repository files are Markdown, shell, Python and JSON; no YAML is tracked outside `.github/` workflows.

## I. Manual read, status of audit two (2026-12-06, after PR #48)

Read in full by hand so far: README.md, ADOPTION.md, COMPLIANCE-GUIDE.md, COMMERCIAL-LICENSE.md, CLA.md, CODE_OF_CONDUCT.md, CONTRIBUTING.md, COPYRIGHT-AND-ATTRIBUTION.md, FAQ.md, NSAL-CREDITS.md, PATENT-POLICY.md, REDISTRIBUTION-GUIDE.md, SECURITY.md, TRADEMARK-POLICY.md, VERSIONING.md, every file under .github/, and the first part of docs/. Stale items found and fixed: README.md (a sentence about RC5 not being final), TRADEMARK-POLICY.md and COMPLIANCE-GUIDE.md (logo condition described as RC5 only), VERSIONING.md (tags "protected once rulesets are enabled" although the ruleset exists), legal/RISK-REGISTER.md R7 ("not active"), and the `cla` required-check wording in six records after the owner's ruleset change.

NOT yet read line by line: the rest of docs/, examples/, templates/, the legal/ analysis and historical records, CHANGELOG.md older entries, tools/ and tests/ (their behavior is covered by the 437 fixtures, not by reading), the license texts (checksum-pinned) and the generated register. Audit two is therefore PARTIAL and this section does not claim a full read.

## Section J: second audit completed by a full manual read (2026-12-06)

The owner asked for the master directive to be re-checked line by line and for the second audit to be completed by reading every tracked file, not by search alone.

Method: every tracked file (109 files) was read line by line on 2026-12-06 (about 8:00 to 9:30 AM PST) from a clean clone of main `598bb41` plus the working tree of this pass. The five pinned license texts (LICENSE, rc5/LICENSE, rc4/LICENSE, rc3/LICENSE, versions/rc2/LICENSE) were verified by SHA-256 against [CHECKSUMS.txt](CHECKSUMS.txt) through the checker instead of a line re-read, as their integrity treatment requires. The generated register files (occurrence-register.json, OCCURRENCE-REGISTER.md) were verified by `python3 tools/occurrence-register.py verify .` instead of a line re-read, as their generation record states.

Findings of the read, all corrected in this pass:

- RISK-REGISTER.md rows R1, R2, R5, R6, R8, R15 and R16 still carried premises from before the recorded legal-review and ownership-verification milestones. The rows now record the owner-sourced completion records with their source and keep the risks that remain open (R15 stays open for the court test only; R16 stays open as a policy risk). R11 gained the `cla` required-check sentence.
- LEGAL-DECISIONS.md: the D6 summary and record still said the CLA process is not active and no record exists, stale since the Decision 3 activation of 2026-12-05; the D14 summary, status and license-text lines still named RC4 as the operative license. Both records now state the final NSAL 1.0 identity and the active acceptance check. The "Evidence required to close it" lines stay as the record format of their decision entries.
- SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md line about legal review still said no lawyer has reviewed the license; it now records the owner-sourced legal-review milestone and keeps the standing rule that new obligations need review. The owner waiver sentence is unchanged.
- DRAFTING-DEFECTS.md summary line still said the items stay subject to counsel confirmation; it now records the owner-sourced legal-review record. The sentence "No defect is marked RESOLVED WITH EVIDENCE" stays: the review record is owner-sourced, and this repository did not conduct the review.
- FILE-AUDIT-MATRIX.md still recorded 106 tracked files and main `033a3f5`; it now records 109 files (the three occurrence-register files added in #48 now have rows), recomputed numeric columns, and main `598bb41`.
- templates/commercial-agreement.txt still said "version 1.0 RC3"; now "version 1.0". The sentence "No lawyer has reviewed it." stays: the template is not the license text and no review of the template is recorded.
- templates/cla-acceptance-record.schema.json and tools/cla-record-check.py still said the process is not active; both now record the active acceptance check for new submissions since 2026-12-05.
- tools/make-release-archive.sh still built an "RC5" named archive; it now builds `NSAL-1.0-source-<short commit>.tar.gz`, and docs/release-artifacts.md and FULL-REPOSITORY-AUDIT.md name it accordingly.
- GOVERNANCE.md: the main row, the branch count (49), the #44 and #49 rows and the remaining-gaps line (required checks are done) are synchronized; the patch-34 row is added.

Left as is, with reasons:

- Documentation H1 labels "(NSAL 1.0 RC3)" on older docs are explained by their version notes and are historical section labels, not current version claims.
- The public website still serves the RC4 text at the time of this pass (the site redeploy is the owner's action, recorded in RELEASE-READINESS-RC4-HISTORICAL.md); no repository file claims the site serves 1.0.
- The `cla` required check is recorded from the settings page and the rulesets API; its enforcement has not been tested with a real failing pull request, and no file claims it has been.
