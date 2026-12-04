# Nova Source Available License (NSAL)

**Publisher:** Nova Inc. | **Current version:** NSAL 1.0 (release candidate) | **Status:** pending legal review

Nova Source Available License. A reusable software licensing framework for community development, copyright protection and controlled commercial authorization.

> NSAL is a **source-available** license. It is **not** an OSI-approved open source license. No certification, legal endorsement or SPDX identifier is claimed for it.

## Philosophy

The source stays readable. Individuals, students, researchers and non-profits can use and improve it. Commercial use needs the copyright holder's written approval. Contributors sign a CLA so ownership stays clear.

## Permissions and restrictions

| Activity | NSAL 1.0 |
|---|---|
| Read and study source | Allowed |
| Personal, educational, research, non-profit use | Allowed |
| Modify for non-commercial use | Allowed |
| Redistribute with license and notices intact | Allowed (non-commercial) |
| Sell, sublicense or rent | Needs commercial license |
| Offer as hosted or managed service | Needs commercial license |
| Use inside a for-profit business beyond evaluation | Needs commercial license |
| Remove notices or relicense | Not allowed |
| Use Nova names or logos to imply endorsement | Not allowed |
| Call the software "open source" | Not allowed |

## NSAL vs OSI-approved licenses

| | NSAL | OSI-approved (MIT, Apache-2.0, GPL...) |
|---|---|---|
| Source visible | Yes | Yes |
| Commercial use free | No | Yes |
| Meets the Open Source Definition | No | Yes |
| Approved by OSI | No | Yes |

## How it works

```mermaid
flowchart TD
    A[Developer finds NSAL project] --> B{Intended use}
    B -->|Personal, research, education, non-profit| C[Use freely under LICENSE]
    B -->|Commercial| D[Request authorization]
    D --> E{Licensor decision}
    E -->|Approved| F[Signed commercial license]
    E -->|Declined| G[No commercial use]
    C --> H[Optional: contribute under CLA]
```

## Adopt NSAL (independent developers)

1. Read `LICENSE`. Confirm you are the copyright holder of the work.
2. Copy `LICENSE` into the root of your repository.
3. Replace `[YEAR]` and `[COPYRIGHT HOLDER]`, and set governing law with your own legal advice.
4. Add the notice below to your README and source file headers.
5. Add a `COMMERCIAL-LICENSE.md` with your contact route.

Add to an existing GitHub repo: open the repo, choose **Add file > Upload files** (or edit `LICENSE`), commit to a branch, open a pull request, and review it before merging.

### Copyright notice template

```
Copyright (c) [YEAR] [COPYRIGHT HOLDER]
Licensed under the Nova Source Available License (NSAL) 1.0.
See the LICENSE file. Commercial use requires written authorization.
```

## Businesses

Follow [COMMERCIAL-LICENSE.md](COMMERCIAL-LICENSE.md). See [examples/commercial-request](examples/commercial-request/README.md).

## Versions and contributing

Releases follow [VERSIONING.md](VERSIONING.md) and are listed in [CHANGELOG.md](CHANGELOG.md). Contribution steps are in [CONTRIBUTING.md](CONTRIBUTING.md) and [CLA.md](CLA.md). Governance and the release checklist are in [GOVERNANCE.md](GOVERNANCE.md). Questions: [FAQ.md](FAQ.md), [ADOPTION.md](ADOPTION.md). Security: [SECURITY.md](SECURITY.md).
