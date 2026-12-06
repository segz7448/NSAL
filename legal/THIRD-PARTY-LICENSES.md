# Third-party licenses and reference materials

This repository includes no third-party code, fonts, images or dependencies. The documentation-check workflow uses only commands present on the runner and no third-party actions. If any third-party material is added, list it here with its license and source before merging.

## Reference materials (drafting references only)

| Material | Source | License and version | Required notices | Included in the repository? | Quoted? | Used as | Redistribution | Checksum of the fetched text (2026-12-04) |
|---|---|---|---|---|---|---|---|---|
| MIT License | the canonical published MIT License text page (the publishing body's domain is not recorded in this repository) | MIT (the page also lists the generic template) | MIT notice only if its text or code is reproduced | **No.** No `references/` folder exists in the repository at this commit | No. COMPARATIVE-ANALYSIS.md quotes a short phrase of the MIT grant for comparison | Drafting reference (D15) | Not needed, since not included | sha256 `249298865d0bd419b179deb19d2d2f27c1271742f7b710797a8e688b8cfceed7` (the whole web page as served, not the bare license text; shown for audit only) |
| Apache License, Version 2.0 | https://www.apache.org/licenses/LICENSE-2.0.txt | Apache-2.0 | License copy and NOTICE if the text is redistributed | **No** | Short descriptive references in COMPARATIVE-ANALYSIS.md. No text is reproduced | Drafting reference (D15) | Not needed, since not included | sha256 `cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30` (the text file as served) |

## Open point: references folder

The master prompt for this audit says reference copies of MIT and Apache exist in a `references/` folder. They do not exist at the starting commit. Nothing was added: this pass does not create copies of third-party license texts without the owner asking for them. If the owner wants them added, they must be unmodified, with their source URL, access date and checksum recorded here, and no edits may make them resemble NSAL. Status: OPEN OWNER DECISION.
