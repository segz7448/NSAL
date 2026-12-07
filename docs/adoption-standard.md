# Independent adoption standard

How a developer adopts NSAL without giving Nova Inc. anything. Practical steps are in [ADOPTION.md](../ADOPTION.md). This document sets the rules and a checklist.

## Rules

1. The adopter is the Licensor of their own software and names themselves as copyright holder.
2. The adopter provides their own commercial contact. `osh@novamail.store` is the contact for Nova-owned software only and must not be used for another adopter's project.
3. Nova Inc. gets no ownership, revenue, approval right or endorsement from an adopter's use. Nova is not a party to the adopter's agreements with their customers.
4. The adopter must not say Nova owns, approved or endorses their software.
5. The adopter copies the unmodified LICENSE of one chosen version and names that version. A changed text must not be called NSAL (LICENSE 11.1).
6. Adopters may say "licensed under NSAL version X" as a factual statement. This is not a claim of Nova affiliation.
7. Contributors keep their copyright unless they sign a separate written assignment. A project that wants commercial relicensing of contributions needs its own reviewed contributor agreement (see [contributor-rights.md](contributor-rights.md)).
8. Adopters stay on the version named in their notice until they change it by an express, recorded act.

## Notice

```text
Copyright (c) [YEAR] [COPYRIGHT HOLDER]
Licensed under the Nova Source Available License (NSAL) version 1.0.
Commercial licensing contact: [PROJECT OWNER'S CONTACT]
Governing law and venue (optional): [IF CHOSEN]
Dispute resolution (optional): [COURTS OR ARBITRATION, IF YOU CHOOSE ONE]
```

License 12.1 also mentions dispute resolution in the notice; the template has an optional field for it (R3-12, closed by owner decision 2026-12-04). This matches [templates/copyright-notice.txt](../templates/copyright-notice.txt) and the notice block in rc3/LICENSE. The RC3 license text names no Licensor, so copying it unchanged never copies Nova's name as holder (DD-9).

## Conformance checklist

- [ ] Section references in this standard are to rc3/LICENSE.
- [ ] LICENSE is an unmodified copy of one NSAL version, and the version is stated in the README.
- [ ] Notice names the real copyright holder and year.
- [ ] Notice names the adopter's own commercial contact, not Nova's (unless Nova owns the project).
- [ ] No claim that Nova owns or endorses the project.
- [ ] Third-party code and its licenses are listed.
- [ ] Contribution terms are stated: none, DCO, a CLA, or an assignment. Assignments are never automatic.
- [ ] No private agreements, personal data or secrets are in the repository.

Run `tools/nsal-check.sh notice <path>` and `tools/nsal-check.sh version <path>` for the mechanical parts. It cannot judge legal compliance. See [COMPLIANCE-GUIDE.md](../COMPLIANCE-GUIDE.md).

## Outside reader adoption test (prepared 2026-12-06; execution awaits an external tester)

Gate J of [legal/RELEASE-READINESS.md](../legal/RELEASE-READINESS.md) asks whether an outside reader can adopt NSAL using the repository documentation alone. Everything up to the test run is prepared here; the run itself needs an independent external participant and has not happened. No successful test is claimed.

- **Exact adoption scenario.** An outside developer adopts NSAL 1.0 for a small project of their own, starting from the public repository only: [README.md](../README.md), [ADOPTION.md](../ADOPTION.md), this standard, [templates/copyright-notice.txt](../templates/copyright-notice.txt), the `LICENSE` of tag `nsal-1.0`, and [examples/independent-adoption](../examples/independent-adoption/README.md). The expected end state is the conformance checklist above, fully checked.
- **Prepared test environment.** A clean copy of the release archive `NSAL-1.0.tar.gz` (SHA-256 `8bfc7e95c512a5a0912f66045f853d304b3f5360b91ab5d31be9ab1b10db6c62`, matching the release's `SHA256SUMS`; updated 2026-12-07 for the retargeted release, earlier hash `caff12bc...2c53` historical) extracted into an empty directory, plus a fresh empty project folder for the tester to license. The tester receives only this public material. No hidden explanations, verbal guidance or undocumented assumptions are given.
- **Procedure.** The tester follows ADOPTION.md and the checklist unaided and says out loud what they look for. The observer records every point of confusion, missing instruction, failed step or ambiguity in the findings log below. Documentation defects are corrected, then the test is repeated with the corrected documents.
- **Independence rule.** The tester must be a genuinely outside reader. A member of the project team is never represented as the independent reader.
- **Findings log.** Empty: the test has not been executed. When it runs, each finding is recorded here with the date, the document at fault, the correction and the retest result.
- **Outstanding action.** The owner arranges the independent external adoption tester. Status: BLOCKED: awaiting an independent external adoption tester.

## Brand identity (required)

Anyone who uses, copies, modifies, distributes, hosts or ships NSAL-covered software, or copies the license text, MUST show the animated NOVA INC. logo wherever they present the software, its license or its documentation: the first item under the `## License` heading of the README, every website or package page that names NSAL, and any about, credits or licenses screen of an application. They MUST keep the logo and `NSAL-CREDITS.md` with every copy, modification and distribution and carry them into any bundle, package, image or hosted service. This is a condition of the license (LICENSE Sections 11.4 to 11.6, owner decision D16), not a courtesy, and nobody may remove, alter, hide or replace the logo. It does not make Nova a party to the adopter's project, gives Nova no right in the adopter's software, and is not an endorsement or affiliation claim (rule 4). This reconciles with rule 4: the condition requires showing an identity only, and nothing else about the adopter's software or rights changes. The logo is a mark of Nova Inc. (trademarked; clearance completed and publicly verified), and no trademark rights are granted by showing it. `tools/nsal-logo.sh insert` adds the logo and creates `NSAL-CREDITS.md`, and `tools/nsal-logo.sh check` verifies them. A person who only runs the software as received presents it nowhere and so has nothing to show, but may not remove or hide the logo where the software already shows it.

Copyable snippet:

````html
<p><a href="https://license.novamail.store/"><img src="https://raw.githubusercontent.com/segz7448/NSAL/main/assets/nova-inc-logo.svg" alt="NOVA INC. (animated logo)" width="168" height="36"></a></p>
````

## Conformance is self-declared

Nova does not certify adopters. A project stating that it follows this standard is making its own statement. Nova has no authority over an adopter's project.
