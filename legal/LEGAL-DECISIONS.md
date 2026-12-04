# Legal decisions register

Nothing here is decided unless marked DECIDED. Do not publish invented legal details. D0 comes from the owner's brief of 2026-12-04. D15 comes from the owner's RC3 brief of the same date (iMessage 3:54 AM PST, recorded here as the owner's instruction). All of D1 to D14 are preserved unchanged in status. RC3 does not silently resolve any of them.

| ID | Item | Status | Needed from |
|---|---|---|---|
| D0 | Commercial contact for Nova-owned projects is osh@novamail.store; copyright year 2026 | DECIDED (owner instruction) | n/a |
| D1 | Legal entity of Nova Inc. (type, jurisdiction of formation, address) | OPEN, not found in repository or owner brief | Nova Inc. |
| D2 | Ownership basis for the NSAL text and Nova marks (who authored it, any assignments, employer or third-party claims) | OPEN, unverified | Nova Inc., counsel |
| D3 | Governing law | OPEN. RC3 uses an adopter-specific model (12.1) so the text does not fix one | Nova Inc., counsel |
| D4 | Venue and jurisdiction | OPEN, same | Nova Inc., counsel |
| D5 | Dispute resolution (courts or arbitration) | OPEN | Nova Inc., counsel |
| D6 | CLA: acceptance mechanism and records storage | OPEN. RC3 designs the process (see CLA.md and docs/contributor-rights.md) but nothing is implemented | Nova Inc. |
| D7 | CLA: confirm Nova may relicense contributions commercially | OPEN, drafted as disclosed grant | Nova Inc. |
| D8 | Internal corporate production use is Commercial Use after a 30 day evaluation | OPEN. RC3 keeps Alternative A in the text (1.10(c), 1.13). Alternatives below | Nova Inc. |
| D9 | Donations and sponsorship for noncommercial forks | OPEN. RC3 text does not decide it. Alternatives below | Nova Inc. |
| D10 | Patent termination trigger | OPEN. RC3 proposes a narrow trigger (7.2, 7.3). Alternatives below | counsel |
| D11 | Severability, entire agreement, waiver, assignment, interpretation, electronic agreements, international enforcement | OPEN. RC3 drafts 12.2 to 12.8 as a proposal for counsel | counsel |
| D12 | Name clearance for "NSAL" and "Nova" (no trademark search performed) | OPEN | counsel |
| D13 | Authorized legal document maintainer and a second reviewer | OPEN. Recommendation in docs/security-standard.md | Nova Inc. |
| D14 | License of this repository's own files versus the universal license text | OPEN. RC3 separates the universal text (DD-9) but does not choose the repository's own license | Nova Inc., counsel |
| D15 | Principal drafting foundations of NSAL RC3 are the MIT License and the Apache License, Version 2.0. This supersedes use of several unrelated licenses as foundations. GPL 3.0, PolyForm and Business Source License are not drafting foundations. NSAL is not a dual license and not "MIT OR Apache". | DECIDED (owner instruction, 2026-12-04 3:54 AM PST) | n/a |

## Alternatives for open decisions that RC3 touches

### D8: internal corporate production use

- A (in the RC3 text): for-profit internal production is Commercial Use; 30 day Evaluation only. Simple, strongest for the Licensor, hardest on companies that only run it internally.
- B: internal use that is not offered to third parties and does not support a revenue-producing product is allowed free, only external or product use needs agreement. Closer to "source available for companies", weaker control.
- C: size threshold (for example internal use free below a revenue or headcount limit, agreement above it). Needs a definition and an auditing method.
- Effect on text: A needs no change. B requires editing 1.10(c). C requires a new definition.

### D9: donations and sponsorship

- A: donations not tied to access, features or support are not Commercial Use; any paid tier, perk or support contract is.
- B: any money received by the project that touches the software is Commercial Use unless the Licensor clears it.
- C: donations allowed only through a platform and only for the fork's maintenance, never for Original Work features.
- RC3 provisional effect: the text is silent; scenarios 33 and 34 are marked not clear.

### D10: patent termination

- A (RC3 proposal): claim against a Licensor or Contributor over its portion ends that party's patent license only.
- B: Apache-like, any patent litigation alleging the Work infringes ends all patent licenses from all Contributors.
- C: B plus copyright termination for the claimant.
- Counsel advice is needed before any choice.

### Jurisdiction model (D3 to D5)

- Per-adopter law in the notice (RC3 12.1): flexible, each adopter picks.
- Fixed law and venue in the text: simple, but wrong for many adopters and forces Nova's choice.
- No clause: ordinary private international law; least predictable.

Flag: these items block GATE 6 and GATE 10 in [templates/release-checklist.md](../templates/release-checklist.md).
