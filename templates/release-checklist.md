# Release checklist (per NSAL version)

Do not tag or publish until every gate is checked and recorded with date and approver.

- [ ] GATE 1: Legal text completed
- [ ] GATE 2: Ownership verified
- [ ] GATE 3: Commercial terms verified
- [ ] GATE 4: Contributor framework reviewed
- [ ] GATE 5: Legal audit completed
- [ ] GATE 6: Governing law and venue decided
- [ ] GATE 7: Documentation consistency passed
- [ ] GATE 8: Repository security configured
- [ ] GATE 9: Release integrity verified
- [ ] GATE 10: Nova Inc. approves publication

Then: freeze text; record approval; record source commit SHA; create protected tag `nsal-X.Y`; sign if signing works; `sha256sum` of the final license file; attach documents; publish notes; archive the exact text; update CHANGELOG and docs; announce.
Corrections ship as a new version, never an edited tag.

## Mapping to the directive's gates A to L

The ten gates above are the original checklist. The directive's gates A to L are assessed in [legal/RELEASE-READINESS.md](../legal/RELEASE-READINESS.md). Both must pass. The current result of each gate is in that file.
