# Adopting NSAL

You can use NSAL for software you own. Nova gets no rights in your software by this.

1. **Check fit.** NSAL is source-available. It blocks free commercial use. If you want a license that allows free commercial use, choose a different license.
2. **Check ownership.** Make sure you own the code, or have the owners' permission. Third-party code keeps its own license.
3. **Pick a version.** Take the text from the root `LICENSE` of this repository, the canonical NSAL 1.0 text (`rc5/LICENSE` is the preserved RC5 candidate; `rc4/LICENSE` and `rc3/LICENSE` are older candidate texts kept as history). Verify it using [VERSIONING.md](VERSIONING.md). Do not edit the text.
4. **Add files.** Save it unmodified as `LICENSE` in your repo root. The text names no Licensor. Add the notice from [templates/copyright-notice.txt](templates/copyright-notice.txt) with your name, year and **your own** commercial contact. Do not use Nova's address.
5. **State the version.** Write "NSAL 1.0" in your README.
6. **Explain it to users.** Use [templates/adoption-notice.txt](templates/adoption-notice.txt). Add your commercial request instructions ([templates/commercial-request.txt](templates/commercial-request.txt)).
7. **Contributors.** Under LICENSE 6.1 a Contribution is licensed to you under NSAL only, with no assignment and no right to relicense commercially. If you want more, write your own contributor agreement and record acceptances (see [docs/contributor-rights.md](docs/contributor-rights.md)). Do not claim ownership of others' code. The voluntary contributor pool in CLA.md Section 7 (10% aggregate maximum, exactly six months, no guaranteed payment) is controlled by the applicable Licensor or rights holder; for your own independent project that is you, not Nova Inc., and nothing obliges you to set one up.
8. **Your own situation.** The project's attorney review milestone covers the NSAL text ([legal/LEGAL-REVIEW.md](legal/LEGAL-REVIEW.md)). It says nothing about your own adoption, contracts or jurisdiction, which stay your decisions.
9. **Required: show and keep the NOVA INC. logo.** NSAL Section 11.4 makes this a condition of every right the license gives, for everyone who uses, copies, modifies, distributes, hosts or ships the software or copies the text. Show the animated logo, unaltered and at least 168 by 36 pixels, as the first item under the `## License` heading of your README and wherever you present the software, its license or its documentation (website, package page, and any about or credits screen of an application). Keep the logo and `NSAL-CREDITS.md` with every copy, modification and distribution, and carry them into any bundle, package, image or hosted service you add the software to. Do not remove, alter, hide or replace them. Not doing so is a material breach (Sections 9.1 and 11.6). The logo shows only that the software uses NSAL. It does not mean Nova owns, approves or endorses your project, and it gives Nova no right in your software. The logo is a mark of Nova Inc. (trademarked; clearance completed and publicly verified); no trademark rights are granted by showing it. Run `tools/nsal-logo.sh insert README.md` to add the logo and create `NSAL-CREDITS.md`, `tools/nsal-logo.sh check .` to verify them, `tools/nsal-logo.sh snippet html` for a website or about screen, or copy this snippet (also in [templates/readme-license-section.md](templates/readme-license-section.md) and [templates/NSAL-CREDITS.md](templates/NSAL-CREDITS.md)):

````html
<p><a href="https://license.novamail.store/"><img src="https://raw.githubusercontent.com/segz7448/NSAL/main/assets/nova-inc-logo.svg" alt="NOVA INC. (animated logo)" width="168" height="36"></a></p>
````

Your version stays fixed until you choose to change it. New NSAL versions never override an earlier grant.

Optional: state governing law and venue in your notice (rc3/LICENSE 12.1). If you state none, ordinary rules of private international law apply. Ask counsel before choosing.
