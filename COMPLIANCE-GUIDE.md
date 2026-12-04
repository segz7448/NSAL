# Security and compliance guide (not part of the license)

NSAL is a copyright license. It is not a privacy policy, a data processing agreement or a security standard. Adopting it does not make software compliant with any privacy or security law.

## Boundaries

| Topic | Who is responsible |
|---|---|
| Telemetry and data collection | The Licensor or distributor of the software must disclose it in their own documentation. NSAL says nothing about it. |
| Personal data | The operator who runs the software, under the laws that apply to them. |
| Third-party services | Their own terms apply. |
| Vulnerabilities | The software's maintainer. Report them privately. See [SECURITY.md](SECURITY.md). |
| Malicious modifications and unofficial copies | Obtain code and the license text from the official repository and compare the SHA-256 and the tag (see [docs/release-integrity.md](docs/release-integrity.md)). |
| Supply chain | Pin and review dependencies. List third-party licenses. |
| Distribution integrity | A checksum shows the file matches a record. It does not show who published it. Signatures show the publisher, if a key is verified (none exists yet). |

## What `tools/nsal-check.sh` can and cannot do

Can: find the LICENSE file, check that the notice has a holder, year, version and contact, flag use of Nova's contact in a project that does not name Nova as holder, flag duplicate license files, and check relative Markdown links.
Cannot: decide whether any use is lawful, validate legal terms, verify ownership, or prove compliance with NSAL or any other law.
