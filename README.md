# Nova Source Available License (NSAL)

<p><img src="https://raw.githubusercontent.com/segz7448/NSAL/main/assets/nova-inc-logo.svg" alt="NOVA INC. (animated logo)" width="168" height="36"></p>

**Version:** NSAL 1.0 | **Status:** Final stable release text, published 2026-12-05 as tag `nsal-1.0` and GitHub release [NSAL 1.0](https://github.com/segz7448/NSAL/releases/tag/nsal-1.0); attorney review recorded as completed | **Publisher (owner-declared 2026-12-04, not independently verified, see [legal/LEGAL-DECISIONS.md](legal/LEGAL-DECISIONS.md) D1):** Nova Inc. | **Official repository:** https://github.com/segz7448/NSAL

Nova Source Available License. A reusable software licensing framework for community development, copyright protection and controlled commercial authorization.

> **Which file is which.** The root [LICENSE](LICENSE) is the final NSAL 1.0 text. [rc5/LICENSE](rc5/LICENSE) is the preserved RC5 candidate text (RC5 differed from RC4 only in the header and status paragraph, and 1.0 differs from RC5 the same way; see [legal/RC4-TO-RC5.md](legal/RC4-TO-RC5.md) and [CHANGELOG.md](CHANGELOG.md)). [rc4/LICENSE](rc4/LICENSE) is the RC4 text, preserved unchanged as history. [rc3/LICENSE](rc3/LICENSE) is the RC3 text, preserved unchanged as history. The RC2 baseline is kept unchanged at [versions/rc2/LICENSE](versions/rc2/LICENSE); see [decisions/0003](decisions/0003-rc3-draft-location.md) and [legal/RC2-TO-RC3.md](legal/RC2-TO-RC3.md). Tag `nsal-1.0` and the GitHub release NSAL 1.0 exist; they were published on 2026-12-05.

> NSAL is a **source-available** license. It reserves commercial use for a written agreement. Legal review by a licensed attorney is recorded as a completed project milestone ([legal/LEGAL-REVIEW.md](legal/LEGAL-REVIEW.md)). The root [LICENSE](LICENSE) is the final NSAL 1.0 text; the RC5 candidate is preserved at [rc5/LICENSE](rc5/LICENSE).

## What NSAL is and why it exists

NSAL lets a developer publish source code openly while keeping commercial rights. Anyone can read, run, modify and share the code for noncommercial purposes. Commercial use needs a written agreement with the copyright holder. Access, use, modification, redistribution and commercial use are separate permissions.

NSAL is a standalone standard. It does not depend on any Nova project, and adopting it does not give Nova any rights over your software.

## What you can and cannot do

| Activity | Without asking | Needs written commercial license |
|---|---|---|
| View, download, study | Yes | |
| Personal, educational, research use | Yes | |
| Evaluate for up to 30 days in total (no production use) | Yes | |
| Noncommercial modification and bug fixes | Yes | |
| Noncommercial redistribution and forks (notices kept) | Yes | |
| Contribute improvements | Yes, under NSAL alone (LICENSE 6.1). The CLA is in force for new submissions (acceptance statement required in the pull request) | |
| Sell, sublicense or rent | | Yes |
| Paid SaaS, paid API or commercial hosting | | Yes |
| Use inside a for-profit company's operations (owner decision D8) | | Yes |
| Work for a client or employer for compensation | | Yes |
| Build into a paid or revenue-generating product | | Yes |
| Marketplace listing, white-label, commercial repackaging | | Yes |
| Remove notices, relicense, claim ownership | Never allowed | |

Selling or using a modified version commercially still needs permission. Modifying does not make a use noncommercial. Ambiguous cases are listed in [legal/SCENARIOS-RC3.md](legal/SCENARIOS-RC3.md) (56 scenarios; 46 clear, 10 not clear or partly clear). Donations and sponsorship without consideration in return are not Commercial Use, and a paid tier, perk or support contract is (owner decision D9, LICENSE 1.10 last paragraph).

## Who it is for

Developers who want to publish source code for others to read, learn from and use noncommercially, while keeping commercial rights for themselves. It is not for people who want an open source license that allows free commercial use.

## Choosing a Nova license: NASL or NSAL

Nova maintains two separate licenses. NASL (Nova All-purpose Software License) is the permissive one: commercial and noncommercial use are both allowed if its conditions are met. Its text and repository are separate: https://github.com/segz7448/NASL. NSAL (this repository) is the source available one: noncommercial use is allowed under the conditions in [LICENSE](LICENSE), and Commercial Use needs a written Commercial Agreement with the Licensor. Pick the one that matches what you want others to be allowed to do. The two are not interchangeable, they are not merged, and a permission under one says nothing about the other. Neither choice makes Nova the owner of your project, your lawyer or your enforcer: see [legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md](legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md).

## What counts as Commercial Use

Commercial Use is defined in [LICENSE](LICENSE) Section 1.10. In short: selling, licensing or charging for the software or access to it; running it for others for payment or commercial advantage; using it in a for-profit organization's operations or in paid client or employer work; and commercial marketplace, resale or bundling distribution. Making a modification never changes the character of a use. The owner decided the main edges on 2026-12-04 (D8, D9 and findings R3-1, R3-4, R3-6, R3-8, R3-10): the 1.10 activity test stands, donations and sponsorship without consideration in return are not Commercial Use, funding alone does not change the character of a use, government use is judged by the same test, and "affiliated organizations" is defined by control in 1.13. The readings are recorded in [legal/DRAFTING-DEFECTS.md](legal/DRAFTING-DEFECTS.md) and analysed in [legal/COMMERCIAL-BOUNDARY-ANALYSIS.md](legal/COMMERCIAL-BOUNDARY-ANALYSIS.md). They are owner decisions, not legal review. Worked cases: [examples/use-cases.md](examples/use-cases.md).

## Contributions and the CLA

By default a contribution is licensed under NSAL alone (LICENSE 6.1): no copyright is assigned and the project gets no right to relicense it commercially. The maintainer may accept or decline it. The [CLA](CLA.md) would add disclosed extra rights, including inclusion of the contribution in commercial agreements and sublicensing as part of the project (Sections 3(b) and 3(c), unchanged). It never assigns ownership. Section 5 states that acceptance happens when the contribution is submitted and that the project keeps a record. Section 7 holds the voluntary contributor pool text (10% aggregate maximum, no individual monetary cap, exactly six months, no guaranteed payment). **The CLA is in force for new submissions from 2026-12-05** (Decision 3 answered; master prompt section 5.2): the acceptance check runs on every pull request, and a pull request from anyone other than the repository owner must carry the acceptance statement naming the CLA version and the CLA.md checksum. Nobody has accepted it yet and no acceptance record exists. Process: [docs/cla-acceptance-process.md](docs/cla-acceptance-process.md).

## Redistribution

You may redistribute source or compiled forms for noncommercial purposes with the license text, the notices and change marks (LICENSE 4). Recipients are licensed directly by each Licensor, not by you (2.2). Commercial redistribution needs a Commercial Agreement. Guide: [REDISTRIBUTION-GUIDE.md](REDISTRIBUTION-GUIDE.md).

## Current status

NSAL 1.0, the final stable release text, published 2026-12-05 as tag `nsal-1.0` and the GitHub release NSAL 1.0. The release is unsigned and there is no signing key; the owner accepted a checksum-only release for 1.0 (2026-12-05). Trademark clearance: completed, fully verified and independently publicly verified. Legal review by a licensed attorney is recorded as completed (project milestone, as stated by the owner; see [legal/LEGAL-REVIEW.md](legal/LEGAL-REVIEW.md)). The owner states the reviewing attorney is Caleb Williams, with 15 years of experience, of the law firm APEX (owner-stated 2026-12-05, not independently verified). The owner states the attorney review was completed on 2026-12-05, with Delaware as the jurisdiction (owner-stated, not independently verified). The attorney's address and written opinion were not supplied and are not stored in this repository. The owner further states that everything is legally done through the legal process and procedures and is legally approved (owner-stated 2026-12-05, not independently verified). The owner's acceptance-at-submission wording and the revised voluntary pool text are in CLA.md Sections 5 and 7 (main `629d6fa`); the pool's income base, allocation method and period rules are not defined and are not invented (see [legal/RC5-BLOCKED-SOURCE-MATERIAL.md](legal/RC5-BLOCKED-SOURCE-MATERIAL.md)). Owner decisions D0 to D16 are recorded in [legal/LEGAL-DECISIONS.md](legal/LEGAL-DECISIONS.md); D0 and D15 record the owner's briefs and D1 to D14 and D16 were decided by the owner on 2026-12-04; they are owner instructions and declarations, not legal review or independent verification. Gate status: [legal/RELEASE-READINESS.md](legal/RELEASE-READINESS.md). Full file-by-file audit: [legal/FULL-REPOSITORY-AUDIT.md](legal/FULL-REPOSITORY-AUDIT.md).

## Drafting references

NSAL's drafting references are the MIT License and the Apache License 2.0 (owner decision D15). The text is independently written, is not MIT or Apache, is not dual licensed, and unlike them, reserves commercial use for written agreement. Comparison: [legal/COMPARATIVE-ANALYSIS.md](legal/COMPARATIVE-ANALYSIS.md) and [legal/LICENSE-COMPATIBILITY.md](legal/LICENSE-COMPATIBILITY.md).

## How it works

```mermaid
flowchart TD
    A[Developer finds NSAL software] --> B{What use?}
    B -->|Personal, education, research, noncommercial| C[Use, modify, share under the license]
    B -->|Commercial| D[Email the copyright holder]
    D --> E{Written agreement signed by both?}
    E -->|Yes| F[Commercial use as agreed]
    E -->|No| G[No commercial use]
    C --> H[Optional: contribute under the CLA]
```

## Independent adoption

You can use NSAL for your own software. When you do:

- You are the Licensor and keep your copyright. Nova gets nothing automatically.
- You put your own copyright notice and your own commercial contact in the notice.
- You decide who gets commercial permission and on what terms.
- You are not a Nova representative.
- Nova is not your lawyer, legal representative or enforcement agent. You choose and pay your own lawyer and decide whether to enforce. What Nova does and does not provide: [legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md](legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md).

Steps: [ADOPTION.md](ADOPTION.md). Templates: [templates/](templates/) (including a draft Commercial Agreement, not part of the reviewed license text, not legal advice). Example: [examples/independent-adoption](examples/independent-adoption/README.md).

To add NSAL to an existing GitHub repository: copy the unmodified license text of your chosen version (the RC5 text names no Licensor), save it as `LICENSE`, fill the notice, add the version label and a commit, and open a pull request for review.

## Commercial authorization for Nova-owned projects

Official licensing website (designated by the owner on 2026-12-05, checked the same day, see [legal/RELEASE-READINESS.md](legal/RELEASE-READINESS.md)): https://license.novamail.store. The repository stays the controlling source of the license text.

Official contact for projects whose copyright holder is Nova Inc.: **osh@novamail.store**. For Nova-owned projects the notice states governing law and venue: the laws of the State of Delaware and applicable United States federal law, and exclusive jurisdiction of the state and federal courts located in Delaware ([NOTICE](NOTICE), owner decisions D3 to D5, 2026-12-04). Do not send confidential business details in public issues. Process: [COMMERCIAL-LICENSE.md](COMMERCIAL-LICENSE.md). This address is not the contact for software owned by other adopters.

## License

<p><img src="https://raw.githubusercontent.com/segz7448/NSAL/main/assets/nova-inc-logo.svg" alt="NOVA INC. (animated logo)" width="168" height="36"></p>

This repository is published under the **Nova Source Available License (NSAL) version 1.0**, the final stable release (tag `nsal-1.0`). The controlling text is the root [LICENSE](LICENSE); [rc5/LICENSE](rc5/LICENSE) is the preserved RC5 candidate text (historical, not byte-identical to the root), [rc4/LICENSE](rc4/LICENSE) is the unchanged RC4 text, [rc3/LICENSE](rc3/LICENSE) is the unchanged RC3 text and [versions/rc2/LICENSE](versions/rc2/LICENSE) is the historical RC2 text. NSAL is a source-available license. Every file in this repository is Covered Software under NSAL 1.0 (owner decision D14); the license texts are the text itself.

The animated NOVA INC. logo above is the visual identity of the license steward, shown wherever the license is presented. It is an unregistered mark: no trademark registration is claimed, and trademark clearance is completed, fully verified and independently publicly verified, and its embedded metadata is kept as supplied by the owner. The logo file is Covered Software like every other file in this repository, but no trademark rights in it are granted ([TRADEMARK-POLICY.md](TRADEMARK-POLICY.md)). Anyone who uses, copies, modifies, distributes, hosts or ships the software, or copies the license text, MUST show the same logo wherever they present the software, its license or its documentation (README License section, website, package page, about or credits screen) and keep it and [NSAL-CREDITS.md](NSAL-CREDITS.md) with every copy: it is a condition of the license (LICENSE Sections 11.4 to 11.6, owner decision D16) ([ADOPTION.md](ADOPTION.md)).

## Copyright

Each copyright holder owns their own work. Contributors keep ownership of their contributions unless they sign a separate written assignment. Details: LICENSE Sections 5 and 6, [docs/copyright-ownership.md](docs/copyright-ownership.md) and [CLA.md](CLA.md).

## Versions and verification

Versions are `MAJOR.MINOR` and published as protected tags. See [VERSIONING.md](VERSIONING.md) to verify a copy against the official text. Beware of fake repositories and fake "official" emails.

## Documentation map

| You want to know | Read |
|---|---|
| The official license | [LICENSE](LICENSE) (NSAL 1.0, final); history in [VERSIONING.md](VERSIONING.md) and [CHANGELOG.md](CHANGELOG.md) |
| Which Nova license to choose | "Choosing a Nova license" above, [docs/legal-architecture.md](docs/legal-architecture.md) |
| Who owns what (copyright) | [docs/copyright-ownership.md](docs/copyright-ownership.md), [COPYRIGHT-AND-ATTRIBUTION.md](COPYRIGHT-AND-ATTRIBUTION.md) |
| Forking and modifying, with the Jerry and Alex illustration | [Support framework, Section 4](legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md#4-forking-and-redistribution), [examples/fork-and-attribution](examples/fork-and-attribution/README.md) |
| Attribution, with an example notice | [Support framework, Section 5](legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md#5-attribution-and-copyright-notices), [examples/fork-and-attribution](examples/fork-and-attribution/README.md) |
| Contributions and who owns them | [docs/contributor-rights.md](docs/contributor-rights.md), [CONTRIBUTING.md](CONTRIBUTING.md) |
| Redistribution | [REDISTRIBUTION-GUIDE.md](REDISTRIBUTION-GUIDE.md) |
| Violations and enforcement | [docs/enforcement-model.md](docs/enforcement-model.md), [Support framework, Section 7](legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md#7-alleged-license-violations) |
| Nova's role and its limits; the project owner's responsibilities | [Support framework, Sections 2, 3 and 12](legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md) |
| How a lawyer asks for official documents | [Support framework, Section 10](legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md#10-requests-from-project-owners-lawyers) |
| Keeping evidence | [Support framework, Sections 7 and 11](legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md#11-evidence-and-document-integrity) |
| Common questions | [FAQ.md](FAQ.md) |
| Example adoption, example fork, example false ownership case | [examples/independent-adoption](examples/independent-adoption/README.md), [examples/fork-and-attribution](examples/fork-and-attribution/README.md) |
| What is still open (owner decisions, release gates) | [legal/OWNER-DECISIONS-PENDING.md](legal/OWNER-DECISIONS-PENDING.md), [legal/RELEASE-READINESS.md](legal/RELEASE-READINESS.md) |

## Legal and technical documents

Controlling text: [LICENSE](LICENSE) (NSAL 1.0, final). The file [rc5/LICENSE](rc5/LICENSE) is the preserved RC5 candidate text. The RC4 text is preserved unchanged at [rc4/LICENSE](rc4/LICENSE) and the RC3 text at [rc3/LICENSE](rc3/LICENSE). The historical RC2 text is preserved at [versions/rc2/LICENSE](versions/rc2/LICENSE). The root LICENSE is the canonical source. Supporting documents explain the license and do not independently change its legal terms.
[Commercial use matrix](docs/commercial-use-matrix.md) | [Adoption standard](docs/adoption-standard.md) | [Contributor rights](docs/contributor-rights.md) | [Patent policy](PATENT-POLICY.md) | [Trademark policy](TRADEMARK-POLICY.md) | [Redistribution guide](REDISTRIBUTION-GUIDE.md) | [Copyright and attribution](COPYRIGHT-AND-ATTRIBUTION.md) | [Compliance guide](COMPLIANCE-GUIDE.md) | [Enforcement model](docs/enforcement-model.md) | [International notes](docs/international-considerations.md) | [Release integrity](docs/release-integrity.md) | [Security standard](docs/security-standard.md) | [Legal architecture](docs/legal-architecture.md) | [Support and enforcement framework](legal/SUPPORT-AND-ENFORCEMENT-FRAMEWORK.md)

Analysis notes: [commercial boundary](legal/COMMERCIAL-BOUNDARY-ANALYSIS.md) | [interoperability and redistribution](legal/INTEROPERABILITY-AND-REDISTRIBUTION.md) | [contributions](legal/CONTRIBUTION-ANALYSIS.md) | [ownership evidence](legal/OWNERSHIP-EVIDENCE.md) | [trademark research](legal/TRADEMARK-RESEARCH.md) | [third-party materials](legal/THIRD-PARTY-LICENSES.md).

Audit package: [legal/AUDIT-PACKAGE.md](legal/AUDIT-PACKAGE.md). Known defects: [legal/DRAFTING-DEFECTS.md](legal/DRAFTING-DEFECTS.md). Owner decisions: [legal/LEGAL-DECISIONS.md](legal/LEGAL-DECISIONS.md) (all of D0 to D16 decided or declared by the owner on 2026-12-04; D1 and D2 are owner declarations, not independently verified). Release readiness: [legal/RELEASE-READINESS.md](legal/RELEASE-READINESS.md).

## What NSAL does not claim

No guarantee of enforcement in any country, no compliance with any privacy or security law by adoption alone, and no claim that RC5 is a final stable release.

## Project files

[FAQ](FAQ.md) | [Adoption](ADOPTION.md) | [Contributing](CONTRIBUTING.md) | [CLA](CLA.md) | [Governance](GOVERNANCE.md) | [Security](SECURITY.md) | [Changelog](CHANGELOG.md) | [Code of Conduct](CODE_OF_CONDUCT.md) | [Notice](NOTICE)
