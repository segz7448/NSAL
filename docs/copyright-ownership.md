# Copyright ownership in modified, combined and contributed works

Explanation of [rc3/LICENSE](../rc3/LICENSE) Sections 1, 2, 5 and 6. The license text controls. Not legal advice.

## The rule

Each Copyright Holder licenses only what they own. The Licensor of the Original Work does not license a modifier's additions. A modifier does not license the Original Work. A recipient receives a license from each owner of each portion they receive. Nothing is assigned.

## Who grants what

| Portion | Owner | Grants noncommercial license | Can authorize commercial use |
|---|---|---|---|
| Original Work | Licensor named in the notice | Yes, 2.1 | That Licensor (3.1) |
| Modifier's Original Modification, Distributed | Modifier | Yes, as condition of Distribution (5.4) | The modifier (3.3, 5.5) |
| Modifier's Original Modification, never Distributed | Modifier | No one | The modifier |
| Contribution with no separate agreement | Contributor | To the Licensor and everyone under NSAL only (6.1) | The contributor, not the Licensor |
| Contribution under a CLA | Contributor | As the CLA states | As the CLA states |
| Third-party component | Its owner | Under its own license (4.3) | Per that license |
| Independent software that only interoperates | Its author | Not covered (1.5, 5.8) | Its author |

## Worked examples

1. A developer modifies L's software and posts it. L's code stays L's; the developer's lines are theirs. Recipients get noncommercial licenses from both. Commercial use needs both L and the developer.
2. A developer's module only calls L's program through a public interface and contains none of L's code. It is not a Modification. NSAL does not apply to it.
3. A developer copies L's functions into their program. That program contains the Original Work and is a Modification; L's part stays L's.
4. Fact-specific cases (where a work is "derived" from L's code) stay fact-specific; the owner decided on 2026-12-04 that 1.4 and 1.5 stand as drafted (R3-5).

## Adopters

An adopter puts their own notice on their own software and becomes the Licensor of it. Nova gets nothing. Nova's contact address applies only to Nova-owned projects.
