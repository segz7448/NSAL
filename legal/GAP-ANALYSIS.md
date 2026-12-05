> Historical gap analysis of RC2. Kept unchanged below. RC3 changes: see legal/RC2-TO-RC3.md and legal/DRAFTING-DEFECTS.md.

# Gap analysis against the master engineering directive

Status words: **Implemented and verified**, **Implemented, not fully verified**, **Partial**, **Not implemented**, **Blocked by missing information**, **Requires legal review**. A document that mentions a requirement is not counted as complete.

| Dir. section | Requirement | Status | Evidence / gap |
|---|---|---|---|
| 2 | Preserve existing build, baseline, SHA, isolated branches | Implemented and verified | [BASELINE-REPORT.md](BASELINE-REPORT.md); work on branch `directive-v2`; rc2 LICENSE untouched ([ADR 0001](../decisions/0001-keep-rc2-license-text.md)). |
| 3 | Legal research and comparison | Partial | [COMPARATIVE-ANALYSIS.md](COMPARATIVE-ANALYSIS.md). Four sources fetched; the rest rests on prior knowledge. No statutes or case law reviewed. Requires legal review. |
| 4 | Core philosophy in text | Implemented, not fully verified | LICENSE Sections 2 and 3; DD-1 to DD-3 open. |
| 5 | Commercial rights framework and examples | Partial | [docs/commercial-use-matrix.md](../docs/commercial-use-matrix.md) (27 rows); rows marked Open. No agreement template (D-open). |
| 6 | Independent adoption | Implemented, not fully verified | [docs/adoption-standard.md](../docs/adoption-standard.md), ADOPTION.md, templates. DD-9 open. |
| 7 | Copyright, derivatives, modifications | Partial | LICENSE 6; [COPYRIGHT-AND-ATTRIBUTION.md](../COPYRIGHT-AND-ATTRIBUTION.md); DD-4. |
| 8 | Contributor rights and acceptance process | Partial | [docs/contributor-rights.md](../docs/contributor-rights.md), CLA.md. No acceptance mechanism (D6). |
| 9 | Patent protection | Requires legal review | LICENSE 8; [PATENT-POLICY.md](../PATENT-POLICY.md); DD-7. |
| 10 | Trademark | Blocked by missing information | [TRADEMARK-POLICY.md](../TRADEMARK-POLICY.md); ownership and clearance unknown (D2, D12). |
| 11 | Redistribution and downstream | Partial | [REDISTRIBUTION-GUIDE.md](../REDISTRIBUTION-GUIDE.md); binaries (DD-5). |
| 12 | Termination, cure, reinstatement | Requires legal review | LICENSE 10; [docs/enforcement-model.md](../docs/enforcement-model.md); DD-12. |
| 13 | Warranties and liability | Requires legal review | LICENSE 11 as drafted. No indemnification clause (deliberately none; not decided by owner). |
| 14 | Privacy, data, security boundaries | Implemented, not fully verified | [COMPLIANCE-GUIDE.md](../COMPLIANCE-GUIDE.md). |
| 15 | Jurisdiction | Blocked by missing information | [docs/international-considerations.md](../docs/international-considerations.md); D1, D3 to D5. Nothing invented. |
| 16 | Document architecture | Partial | Created: PATENT-POLICY, TRADEMARK-POLICY, REDISTRIBUTION-GUIDE, COMPLIANCE-GUIDE, COPYRIGHT-AND-ATTRIBUTION, docs/*, decisions/. Not created, with reason: CONTRIBUTOR-AGREEMENT.md and CONTRIBUTOR-GUIDE.md (CLA.md and CONTRIBUTING.md already serve; a copy would duplicate legal terms), COMMERCIAL-LICENSING.md (COMMERCIAL-LICENSE.md exists). |
| 17 | Repository security | Partial | [GOVERNANCE.md](../GOVERNANCE.md) status table (verified 2026-12-04 by the earlier pass); [docs/security-standard.md](../docs/security-standard.md). Not enabled: approvals, signing, backup. The `check` status check has been required since 2026-12-04 (see GOVERNANCE.md). |
| 18 | Release integrity | Partial | [docs/release-integrity.md](../docs/release-integrity.md) is a design. No tag, no signature. |
| 19 | Versioning and change control | Partial | VERSIONING.md. No amendment process or migration guide yet. |
| 20 | Governance | Partial | GOVERNANCE.md. Adopter recognition and compatibility verification are only the self-declared checklist. |
| 21 | Validation tooling | Implemented and verified (limited) | `tools/nsal-check.sh`; see test results in CHANGELOG. |
| 22 | Scenario testing | Implemented, not fully verified | [SCENARIOS.md](SCENARIOS.md), 32 scenarios, internal. |
| 23 | README presentation | Partial | README is accurate but short; links to the new documents added. |
| 24 | SECURITY.md | Implemented, not fully verified | Exists; not rewritten in this pass. |
| 25 | Audit package | Implemented, not fully verified | [AUDIT-PACKAGE.md](AUDIT-PACKAGE.md). |
| 26 | Testing | Partial | See CHANGELOG test log. No GPG or signature tests because none exist. |
| 27 | Gates A to L | Implemented and verified | [RELEASE-READINESS.md](RELEASE-READINESS.md). Most gates FAIL. |
| 28 | Deliverables | Partial | Listed above. |
| 29 | Execution report | Implemented | Delivered to the owner in chat, mirrored in the CHANGELOG. |
| 30 | Operating principles | Followed | No release, no tag, no signing claim, no external-registry or identifier claim, no invented law or entity. |
