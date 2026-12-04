# Release integrity system

Status: **designed, not used.** No release, tag or signature exists.

## What each official release must have

Version number; release date; immutable tag `nsal-X.Y` on the protected tag ruleset; the source commit SHA; changelog entry; release notes; LICENSE text; SHA-256 checksum file; signature where it works; verification instructions; recorded approval; recorded legal review status.

## Integrity versus authentication

- **Integrity:** a SHA-256 shows your copy equals the recorded file. If an attacker also alters the record, it proves nothing.
- **Authentication:** a signature (GPG or Sigstore) shows the key holder signed it. It is only as good as how you learned that key. No signing key exists yet, so authenticity of a release cannot yet be shown.

## Signing options

| Option | Good | Limit |
|---|---|---|
| GPG signed tags | Widely understood. Offline key possible. | Key management; the public key must be published and verified out of band. |
| Sigstore (keyless, GitHub OIDC) | No long-lived key. Signature logged publicly. | Needs a workflow with `id-token: write` and a third-party action pinned by SHA, and it proves the GitHub identity, not the legal approval. |
| GitHub immutable releases | Platform-level immutability. | Availability and settings not verified here. |

Choice is open. Do not claim any of these is in place.

## Release procedure

1. Every gate in [legal/RELEASE-READINESS.md](../legal/RELEASE-READINESS.md) passed or formally waived by the owner in writing.
2. Freeze text. Record the commit SHA and the `sha256sum` value of the license file.
3. Create the tag only on the owner's explicit instruction.
4. Sign, if a key exists. Attach `SHA256SUMS` and verify from a fresh clone.
5. Corrections ship as a new version. A published version is never edited.

Verification of a copy:

```text
git clone https://github.com/segz7448/NSAL && cd NSAL
git checkout nsal-1.0     # tag does not exist yet
sha256sum LICENSE     # or the versioned file for that tag
git tag -v nsal-1.0       # only after a signed tag exists
```

`tools/nsal-check.sh checksum <file> <expected>` compares a file to a recorded SHA-256.
