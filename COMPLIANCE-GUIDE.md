# Security and compliance guide (not part of the license)

NSAL is a copyright and patent license text. It is not a privacy policy, a data processing agreement or a security standard (rc3/LICENSE 10.4). Adopting it does not make software compliant with any privacy or security law.

## Boundaries

| Topic | Who is responsible |
|---|---|
| Telemetry and data collection | The Licensor or distributor must disclose it in their own documentation. NSAL says nothing about it. |
| Personal data | The operator who runs the software, under the laws that apply to them. |
| Third-party services | Their own terms apply. |
| Vulnerabilities | The software's maintainer. Report privately. See [SECURITY.md](SECURITY.md). |
| Unofficial copies | Obtain code and license text from the official repository and compare the SHA-256 and tag ([docs/release-integrity.md](docs/release-integrity.md)). |
| Supply chain | Pin and review dependencies. List third-party licenses. |
| Distribution integrity | A checksum shows a file matches a record. It does not show who published it. No signing key exists yet. |

## What `tools/nsal-check.sh` can and cannot do

Can (mechanical checks): notice fields, version consistency, wrong Nova contact, placeholders, duplicate license files, required documents, relative links, checksums, custom license references, stale RC2 references, license identity and status claims, CLA status wording, defect and decision register counts, pinned checksums, workflow safety rules (read-only permissions, pinned actions, exact commit fetch), the canonical license reference, stale commit or CI wording, the audit inventory against the actual file list, trademark status wording, closing evidence for each open decision, and the NOVA INC. brand asset with its README and adoption placements (`brand`). See `tests/run-tests.sh` for the fixtures and `tools/cla-record-check.py` for CLA record completeness.
Cannot: decide whether any use is lawful, validate legal terms, verify ownership, or prove compliance with NSAL or any other law.

## Required NOVA INC. logo (NSAL 1.0 Section 11.4)

If you use, copy, modify, distribute, host or ship software under NSAL 1.0 (or the RC5 candidate), or copy the text, the animated NOVA INC. logo must be shown, unaltered, wherever you present the software, its license or its documentation (README License section, website, package page, about or credits screen), and the logo and `NSAL-CREDITS.md` must be kept with every copy and carried into bundles, packages, images and hosted services. Run `tools/nsal-logo.sh insert README.md` to add the logo and the credits file and `tools/nsal-logo.sh check .` to verify them. The check is mechanical: it confirms the image reference, alt text, minimum width and placement. It does not establish legal compliance. The condition is part of the NSAL 1.0 text, which carries the recorded attorney review ([legal/LEGAL-REVIEW.md](legal/LEGAL-REVIEW.md)); this guide is explanatory, is not legal advice and was not itself separately reviewed. Projects on RC3 or RC2 are not subject to this condition. A plain end user who presents the software nowhere has nothing to show; the realistic duty is not to remove or hide the logo where the software already shows it.
