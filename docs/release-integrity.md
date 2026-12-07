# Release integrity system

Status: **signing designed, not used.** Tag `nsal-1.0` and the unsigned GitHub release NSAL 1.0 exist (2026-12-05); no signature exists.

Owner decision (2026-12-05, message phonemsg-01M94C6MHWA78XZWJC9FQRGTK5): the owner accepted publishing NSAL 1.0 with checksums only, without a signature key. NSAL 1.0 shipped as an unsigned, integrity-only release on 2026-12-05: `SHA256SUMS` plus the pinned checksums in [CHANGELOG.md](../CHANGELOG.md) and [legal/CHECKSUMS.txt](../legal/CHECKSUMS.txt). The signing sections below stay as the procedure for any future signed release; for NSAL 1.0 the signature steps are waived by this decision, and no authenticity beyond the repository's own records is claimed.

## What each official release must have

Version number; release date; immutable tag `nsal-X.Y` on the protected tag ruleset; the source commit SHA; changelog entry; release notes; LICENSE text; SHA-256 checksum file; signature where it works; verification instructions; recorded approval; recorded legal review status (completed milestone, see legal/LEGAL-REVIEW.md).

## Integrity versus authentication

- **Integrity:** a SHA-256 shows your copy equals the recorded file. If an attacker also alters the record, it proves nothing.
- **Authentication:** a signature (GPG or Sigstore) shows the key holder signed it. It is only as good as how you learned that key. No signing key exists yet, so authenticity of a release cannot yet be shown.

## Signing options

| Option | Good | Limit |
|---|---|---|
| GPG signed tags | Widely understood. Offline key possible. | Key management; the public key must be published and verified out of band. |
| Sigstore (keyless, GitHub OIDC) | No long-lived key. Signature logged publicly. | Needs a workflow with `id-token: write` and a third-party action pinned by SHA, and it proves the GitHub identity, not the legal approval. |
| GitHub immutable releases | Platform-level immutability: once a release is published under the setting, its assets cannot be added, replaced or deleted and its tag cannot be moved or deleted while the release exists; title and notes stay editable. | Verified 2026-12-06 through the GitHub releases API: the published NSAL 1.0 release object reports `immutable: false`. The `protect-release-tags` ruleset protects the tag, which is a different property and does not make the release object immutable. The repository setting is not enabled; GitHub applies immutability to releases published after enabling and does not convert the already published NSAL 1.0 release. Enabling it for future releases is an owner decision and is recorded here as an option, not as enabled. |

Choice is open. Do not claim any of these is in place.

## Release procedure

1. Every gate in [legal/RELEASE-READINESS.md](../legal/RELEASE-READINESS.md) passed or formally waived by the owner in writing.
2. Freeze text. Record the commit SHA and the `sha256sum` value of the license file.
3. Create the tag only on the owner's explicit instruction.
4. Sign, if a key exists. Attach `SHA256SUMS` and verify from a fresh clone.
5. If the owner has enabled GitHub immutable releases for the repository, create the release as a draft, attach every asset, verify the checksums, then publish; after publication the API is re-read and the release's `immutable` flag is recorded in [legal/RELEASE-READINESS.md](../legal/RELEASE-READINESS.md). A protected tag under `protect-release-tags` is not the same as an immutable release object.
6. Corrections ship as a new version. A published version is never edited.

Verification of a copy:

```text
git clone https://github.com/segz7448/NSAL && cd NSAL
git checkout nsal-1.0     # the tag exists (created 2026-12-05)
sha256sum LICENSE     # or the versioned file for that tag
git tag -v nsal-1.0       # only after a signed tag exists
```

`tools/nsal-check.sh checksum <file> <expected>` compares a file to a recorded SHA-256.

## Canonical checksums, retention, backup and recovery (proposal)

- **Canonical license checksum:** recorded in [CHANGELOG.md](../CHANGELOG.md) and pinned in [legal/CHECKSUMS.txt](../legal/CHECKSUMS.txt). `tools/nsal-check.sh` compares the files against both and also checks that the two records agree. An attacker who edits a file and both records defeats this; only a signature or an out-of-band copy defends against that.
- **Release archives:** when a release exists, attach `SHA256SUMS` for every archive and the license file. Never edit a published archive.
- **Artifact retention:** keep the exact released text, `SHA256SUMS` and release notes offline, outside GitHub. Location and responsible person: OPEN OWNER DECISION.
- **Independent backup:** a mirror in a second hosting account plus an offline archive. None exists. Nothing may be called a backup until it exists and a restore has been tested.
- **Recovery after repository compromise:** (1) lock the account and rotate credentials; (2) compare every tag and the license text with the offline copy and the published checksums; (3) restore from the verified mirror; (4) publish a notice with the verified checksum; (5) issue a new version rather than editing a published one. Not rehearsed.
- **Signing keys:** this pass generated no key and created no signature. The owner must choose a method (see table above), generate and protect the key themselves (hardware key or offline storage, with a recovery plan), and publish the public key through a second channel. No key material may be committed to the repository or pasted into a chat.
- **Adopter verification:** clone the official repository, check the tag, run `sha256sum` and compare it with CHANGELOG and `legal/CHECKSUMS.txt`, then run `git tag -v` once a signed tag exists. Until a signed release exists, authenticity cannot be shown, only integrity against the repository's own records.

## Release authentication procedure (written 2026-12-05; NOT executed, no key and no signature; the unsigned tag and release exist)

This procedure turns the proposals above into steps. It is a written procedure only. It does not create a key, a signature, a tag or a release, and no step may be reported done until its evidence exists. Nothing here is legal approval.

1. **Tag naming.** Final versions: `nsal-MAJOR.MINOR` (for example `nsal-1.0`), as [VERSIONING.md](../VERSIONING.md) states. A candidate is tagged only if the owner explicitly authorizes publishing that candidate, and then as `nsal-MAJOR.MINOR-rcN` (for example `nsal-1.0-rc4`). An existing tag is never moved, edited or deleted; the tag ruleset `protect-release-tags` blocks update, deletion and non-fast-forward changes.
2. **Tag creation authorization.** Only the release approver named in D13 (the repository owner, GitHub user `segz7448`) may authorize a tag, in writing, naming the version and the exact commit. Since 2026-12-05 the ruleset `protect-release-tags` also restricts tag creation and has an empty bypass list (GOVERNANCE.md, tag ruleset row), so no one can create a tag while it is active as written. Before tagging, the owner must deliberately change the ruleset (switch off the creation rule or add a bypass actor) and record that change, then restore it after the tag exists. A tag created without that written authorization is treated as invalid and is reported, not silently kept.
3. **Signed tag or signed release.** Every official release tag is an annotated tag signed with the release key (`git tag -s`), or a release carrying a detached signature of `SHA256SUMS`. A release without a verified signature is described as unsigned and as an integrity-only release; it is not called authenticated.
4. **Key custody.** The owner generates the key personally on a device the owner controls, protects the private key with a passphrase on a hardware key or offline storage, keeps a recovery plan, and never places key material in the repository, in a chat, in an email or in CI. The public key and its fingerprint are published in two places (the repository and one channel outside GitHub) so a reader can cross-check.
5. **Key rotation.** Rotate on suspected exposure, on a change of custodian and at least every two years. Publish the new public key and fingerprint and sign a statement of the change with the old key where it is still trusted. Earlier releases keep their original signatures.
6. **Key revocation.** On compromise, revoke the key, publish a signed or out-of-band revocation notice with the date, list the releases signed since the suspected exposure, and re-verify them. Do not edit published tags; publish a new version with an explanation if a release must be replaced.
7. **Release archive generation.** From a fresh clone at the authorized tag: `git archive --format=tar.gz --prefix=NSAL-<version>/ -o NSAL-<version>.tar.gz <tag>`. Record the tag, the commit SHA and the date. Do not rebuild a published archive.
8. **SHA-256 checksums.** Generate `SHA256SUMS` over the archive and the license file for that version (`sha256sum NSAL-<version>.tar.gz LICENSE > SHA256SUMS`) and record the license checksum in [CHANGELOG.md](../CHANGELOG.md) and [legal/CHECKSUMS.txt](../legal/CHECKSUMS.txt).
9. **Checksum verification.** Before publishing, and from a second fresh clone, run `sha256sum -c SHA256SUMS`, `git tag -v <tag>` and `tools/nsal-check.sh checksum LICENSE <recorded value>`. Record the outputs. A failure stops the release.
10. **Published source commit.** The release notes name the exact source commit SHA and the tag, and the checks above are run against that commit only.
11. **Release notes.** State the version, the date, what changed from the previous version, the checksums, the signature status (signed or unsigned), the legal review status as recorded in legal/LEGAL-REVIEW.md and that publication was authorized by the owner on a stated date.
12. **Recovery procedure.** Follow the recovery steps in the previous section (verify against the offline copy and mirror, restore, publish a notice, issue a new version).

Prerequisites that do not exist today: an offline archive and a second-hosting mirror (owner). The owner's written release authorization is given (Decision 8, 2026-12-05, [legal/OWNER-DECISIONS-PENDING.md](../legal/OWNER-DECISIONS-PENDING.md)). A release signing key is waived for NSAL 1.0 by the owner's checksum-only decision above and stays an open owner option for future releases ([legal/RELEASE-READINESS.md](../legal/RELEASE-READINESS.md) Gate I).
