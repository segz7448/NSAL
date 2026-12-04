# NSAL RC3 final audit report

Status: local working draft. Not committed, not pushed, not a release. Not legal advice.

- Starting commit: e9c18cb8cf0cefc38bc1e7c7e2886bc83e737e58 (main).
- Operative license text changed: **No.**
- Root LICENSE and rc3/LICENSE byte-identical: **Yes** (sha256 602cc2ecf25ad1d9c3f36752b030515b04c9f2f3483453a1c6cf63dab1d394bc).
- RC2 unchanged: **Yes** (sha256 811b9ccb6712e09d9da153b09412b9abe3d50db4b554de5b0ad865b02ecaa3c6).
- CLA acceptance process implemented: **No.** Proposal only (docs/cla-acceptance-process.md). CLA.md remains a draft, not in force.
- Release gates: all FAIL or PARTIAL, none PASS (legal/RELEASE-READINESS.md).
- Owner decisions D1 to D14 remain open. D15 is recorded from the owner's message. Nothing was marked DECIDED without the owner.
- Missing external evidence: ownership evidence, legal review, trademark clearance, signing key, branch-protection bypass list (not visible unauthenticated), reference copies of MIT and Apache (the references/ folder does not exist).
- CI: https://github.com/segz7448/NSAL/actions/runs/47336051728 (run on the starting commit only; local changes have not run in CI).
- Tests run locally: tools/nsal-check.sh all (no failures), tests/run-tests.sh (85 passed, 0 failed).
- Stale branches directive-v2 and phase6-governance left alone. NASL untouched.

See legal/FULL-REPOSITORY-AUDIT.md for the file inventory and CHANGELOG.md for the change list.
