# Maintainer merge checklist for external contributions (proposal, not active)

Use for every pull request from someone other than the owner. See [docs/cla-acceptance-process.md](../docs/cla-acceptance-process.md).

- [ ] Contribution type decided: NSAL only, or CLA (never assume CLA).
- [ ] Nothing in the pull request is third-party code without its license and notice (CLA.md Section 2).
- [ ] If CLA: a valid private acceptance record exists for this contributor, the CLA version and checksum at the base commit, and a scope covering this contribution.
- [ ] If CLA and the contributor acts for an employer or client: authority evidence reference is present.
- [ ] If no valid record: the change is merged as NSAL only, or declined (LICENSE 6.3). The CLA relicensing rights are not claimed.
- [ ] The change does not alter LICENSE, CLA.md or commercial terms without the review in GOVERNANCE.md.
- [ ] The private record ID is noted privately. No personal data in the pull request.
- [ ] Validator run on the repository (`bash tools/nsal-check.sh all .`).
