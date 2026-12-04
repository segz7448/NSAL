# Changelog

All NSAL versions are Release Candidates until legal review and Nova Inc. approval are recorded. No release has been published and no tag exists.

## [Unreleased] - NSAL brand identity pass (2026-12-04, not a release, not approved)

Based on main at `0ba142b` (PR #12, CI run https://github.com/segz7448/NSAL/actions/runs/47409313942, success). This entry records the review round 3 CI result, which the previous pass could not record for its own commit. **The operative RC3 license text was not changed.** `LICENSE`, `rc3/LICENSE` and `versions/rc2/LICENSE` keep their recorded checksums.

- Visual identity: `assets/nova-inc-logo.svg`, the animated NOVA INC. logo supplied by the owner on 2026-12-04 over iMessage as the recognizable visual identity of the license. The embedded c2pa metadata block is kept as supplied. One repair was needed: the message used non-breaking spaces for indentation, including inside a tag, which made the SVG ill-formed XML that no XML-conformant renderer would display; they were normalized to ASCII spaces. No other change to the artwork. No trademark registration or legal clearance is claimed for the logo.
- README: the logo appears immediately under the main title, before the introduction, and immediately under a new `## License` section, before the license name and explanation (the README had no License section; one was added to carry the requested placement). No SVG or logo markup was added to `LICENSE`, `rc3/LICENSE` or `versions/rc2/LICENSE`, so GitHub license detection is unaffected.
- Adoption instructions: ADOPTION.md step 9 and docs/adoption-standard.md "Brand identity (optional)" carry a copyable snippet that references the logo by its raw URL on the main branch, for adopters to place under their own README `## License` heading. Optional, not a license condition; it does not make Nova a party to an adopter's project or imply endorsement.
- TRADEMARK-POLICY.md records the logo as an unregistered mark (owner-declared, not independently verified) and states that no trademark rights in it are granted. legal/LEGAL-DECISIONS.md D14 inventory gains the assets category. GOVERNANCE.md records the owner's deletion of the transient `nsal-review3` and `nsal-review3-sync` branches.
- Validator: new `brand` check (asset present, well-formed SVG without registration claims, animation present, README placements under the title and the License heading, adoption snippet present, no SVG in any LICENSE file). `review3` now expects the current verification to record main 0ba142b and CI run 47409313942. 7 new fixtures (207 of 207 passed locally).
- legal/FINAL-AUDIT-REPORT.md: Current verification records main 0ba142b, CI run 47409313942 and 200 of 200 fixtures; the 7f54fc4 record moved to a historical subsection. legal/FULL-REPOSITORY-AUDIT.md: 78 files, logo row added.
- CI result of this commit is recorded after it lands.

## [Unreleased] - NSAL RC3 owner decision pass (2026-12-04, not a release, not approved)

Based on main at `29a073f` (PR #9, CI run https://github.com/segz7448/NSAL/actions/runs/47380989429, success). Owner instructions: ownership belongs to Nova Inc.; complete the license decisions; no lawyer; governing law is Delaware law plus United States federal law with exclusive Delaware courts, and no additional forum. This pass cannot record its own CI result; it is recorded after it lands.

- Review round 3 sync (2026-12-04, no change to LICENSE, rc3/LICENSE or versions/rc2/LICENSE): GOVERNANCE branch inventory now lists eleven non-main branches including nsal-docs-sync and main 7f54fc4; the `check` status check is now required on protect-main (read back through the rules API); legal/FINAL-AUDIT-REPORT.md current verification records main 7f54fc4, CI run 47398317256 and 185 fixtures, with ddd2f02 kept as history; README and legal/AUDIT-PACKAGE.md refer to D0 to D15; commercial agreement template section 7 matches NSAL 7.2 (Licensor or Contributor, cross-claims and counterclaims) and section 12 does not reopen arbitration for Nova-owned projects (D5); D14 and NOTICE distinguish RC3 Section 11.1 from RC2 Section 12; tools/cla-record-check.py rejects whitespace-only values. Validator: new review3 check and 15 new fixtures (200 of 200 passed locally). CI result of this commit is recorded after it lands.
- Documentation, template, validator and code sync after the owner's review of 2026-12-04 (no change to LICENSE, rc3/LICENSE or versions/rc2/LICENSE; the CLA is still not active). Documents: README scenario line now says 43 clear, 9 not clear or partly clear (it said 13); legal/RELEASE-READINESS.md reconciled with the registers, with a current position table and the real blockers; legal/LEGAL-DECISIONS.md D5, D6, D9 and D14 rewritten to the decided state (D14 explains Section 11.1); legal/FINAL-AUDIT-REPORT.md gains a Current verification section (main ddd2f02, CI run 47389812342, 129 of 129 local tests, LICENSE checksum) and the older records are labelled historical; legal/LEGAL-REVIEW.md, decisions/0003, legal/COMMERCIAL-BOUNDARY-ANALYSIS.md, legal/RISK-REGISTER.md, FAQ, OWNERSHIP-EVIDENCE, RC2-TO-RC3 and others no longer present pre-decision wording as current; GOVERNANCE.md branch inventory lists all ten merged PR branches. New templates/commercial-agreement.txt: a draft Commercial Agreement template, not legally reviewed, consistent with Sections 3.2 to 3.4, 7.1 (patent permission stated), 9.8 and 12.3. Code: tools/cla-record-check.py validates field types first (named errors instead of TypeError) and reports a missing or unreadable --cla file. Validator: `registers` checks the README, Result line and table counts for clear and not-clear scenarios and checks gate statuses and blocking dependencies against the decisions; new checks `stalestatus`, `currentwording` and `template`; `staleci` checks the Current verification section (commit, run on the same row, LICENSE checksum, counts, historical labels, with an optional NSAL_ONLINE=1 comparison against the GitHub API; offline it checks the report text only); `historical` covers two more files. 56 new fixtures (185 in total).
- **The operative RC3 license text changed.** 1.10: donations and sponsorship without consideration in return are not Commercial Use (D9). 1.13: "affiliated organizations" defined by control (R3-10). 6.1: a license granted under it ends only under Section 9 (R3-2). 9.1: names Section 5.4 (R3-11). 7.3 and 12.7: open-decision notes removed. templates/copyright-notice.txt: optional dispute resolution field (R3-12). RC2 is unchanged.
- RC3 candidate LICENSE SHA-256 (amended 2026-12-04, not a release, not approved): `a372979b73c14c24e97bc1cdc53382f2bdfe4a4ac4d38013082049c92ea53d6f`. Root `LICENSE` and `rc3/LICENSE` are byte-identical. The earlier entry below keeps the previous hash as history.
- legal/LEGAL-DECISIONS.md: D1 and D2 are owner declarations (not independently verified, no entity details invented); D3 to D14 decided (D3, D4: Delaware law and exclusive Delaware courts, stated in NOTICE; D5 courts; D6 process adopted, not active; D7 as drafted; D8 and D9 Alternative A; D10 narrow trigger; D11 as drafted; D12 proceed at the owner's risk, nothing claimed; D13 repository owner is legal maintainer and release approver, no second reviewer; D14 every file under NSAL). Counsel review waived by the owner.
- legal/DRAFTING-DEFECTS.md: R3-1 to R3-13 and DD-8 closed by owner decision; DD-10 decided. Not "resolved with evidence".
- NOTICE, README, FAQ, CLA, COMMERCIAL-LICENSE, GOVERNANCE, CODEOWNERS and the explanation and analysis documents updated to the decided readings.
- tools/nsal-check.sh and tests/run-tests.sh: the registers check now expects all 16 decisions DECIDED and each R3 row closed; the D12 check expects DECIDED by owner instruction with the preliminary-searches wording.
- Later owner declaration the same day: Nova Inc. is the only owner and the only party claiming the Nova and NSAL names and marks; recorded as an owner declaration in NOTICE, the decision register (D1, D2), OWNERSHIP-EVIDENCE, TRADEMARK-RESEARCH, TRADEMARK-POLICY, COPYRIGHT-AND-ATTRIBUTION and GOVERNANCE; not independently verified, no registration or clearance claimed; the dead NSAL.COM application finding (serial 75875933) stays recorded.
- Not done, nothing claimed: legal review, independent ownership verification, trademark clearance, CLA activation, signing, release.

## [Unreleased] - NSAL RC3 correction pass after the strict pass (2026-12-04, not a release, not approved)

Based on main at `eca7f90` (strict pass, CI run https://github.com/segz7448/NSAL/actions/runs/47372452062, success). **The operative RC3 license text was not changed.** `LICENSE`, `rc3/LICENSE` and `versions/rc2/LICENSE` keep their recorded checksums. Landed as PR #7, squash commit `02ef886b345ca9228d965ef917053e0fbe65ca77`, CI run https://github.com/segz7448/NSAL/actions/runs/47376148302 (success). The PR SHA run was https://github.com/segz7448/NSAL/actions/runs/47375912555 (success).

The Task 12 line-by-line read of every remaining document landed as PR #8, squash commit `b596bcf26ba477e4eb82cbc9868453f21eb658b6`, CI run https://github.com/segz7448/NSAL/actions/runs/47379281825 (success). The PR SHA run was https://github.com/segz7448/NSAL/actions/runs/47379084397 (success). After it landed, the owner deleted the junk remote branch `nsal-rc3-audit` (2026-12-04); the branch inventories in GOVERNANCE.md and legal/FULL-REPOSITORY-AUDIT.md and the current-verification table in legal/FINAL-AUDIT-REPORT.md were updated to match.

- README: the legal documents section now names the root `LICENSE` as the controlling RC3 text; `rc3/LICENSE` is a preserved byte-identical copy; RC2 stays historical. Validator check `canonical`.
- legal/LEGAL-DECISIONS.md: the D12 row now says preliminary web searches are recorded and official register searches and professional clearance are not completed (status OPEN). Each of D1 to D14 has an "Evidence required to close it" line. D14 has an inventory of repository materials. No decision was made. Validator check `statusclaims`.
- legal/TRADEMARK-RESEARCH.md: jurisdictions and databases searched and not searched, with dates; copyright and trademark ownership separated.
- legal/FINAL-AUDIT-REPORT.md: new section "Audit publication and current verification"; stale "local until push" and "has not run in CI" wording replaced with the recorded state. legal/FULL-REPOSITORY-AUDIT.md: current file count recorded separately from the historical heading counts; rulesets, runs and branches re-read. Validator checks `staleci` and `inventory`.
- legal/DRAFTING-DEFECTS.md: new findings R3-11 (5.4 against 9.1), R3-12 (12.1 against the notice template), R3-13 (7.1 patent grant and Commercial Agreements). Counts updated to 13 R3 findings in the validator and every document. legal/LEGAL-REVIEW.md lists the three questions for counsel.
- COMMERCIAL-LICENSE.md: patent permission paragraph (R3-13) and adopter steps for a changed Licensor contact (R3-9). Documentation only.
- .github/workflows/documentation-check.yml: fetches the exact `github.sha` and checks `HEAD` equals it; the validator `workflow` check enforces this.
- tools/cla-record-check.py: output names the checks that ran and what was not verified; `--mode enforce` requires `--cla` and `--merge-time`; `--compare` reports duplicate and conflicting records. The CLA process is still a proposal and is not active.

## [Unreleased] - NSAL RC3 full audit and correction pass 2026-12-04 (local, not a release, not approved)

Starting commit `e9c18cb8cf0cefc38bc1e7c7e2886bc83e737e58` (main). **The operative RC3 license text was not changed.** Root `LICENSE` and `rc3/LICENSE` remain byte-identical (RC3 checksum unchanged, recorded below). `versions/rc2/LICENSE` is unchanged. No tag, no release, no repository setting changed.

- Added: legal/FULL-REPOSITORY-AUDIT.md (file inventory), legal/COMMERCIAL-BOUNDARY-ANALYSIS.md, legal/INTEROPERABILITY-AND-REDISTRIBUTION.md, legal/CONTRIBUTION-ANALYSIS.md, legal/TRADEMARK-RESEARCH.md (preliminary, not clearance), legal/CHECKSUMS.txt (pinned checksums), legal/FINAL-AUDIT-REPORT.md, docs/cla-acceptance-process.md (proposal, NOT ACTIVE), templates/cla-acceptance-record.schema.json, templates/maintainer-merge-checklist.md, tools/cla-record-check.py, examples/use-cases.md.
- Reconciled: legal/DRAFTING-DEFECTS.md (heading now covers R3-10; statuses with evidence), legal/LEGAL-DECISIONS.md (full records for D1 to D15; no status changed), legal/RELEASE-READINESS.md (evidence, remaining action, role, dependency; no gate passed), legal/OWNERSHIP-EVIDENCE.md, legal/LICENSE-COMPATIBILITY.md (pair template, all NOT ASSESSED), legal/THIRD-PARTY-LICENSES.md.
- Corrected: README (contribution row, qualified publisher, new sections), CONTRIBUTING (no longer says no outside contribution is ever merged), CLA.md (flags unverified grantee, acceptance process described as proposal; grant not weakened), NOTICE, FAQ, COMMERCIAL-LICENSE (process, contact change), GOVERNANCE (rulesets re-read through the public API, review controls proposal), docs/release-integrity.md, docs/contributor-rights.md ("five" things), docs/commercial-use-matrix.md (row 34b), CODEOWNERS, historical banners on legal/SCENARIOS.md and SCENARIOS-v1.md, workflow timeout.
- Validator: new checks for identity, claims, CLA status, registers, pinned checksums, workflow safety, anchors, historical labels. tests/run-tests.sh now checks the reason for each failure (85 fixtures).
- Strict compliance pass (local, after the audit merge): new validator check `consistency` (Evaluation period against LICENSE 1.13, contradictory commercial claims, copyright year and holder), 4 new fixtures, a full Part 17 final report (legal/FINAL-AUDIT-REPORT.md) and an inventory that counts the starting files and the created files separately. The operative text is still unchanged.
- Not done: CLA process activation, signing key, backup mirror, ownership evidence, trademark clearance, legal review. Nothing was invented.

## [1.0-rc3 root swap] - 2026-12-04 (still not a release, not approved)

Owner decision: RC3 becomes the root `LICENSE` (ADR 0003 outcome). The root `LICENSE` is now byte-identical to `rc3/LICENSE` (same SHA-256 as the RC3 candidate entry below). RC2 stays at `versions/rc2/LICENSE`, unedited, and its checksum guard moved there. `tools/nsal-check.sh` and `tests/run-tests.sh` were updated. No tag, no release.

## [1.0-rc3] - 2026-12-04 (candidate draft, not a release, not approved)

Starting commit `e2ad93bb08a69751f5f3ea7adce49b12fd47a186` (main). RC2 is the historical baseline: root `LICENSE` is **not edited** and is also preserved at `versions/rc2/LICENSE`. RC3 is added at `rc3/LICENSE` (ADR 0003).

- Owner decision recorded (D15, ADR 0002): MIT License and Apache License 2.0 are the two principal drafting foundations. GPL 3.0, PolyForm and Business Source License are not. NSAL is independently written, not dual licensed, and does not import MIT or Apache commercial permission.
- RC3 license text: universal (no Licensor named), 15 definitions, per-holder copyright grant, activity-based Commercial Use, Permitted Personal Learning, Evaluation limits, Commercial Agreement rules, redistribution with Object Form, ownership split by Copyright Holder, contributions, Apache-style patent grant with a narrow trigger, trademarks, termination with cure and written reinstatement, MIT and Apache style warranty and liability, general terms (adopter-specific governing law, proposal for counsel).
- RC3 candidate LICENSE SHA-256 (not a release, not approved): `602cc2ecf25ad1d9c3f36752b030515b04c9f2f3483453a1c6cf63dab1d394bc`.
- Added: legal/RC2-TO-RC3.md, legal/SCENARIOS-RC3.md (52 scenarios), legal/OWNERSHIP-EVIDENCE.md, docs/copyright-ownership.md, decisions/0002 and 0003, templates/cla-acceptance-record.md, tests/run-tests.sh.
- Rewritten: legal/DRAFTING-DEFECTS.md (DD-1 to DD-14 closure table plus R3-1 to R3-10), legal/LEGAL-DECISIONS.md (D15 added, D8 to D10 alternatives), legal/COMPARATIVE-ANALYSIS.md (MIT and Apache primary, official texts read 2026-12-04), legal/LICENSE-COMPATIBILITY.md, CLA.md, docs/commercial-use-matrix.md (35 rows), tools/nsal-check.sh (new checks), documentation-check workflow.
- Updated for consistency: README, FAQ, ADOPTION, COMMERCIAL-LICENSE, CONTRIBUTING, VERSIONING, NOTICE, COPYRIGHT-AND-ATTRIBUTION, REDISTRIBUTION-GUIDE, PATENT-POLICY, TRADEMARK-POLICY, COMPLIANCE-GUIDE, GOVERNANCE, docs/*, legal/* and templates.
- Validator fix: the notice check no longer reads the template placeholder in LICENSE as the holder before reading NOTICE.
- No defect is marked resolved. No decision D1 to D14 was changed.

## [Unreleased] - directive pass 2026-12-04 (merged as PR #2, not a release)

Starting commit `1285a7aca1f3ab32c1263527c34086246fb9152f`. LICENSE rc2 was **not** edited.

- Added: legal/BASELINE-REPORT, GAP-ANALYSIS, DRAFTING-DEFECTS (DD-1 to DD-14), COMPARATIVE-ANALYSIS, RISK-REGISTER, RELEASE-READINESS (gates A to L), AUDIT-PACKAGE; docs/ (commercial-use-matrix, adoption-standard, contributor-rights, legal-architecture, enforcement-model, international-considerations, release-integrity, security-standard); PATENT-POLICY, TRADEMARK-POLICY, REDISTRIBUTION-GUIDE, COPYRIGHT-AND-ATTRIBUTION, COMPLIANCE-GUIDE; decisions/0001; tools/nsal-check.sh.
- Changed: legal/SCENARIOS.md now has 32 scenarios (old 23-row table kept as SCENARIOS-v1.md); CLA.md pointed to D4 for relicensing, corrected to D7; README links; workflow runs nsal-check.
- Tests run on the branch: see the pull request description.

## [1.0-rc2] - 2026-12-04 (not a release)

Rework of the original candidate (preserved in Git history at commit `bc7f50143a13135fd7e49ce3f77f65ca7aa7b6b7`).

- LICENSE rewritten: independent-adopter model, separated permissions, defined Commercial Use, ownership of modifications, limited patent license with termination, trademark section, termination with cure and reinstatement, statutory carve-out in disclaimer, authenticity clause. Governing law left open and flagged.
- Replaced placeholder commercial contact with osh@novamail.store for Nova-owned projects only.
- CLA rewritten as a license, not an assignment, with explicit commercial relicensing disclosure and no acceptance mechanism yet.
- Candidate LICENSE SHA-256 (rc2, not a release, not approved): `811b9ccb6712e09d9da153b09412b9abe3d50db4b554de5b0ad865b02ecaa3c6`. It is the checksum of the file at commit `794f27b848c163705f7f8735a8ab9e637d8c8191`, checked from a fresh clone. A checksum shows text equality only.
- Added NOTICE, CODE_OF_CONDUCT, templates/, legal/ documents, CODEOWNERS, documentation-check workflow, documentation issue template.

## [1.0-rc1] - 2026-12-04 (superseded)

Initial candidate and repository structure. Superseded by rc2 because it contradicted its own ownership model and had undefined terms (Commercial Use too broad, no patent or trademark terms).
