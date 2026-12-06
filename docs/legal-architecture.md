# Legal architecture

**The license text is the only controlling text.** The controlling text is the root `LICENSE` (NSAL 1.0, final stable release). Earlier candidates are preserved unchanged as history: `rc5/LICENSE`, `rc4/LICENSE`, `rc3/LICENSE` and the RC2 baseline `versions/rc2/LICENSE` (ADR 0003). Every other file explains, guides or records. If an explanatory file conflicts with LICENSE, LICENSE controls and the other file has a defect.

| Layer | Files | Role |
|---|---|---|
| Controlling | LICENSE (NSAL 1.0); rc5, rc4 and rc3 candidates and versions/rc2/LICENSE (preserved history) | The grant, limits and terms. |
| Agreements that need a separate act | CLA.md, written commercial agreements | Contributor rights; commercial rights. Not part of LICENSE. |
| Explanation | README, FAQ, ADOPTION, docs/*, PATENT-POLICY, TRADEMARK-POLICY, REDISTRIBUTION-GUIDE, COPYRIGHT-AND-ATTRIBUTION, COMPLIANCE-GUIDE, COMMERCIAL-LICENSE | Plain-language help. Grant nothing. |
| Governance and record | GOVERNANCE, VERSIONING, CHANGELOG, decisions/, legal/* | Process, history, open questions. |
| Tooling | tools/nsal-check.sh, .github/workflows | Mechanical checks only. |

## Core model

0. Foundations: MIT and Apache 2.0 are the principal drafting references (D15). NSAL is independently written, not dual licensed, and withholds their commercial permission.
1. Access, use, modification, redistribution and commercial use are separate permissions.
2. The copyright holder named in the notice is the Licensor. Nova Inc. is Licensor only of its own software.
3. Noncommercial use needs no request. Commercial Use needs a written agreement with the Licensor.
4. Modifiers own their own changes. Nothing is assigned automatically.
5. Recipients are licensed directly by the Licensor.
6. Published versions never change. New terms mean a new version that adopters must choose.

## Known weak points

See [legal/DRAFTING-DEFECTS.md](../legal/DRAFTING-DEFECTS.md) (DD-1 to DD-14, R3-1 to R3-13; every RC3 finding closed by owner decision on 2026-12-04) and [legal/RISK-REGISTER.md](../legal/RISK-REGISTER.md). The decisions are owner policy; the attorney review milestone is recorded in [legal/LEGAL-REVIEW.md](../legal/LEGAL-REVIEW.md).
