# Legal architecture

**LICENSE is the only controlling text.** Every other file explains, guides or records. If an explanatory file conflicts with LICENSE, LICENSE controls and the other file has a defect.

| Layer | Files | Role |
|---|---|---|
| Controlling | LICENSE | The grant, limits and terms. |
| Agreements that need a separate act | CLA.md, written commercial agreements | Contributor rights; commercial rights. Not part of LICENSE. |
| Explanation | README, FAQ, ADOPTION, docs/*, PATENT-POLICY, TRADEMARK-POLICY, REDISTRIBUTION-GUIDE, COPYRIGHT-AND-ATTRIBUTION, COMPLIANCE-GUIDE, COMMERCIAL-LICENSE | Plain-language help. Grant nothing. |
| Governance and record | GOVERNANCE, VERSIONING, CHANGELOG, decisions/, legal/* | Process, history, open questions. |
| Tooling | tools/nsal-check.sh, .github/workflows | Mechanical checks only. |

## Core model

1. Access, use, modification, redistribution and commercial use are separate permissions.
2. The copyright holder named in the notice is the Licensor. Nova Inc. is Licensor only of its own software.
3. Noncommercial use needs no request. Commercial Use needs a written agreement with the Licensor.
4. Modifiers own their own changes. Nothing is assigned automatically.
5. Recipients are licensed directly by the Licensor.
6. Published versions never change. New terms mean a new version that adopters must choose.

## Known weak points

See [legal/DRAFTING-DEFECTS.md](../legal/DRAFTING-DEFECTS.md) (DD-1 to DD-14) and [legal/RISK-REGISTER.md](../legal/RISK-REGISTER.md).
