# Governance

Publisher and copyright holder: Nova Inc.

## Release checklist (NSAL 1.0)

- [ ] Legal review completed by a qualified lawyer
- [ ] Approval by the copyright holder
- [ ] Final document verification (placeholders, links, version references)
- [ ] Repository review
- [ ] Version tag `nsal-1.0` created
- [ ] Public announcement

None of these are complete yet. NSAL 1.0 must not be presented as a legally approved standard until they are.

## Recommended GitHub settings

Status of every item: **recommended, not configured or verified** unless a dated note below says otherwise.

| Area | Recommendation |
|---|---|
| Branch protection | Protect `main`: require pull requests, 1+ approval, no force push, no deletion |
| LICENSE changes | CODEOWNERS entry requiring copyright holder review of `LICENSE`, `CLA.md` |
| 2FA | Required for all maintainers and org members |
| Release tags | Protect `nsal-*` tags with a tag ruleset |
| Signed releases | Sign tags and commits (GPG or SSH) |
| Dependabot | Enable for GitHub Actions if workflows are added |
| Secret scanning | Enable with push protection |
| Vulnerability reporting | Enable private vulnerability reporting |
| Backup | Keep an offline archive of each tagged release and a mirror clone |
| Release archival | Attach a source archive and checksum to each release |
