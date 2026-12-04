# ADR 0003: where RC3 lives while it is a draft

Status: proposed with the RC3 pull request. The owner confirms or changes it at merge.

- RC2 remains the root `LICENSE` and is also preserved at `versions/rc2/LICENSE` (sha256 `811b9ccb6712e09d9da153b09412b9abe3d50db4b554de5b0ad865b02ecaa3c6`).
- RC3 is at `rc3/LICENSE`. It is a candidate, not a release. No tag exists.
- The workflow still verifies the root LICENSE against the recorded RC2 checksum and separately verifies `rc3/LICENSE` against the RC3 checksum recorded in CHANGELOG.md.
- Making RC3 the root `LICENSE` is a separate owner decision. It would be a new commit that moves the RC2 checksum guard to `versions/rc2/LICENSE`. History is never rewritten and the published rc2 text is never edited.
