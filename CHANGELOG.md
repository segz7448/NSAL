# Changelog

All NSAL versions are Release Candidates until legal review and Nova Inc. approval are recorded. No release has been published and no tag exists.

## [Unreleased] - directive pass 2026-12-04 (not a release, LICENSE unchanged)

Starting commit `1285a7aca1f3ab32c1263527c34086246fb9152f`. LICENSE rc2 was **not** edited, so its recorded checksum is still valid.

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
