# Comparison with other licenses

Orientation only. Not legal advice. The two primary references are the MIT License and Apache License 2.0, whose official texts were read on 2026-12-04 (see [COMPARATIVE-ANALYSIS.md](COMPARATIVE-ANALYSIS.md) for sources and provision-level analysis). Other licenses are named only as context. Their official texts were not re-read for RC3 and their terms are not NSAL requirements.

| Topic | NSAL 1.0 RC3 | MIT (read) | Apache 2.0 (read) |
|---|---|---|---|
| OSI approved | No | Yes (OSI page) | Yes |
| Commercial use | Written Commercial Agreement from the holder (Section 3) | Allowed | Allowed |
| Sublicensing | Not granted (2.2) | Allowed | Allowed |
| Modification | Noncommercial; modifier owns own part | Allowed | Allowed |
| Redistribution | Noncommercial, license text, notices, change marks | Notice and permission text kept | License copy, change notices, retained notices, NOTICE file |
| Patent terms | Licensor and Contributor grant for permitted uses; narrow suit trigger (7) | None express | Contributor grant; ends on patent suit alleging the Work infringes |
| Contributions | NSAL only inbound; extra rights need a separate agreement (6) | None | Inbound under the license unless stated |
| Trademarks | Not granted; truthful reference allowed (8) | Silent | Not granted, origin description allowed |
| Termination | Breach, notice, 30 day cure, written reinstatement (9) | None | None for breach; patent termination |
| Copyleft | None | None | None |

## Why NSAL differs

NSAL is for independent adopters: each adopter is the Licensor, keeps their copyright and sets their own commercial contact. It separates reading, use, modification, redistribution and commercial use, and uses written agreements instead of automatic conversion to open source. MIT and Apache permit commercial use. NSAL does not.

## Compatibility

NSAL-covered code cannot be combined into an OSI-licensed or copyleft project without the Licensor's written agreement, because NSAL limits commercial use. MIT or Apache code can be included in NSAL software if its notices stay and its terms are met (RC3 4.3). Counsel should confirm per license pair (defect R3-3).
