# Comparison with other licenses

Version note (2026-12-05): written for NSAL 1.0 RC3. The current candidate is RC4 (root LICENSE). RC4 differs from RC3 only in the header, 4.1(b), 9.1, 11.1 and new 11.4 to 11.6 ([RC3-TO-RC4.md](RC3-TO-RC4.md)); the Section 1 to 10 and 12 clauses cited here read the same in RC4 and the text of this document was not otherwise re-reviewed against RC4. Historical analysis, not legal review.

Orientation only. Not legal advice. The two primary references are the MIT License and Apache License 2.0, whose official texts were read on 2026-12-04 (see [COMPARATIVE-ANALYSIS.md](COMPARATIVE-ANALYSIS.md) for sources and provision-level analysis). Other licenses are named only as context. Their official texts were not re-read for RC3 and their terms are not NSAL requirements.

| Topic | NSAL 1.0 RC3 | MIT (read) | Apache 2.0 (read) |
|---|---|---|---|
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

NSAL-covered code cannot be combined into a permissively licensed or copyleft project without the Licensor's written agreement, because NSAL limits commercial use. MIT or Apache code can be included in NSAL software if its notices stay and its terms are met (RC3 4.3). Counsel should confirm per license pair (defect R3-3).

## Per-pair analysis template (R3-3)

A conclusion is recorded only after clause-level reading of both official texts. Use one block per pair and per direction (NSAL code inside the other project, other code inside NSAL software). The default outcome is NOT ASSESSED.

```text
Pair:                         NSAL 1.0 RC3 (sha256 of text)  <->  [license, exact version, source URL, date read]
Direction:                    [other code in NSAL work | NSAL code in other work]
How combined:                 [combined in one work | linked | aggregated on one medium | separately distributed]
NSAL clauses involved:        [for example 2.2, 3.1, 4.1, 4.2, 4.3, 5.5]
Other license clauses:        [clause numbers]
Commercial restrictions conflict?       [yes | no | unclear] and why
Attribution and notices can coexist?    [yes | no | unclear] and why
Redistribution conditions conflict?     [yes | no | unclear] and why
Counsel review needed?        [yes | no]
Outcome:                      [compatible | incompatible | uncertain | not assessed]
Evidence and reviewer:        [who, when]
```

## Pair register

| Pair | Direction | Combination | Commercial conflict | Notice coexistence | Redistribution conflict | Counsel needed | Outcome |
|---|---|---|---|---|---|---|---|
| NSAL 1.0 RC3 with MIT (canonical published MIT text, read 2026-12-04; the publishing body's domain is not recorded in this repository) | MIT code inside NSAL software | Combined | Not assessed. MIT permits commercial use; NSAL reserves it for the NSAL part only (4.3: the other license is not relicensed) | Not assessed. MIT requires its notice in copies; NSAL 4.3 requires keeping third-party notices | Not assessed | Yes | NOT ASSESSED |
| NSAL 1.0 RC3 with MIT | NSAL code inside an MIT project | Combined | Not assessed. Putting NSAL code under an MIT grant would give commercial rights NSAL withholds (3.1) | Not assessed | Not assessed | Yes | NOT ASSESSED |
| NSAL 1.0 RC3 with Apache-2.0 (https://www.apache.org/licenses/LICENSE-2.0.txt, read 2026-12-04) | Apache code inside NSAL software | Combined | Not assessed | Not assessed. Apache requires NOTICE file content and change marks (its Section 4); NSAL 4.1(d) keeps NOTICE too | Not assessed | Yes | NOT ASSESSED |
| NSAL 1.0 RC3 with Apache-2.0 | NSAL code inside an Apache project | Combined | Not assessed. Apache grants commercial use and sublicensing; NSAL withholds them | Not assessed | Not assessed | Yes | NOT ASSESSED |
| NSAL 1.0 RC3 with any copyleft license (for example GPL family) | either | any | Not assessed | Not assessed | Not assessed | Yes | NOT ASSESSED |
| NSAL 1.0 RC3 with other source available licenses | either | any | Not assessed | Not assessed | Not assessed | Yes | NOT ASSESSED |

The summary table above (Compatibility paragraph) is a general orientation and is not a pair conclusion. No blanket compatibility, and no incompatibility, is claimed for any license.
