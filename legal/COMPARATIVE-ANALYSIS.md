# Comparative analysis of licenses

Purpose: learn design ideas, not copy text. Based on the public texts and pages listed at the end. Page fetches on 2026-12-04 confirmed these sources load: OSI Open Source Definition, Apache-2.0, BSL 1.1 (MariaDB). The other sources are listed from earlier review and were not re-fetched in this pass; the PolyForm Noncommercial URL in LEGAL-REVIEW.md did not resolve when fetched in this pass (see "Source status"). No counsel has reviewed this analysis.

| License | Protects | Grants | Reserves | Modifications and redistribution | Commercial | Patents | Trademarks | Contributions | Termination | Complexity to learn from |
|---|---|---|---|---|---|---|---|---|---|---|
| MIT | Notice and no-warranty | Use, copy, modify, publish, sublicense, sell | Nothing but notice | Free if notice kept | Allowed | No express grant | Silent | Silent | None stated | Shortness. Silent on patents. |
| BSD 2/3-clause, ISC | Notice, disclaimer; 3-clause: no endorsement by name | Similar to MIT | Names (3-clause) | Free with notice | Allowed | Silent | 3-clause limits name use | Silent | None | The no-endorsement clause. |
| Apache-2.0 | Notice, NOTICE file, patents | Copyright and patent grants | Trademarks | Free, changes marked | Allowed | Express grant, ends on patent suit | Not granted | Inbound = outbound (Sec 5) | On patent suit | Patent termination and contribution clause: ideas for NSAL 8 and 7. |
| GPL-3.0 | Freedom, copyleft | All four freedoms | Not copyleft-exempt | Source must pass on under GPL | Allowed | Express grant | Allowed additional terms | Inbound = outbound by default | Cure and reinstatement provisions | Cure and reinstatement ideas for 10.2. |
| LGPL | Library linking freedom | As GPL, weaker copyleft | | Library changes stay LGPL | Allowed | As GPL | | | | Boundary between library and combined work. |
| MPL-2.0 | File-level copyleft | Copyright and patent | Trademarks | Modified files stay MPL | Allowed | Express | Not granted | Inbound = outbound | Cure periods | File-level scope clarity. |
| EPL-2.0 | Weak copyleft, patents | Copyright and patent | Trademarks | Modifications under EPL | Allowed | Express | Not granted | Contributor grants | Patent suit | Contributor grant structure. |
| Business Source License 1.1 | Production use limits | Copy, modify, redistribute, non-production use | Production use beyond "Additional Use Grant" | Allowed within grant | Restricted until Change Date | Per license | Not granted | Per project | Per license | Change Date: converts to open source later. NSAL does not do this. |
| PolyForm Noncommercial | Noncommercial use | Noncommercial purposes | Commercial | Allowed noncommercially | Not allowed | Patent grant | Not granted | None built in | Cure provisions | Lists of noncommercial purposes (NSAL 1.8). |
| PolyForm Small Business and others | Size-based use | Small business use | Larger business | | | | | | | Thresholds: NSAL deliberately has no size threshold. |
| Creative Commons | Creative works | Varies by version | | | CC-NC bars commercial | CC licenses exclude patents | Excluded | | | Not designed for software; CC itself advises not to use CC licenses for software. Not used. |

## Why NSAL is source available, not OSI open source

The OSI Open Source Definition forbids discrimination against fields of endeavor, with commercial use as the named example (criterion 6, https://opensource.org/osd). NSAL requires a written agreement for Commercial Use, so it cannot meet the definition and does not claim approval. It has not been submitted to OSI.

## Ideas adopted, ideas not adopted

Adopted in concept (own wording): patent termination (Apache), cure and reinstatement (GPL-3.0), listed noncommercial purposes (PolyForm), separate contributor license (Apache). Not adopted: automatic conversion to open source (BSL), size thresholds (PolyForm Small Business), copyleft.

## SPDX

No SPDX identifier exists for NSAL. `LicenseRef-NSAL-1.0` is a custom reference for local use. The SPDX specification covers custom references under "Other licensing information detected". It is not a registration. This was not verified against the SPDX License List in this pass beyond the page loading.

## Source status

Fetched OK on 2026-12-04: https://opensource.org/osd , https://www.apache.org/licenses/LICENSE-2.0 , https://mariadb.com/bsl11/ , https://spdx.github.io/spdx-spec/v2.3/other-licensing-information-detected/ (redirected). Not found at fetch: https://polyformproject.org/licenses/noncommercial/1.0.0/ (an alternate URL without trailing slash is listed in LEGAL-REVIEW.md and was not retested). Table cells for other licenses rest on prior knowledge of those licenses, not on a fresh line-by-line reading, and need checking by counsel.
