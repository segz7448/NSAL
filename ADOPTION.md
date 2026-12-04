# Adopting NSAL

You can use NSAL for software you own. Nova gets no rights in your software by this.

1. **Check fit.** NSAL is source-available. It blocks free commercial use. If you want an open source license, use an OSI-approved one.
2. **Check ownership.** Make sure you own the code, or have the owners' permission. Third-party code keeps its own license.
3. **Pick a version.** Take the text from the root `LICENSE` of this repository, the canonical RC3 source (`rc3/LICENSE` is an identical preserved copy; candidate only, no final release exists). Verify it using [VERSIONING.md](VERSIONING.md). Do not edit the text.
4. **Add files.** Save it unmodified as `LICENSE` in your repo root. The text names no Licensor. Add the notice from [templates/copyright-notice.txt](templates/copyright-notice.txt) with your name, year and **your own** commercial contact. Do not use Nova's address.
5. **State the version.** Write "NSAL 1.0" in your README. Tooling may use `LicenseRef-NSAL-1.0` (a custom identifier, not an official SPDX one).
6. **Explain it to users.** Use [templates/adoption-notice.txt](templates/adoption-notice.txt). Add your commercial request instructions ([templates/commercial-request.txt](templates/commercial-request.txt)).
7. **Contributors.** Under rc3/LICENSE 6.1 a Contribution is licensed to you under NSAL only, with no assignment and no right to relicense commercially. If you want more, write your own contributor agreement and record acceptances (see [docs/contributor-rights.md](docs/contributor-rights.md)). Do not claim ownership of others' code.
8. **Get your own legal review.** NSAL 1.0 RC3 has not been reviewed by a lawyer; the steward's owner waived counsel review for the steward's own decisions (2026-12-04), which says nothing about your adoption.
9. **Optional: show the license identity.** You may place the animated NOVA INC. logo under the `## License` heading of your own README to show that your project uses the NSAL license family. This is optional, not a condition of the license, and it does not mean Nova owns, approves or endorses your project. The logo is an unregistered mark of Nova Inc. (owner-declared, not independently verified); no trademark rights are granted by showing it. Copy this snippet:

````html
<p><img src="https://raw.githubusercontent.com/segz7448/NSAL/main/assets/nova-inc-logo.svg" alt="NOVA INC. (animated logo)" width="168" height="36"></p>
````

Your version stays fixed until you choose to change it. New NSAL versions never override an earlier grant.

Optional: state governing law and venue in your notice (rc3/LICENSE 12.1). If you state none, ordinary rules of private international law apply. Ask counsel before choosing.
