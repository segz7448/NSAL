# Legal decisions register

Nothing here is decided unless marked DECIDED. Do not publish invented legal details. D0 comes from the owner's brief of 2026-12-04. D15 comes from the owner's RC3 brief of the same date (iMessage 3:54 AM PST, recorded here as the owner's instruction). All of D1 to D14 are preserved unchanged in status. RC3 does not silently resolve any of them. The audit pass (2026-12-04) added a full decision record for each open item below; it changed no status and decided nothing.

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
| D12 | Name clearance for "NSAL" and "Nova" (preliminary web searches recorded; official trademark register searches and professional clearance not completed) | OPEN | counsel |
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

## Decision records

Format for each: question; current operative wording; why it matters; alternatives; consequences; recommended direction (only where justified); owner approval needed; counsel review needed; files affected; status. Status stays OPEN unless it says DECIDED. A recommendation is not a decision.

### D1: legal entity of Nova Inc.
- **Question:** exact name, type, jurisdiction of formation and address.
- **Current wording:** none. README, NOTICE, GOVERNANCE, CLA and COMMERCIAL-LICENSE name "Nova Inc."; GOVERNANCE, NOTICE and now README and CLA say entity details are unverified.
- **Why it matters:** the CLA grants rights to "Nova Inc."; commercial agreements name the Licensor; ownership claims depend on it.
- **Alternatives:** (a) owner supplies registry evidence; (b) name the project owner personally; (c) use the GitHub account name until an entity exists.
- **Consequences:** (a) clean; (b) and (c) change who the CLA grantee is and need counsel.
- **Recommendation:** (a). Nothing is invented meanwhile.
- **Owner approval:** yes (supply evidence). **Counsel:** yes. **Files:** README, NOTICE, GOVERNANCE, CLA, COMMERCIAL-LICENSE, OWNERSHIP-EVIDENCE.
- **Status:** OPEN.
- **Evidence required to close it:** a company registry extract or equivalent official record showing exact legal name, type, jurisdiction and address, plus the owner's written confirmation of which entity is the Licensor.

### D2: ownership of the NSAL text and Nova marks
- **Question:** authorship, assignments, employer claims, third-party rights, trademark ownership.
- **Current wording:** NOTICE: copyright 2026 Nova Inc. with ownership basis unverified; marks "claimed" with no registration.
- **Why it matters:** a licensor must own or control what it licenses (LICENSE 1.1, 5.7).
- **Alternatives:** supply evidence as listed in [OWNERSHIP-EVIDENCE.md](OWNERSHIP-EVIDENCE.md); or reword notices to state only what is evidenced.
- **Consequences:** unverified claims may be false statements; verified ones strengthen the grant.
- **Recommendation:** collect evidence privately; do not infer from Git history.
- **Owner approval:** yes. **Counsel:** yes. **Files:** NOTICE, OWNERSHIP-EVIDENCE, COPYRIGHT-AND-ATTRIBUTION, TRADEMARK-POLICY.
- **Status:** OPEN.
- **Evidence required to close it:** authorship and assignment records, employment or contractor terms covering the work, and for the marks, an owner statement of use plus any registrations; see OWNERSHIP-EVIDENCE.md. A GitHub account, a notice line or a company name in a document is not evidence.

### D3: governing law
- **Question:** which law governs.
- **Current wording:** 12.1: as stated in the Licensor's notice; otherwise ordinary private international law.
- **Why it matters:** interpretation and enforcement. **Alternatives:** per-adopter law in the notice (current); fixed law in the text; no clause. **Consequences:** see "Jurisdiction model" above. Fixed law forces Nova's choice on all adopters.
- **Recommendation:** none; counsel advice needed. No jurisdiction is selected.
- **Owner approval:** yes. **Counsel:** yes. **Files:** LICENSE 12.1, ADOPTION, templates/copyright-notice.txt, docs/international-considerations.md.
- **Status:** OPEN.
- **Evidence required to close it:** the owner's written choice of the model (adopter-specific or fixed) and, if fixed, the named law, with counsel's written review.

### D4: venue and jurisdiction
- **Question:** where disputes are heard. **Current wording:** same as D3 (12.1).
- **Alternatives:** venue in the Licensor's notice (current); fixed venue; none. **Consequences:** a stated venue helps predictability and may fail for consumers or in some countries.
- **Owner approval:** yes. **Counsel:** yes. **Files:** LICENSE 12.1, docs/international-considerations.md. **Status:** OPEN.
- **Evidence required to close it:** the owner's written choice of venue model and counsel's written review of it for the chosen law.

### D5: dispute resolution
- **Question:** courts or arbitration. **Current wording:** none beyond 12.1.
- **Alternatives:** courts; arbitration; tiered (negotiation then court or arbitration). **Consequences:** arbitration adds cost and has its own enforcement rules; courts are public. No automatic choice.
- **Owner approval:** yes. **Counsel:** yes. **Files:** LICENSE 12, docs/international-considerations.md. **Status:** OPEN.
- **Evidence required to close it:** the owner's written choice of mechanism (court, arbitration, other) and counsel's written review; no mechanism is selected today.

### D6: CLA acceptance mechanism
- **Question:** how acceptance is made and recorded. **Current wording:** CLA.md 5 designs a record; nothing implemented.
- **Alternatives and process:** see [docs/cla-acceptance-process.md](../docs/cla-acceptance-process.md): signing provider, signed agreement in private storage, signed commit with recorded sign-off, GitHub plus external record. A pull request comment alone is not treated as proof.
- **Consequences:** the weaker the method, the weaker the proof of relicensing rights.
- **Recommendation:** a signed record kept privately, method chosen by the owner after counsel advice. The audit pass built a proposal and a validator; they are not active.
- **Owner approval:** yes (method and storage). **Counsel:** yes. **Files:** CLA.md, CONTRIBUTING.md, docs/cla-acceptance-process.md, docs/contributor-rights.md, templates/cla-acceptance-record*, tools/cla-record-check.py.
- **Status:** OPEN (process drafted, not active).
- **Evidence required to close it:** the owner's written selection of an acceptance method and private storage, counsel review of CLA.md and the process, and a first valid record that passes enforcement mode of tools/cla-record-check.py.

### D7: commercial relicensing rights in the CLA
- **Question:** may Nova relicense contributions commercially. **Current wording:** CLA.md 3(c): disclosed, only as part of the project, not alone, no assignment.
- **Alternatives:** keep as drafted; remove (NSAL-only inbound); replace with assignment (not recommended as default). **Consequences:** removing it ends the commercial relicensing model for contributions (LICENSE 6.1 gives none). See the example in [CONTRIBUTION-ANALYSIS.md](CONTRIBUTION-ANALYSIS.md).
- **Owner approval:** yes. **Counsel:** yes. **Files:** CLA.md, docs/contributor-rights.md. **Status:** OPEN, drafted as disclosed grant.
- **Evidence required to close it:** the owner's written choice among the alternatives and counsel's written review of CLA.md 3(c) for the chosen model.

### D8: internal corporate production use
- Question, wording ("A", LICENSE 1.10(c), 1.13), alternatives A, B, C: see above and the detailed comparison in [COMMERCIAL-BOUNDARY-ANALYSIS.md](COMMERCIAL-BOUNDARY-ANALYSIS.md) Section 2.
- **Recommendation:** none made; the trade-off is a policy choice. **Owner approval:** yes. **Counsel:** yes for drafting. **Files:** LICENSE 1.10(c), 1.13; docs/commercial-use-matrix.md; FAQ; README. **Status:** OPEN, wording preserved.
- **Evidence required to close it:** the owner's written choice of Alternative A, B or C and counsel's drafting review; any text change is a new RC and a new checksum.

### D9: donations and sponsorship
- Alternatives A, B, C with examples: [COMMERCIAL-BOUNDARY-ANALYSIS.md](COMMERCIAL-BOUNDARY-ANALYSIS.md) Section 3. Text silent. **Recommendation:** none. **Owner approval:** yes. **Counsel:** yes. **Files:** LICENSE 1.10; matrix rows 29, 30, 33; scenarios 33, 34; FAQ. **Status:** OPEN.
- **Evidence required to close it:** the owner's written choice of Alternative A, B or C for donations, sponsorship and paid support, and counsel's drafting review.

### D10: patent termination
- **Current wording:** 7.2, 7.3 (narrow trigger, patent licenses only). Alternatives A, B, C above. **Consequences:** B and C deter patent suits more; they also risk users losing rights over unrelated claims. **Recommendation:** none; counsel first.
- **Owner approval:** yes. **Counsel:** yes. **Files:** LICENSE 7, PATENT-POLICY, CLA 3(d). **Status:** OPEN.
- **Evidence required to close it:** counsel's written advice on the patent termination model and the owner's written choice.

### D11: general legal provisions
- **Current wording:** 12.2 to 12.8: severability, entire agreement, waiver, assignment, interpretation, acceptance by use and electronic acceptance, export. Drafted as a proposal.
- **Open points for counsel:** whether acceptance by use is effective in the relevant places; whether the entire agreement clause (12.3) conflicts with the CLA or notice; enforcement in other countries; assignment (12.5) of a Licensor's copyright against Section 3.4.
- **Owner approval:** yes after counsel. **Files:** LICENSE 12, docs/international-considerations.md. **Status:** OPEN.
- **Evidence required to close it:** counsel's written review of LICENSE Section 12 for severability, entire agreement, waiver, assignment, acceptance by use and international enforcement, and the owner's written approval of any change.

### D12: trademark clearance
- **Current wording:** 8.3 claims nothing; TRADEMARK-POLICY claims nothing. Preliminary web search only: [TRADEMARK-RESEARCH.md](TRADEMARK-RESEARCH.md). **No clearance is claimed.**
- **Alternatives:** counsel clearance in chosen jurisdictions; rename; proceed at the owner's risk. **Owner approval:** yes. **Counsel:** yes. **Files:** NOTICE, TRADEMARK-POLICY, TRADEMARK-RESEARCH. **Status:** OPEN.
- **Evidence required to close it:** official register search reports for the chosen jurisdictions (for example USPTO, EUIPO, WIPO, UKIPO), a common-law, domain and company-registry search, and counsel's written clearance opinion. The preliminary web searches in TRADEMARK-RESEARCH.md do not meet this.

### D13: authorized legal maintainer and second reviewer
- **Current state:** one maintainer, `segz7448`; no second reviewer.
- **Proposed process (roles only):** [GOVERNANCE.md](../GOVERNANCE.md) "Review controls". Named people are placeholders: `[LEGAL MAINTAINER]`, `[SECOND REVIEWER]`, `[RELEASE APPROVER]`. No one is named.
- **Owner approval:** yes (names and roles). **Counsel:** no. **Files:** GOVERNANCE, CODEOWNERS, docs/security-standard.md. **Status:** OPEN.
- **Evidence required to close it:** the owner's written naming of the legal maintainer, second reviewer and release approver, plus a repository ruleset that actually enforces required approvals and code owner review, verified in the repository settings.

### D14: license of this repository's own files
- **Question:** which license governs the repository's documentation, scripts, examples and other material.
- **Current wording:** the root `LICENSE` is the NSAL RC3 text, which the repository also publishes as a candidate. LICENSE 1.2 says Covered Software is "material that carries the notice". The repository's NOTICE carries a notice, but no file says which files are covered. The universal text does not decide it.
- **Why it matters:** documentation, the validator and examples may be copied; their terms are unstated. GitHub also reads the root LICENSE as the project's license.
- **Alternatives:** (a) NSAL covers every file; (b) NSAL covers only the license texts, a permissive license covers docs, scripts and examples (this adds a second license and needs care with D15's "not dual license" scope: D15 concerns the NSAL text, not the repository files); (c) separate licenses by folder, stated in NOTICE.
- **Consequences:** (a) restricts adopters copying templates and scripts commercially; (b) and (c) need another license choice and clear file scoping.
- **Recommendation:** none; owner choice. **Counsel:** yes. **Files:** NOTICE, README, LICENSE usage, templates, examples. **Status:** OPEN.
- **Inventory of repository materials by category (for the owner's decision; no category has a decided status):**
  - License texts: `LICENSE`, `rc3/LICENSE`, `versions/rc2/LICENSE`. These are the NSAL text itself, not covered by a separate repository license question. Never edited without a new version.
  - Documentation: root `*.md` files, `docs/`, `legal/`, `decisions/`, `examples/use-cases.md`.
  - Scripts and validation tools: `tools/nsal-check.sh`, `tools/cla-record-check.py`, `tests/run-tests.sh`, `.github/workflows/documentation-check.yml`.
  - Templates intended for copying by adopters: `templates/`.
  - Examples: `examples/basic-project` (an 8 line example notice that is named LICENSE but is not the license text), `examples/commercial-request`, `examples/independent-adoption`.
  - Governance and configuration: `.github/CODEOWNERS`, `.github/SECURITY.md`, `.github/ISSUE_TEMPLATE/`.
  - Copied third party material: none identified. `legal/THIRD-PARTY-LICENSES.md` records what was checked; the license text drafting foundations are decision D15.
- **Consequence for people copying files, today:** no file says which terms apply to documentation, scripts, templates or examples. A copier cannot tell whether NSAL (with its Commercial Use limit) applies to a copied template or script. The repository is not dual licensed and no second license is added.
- **Evidence required to close it:** the owner's written decision on which terms govern documentation, scripts, templates and examples (see the inventory in the D14 record), reviewed by counsel, then recorded in NOTICE and README.

### D15: drafting foundations
- Recorded owner decision, user message of 2026-12-04 3:54 AM PST (phonemsg-01M90EFBPXYZZV3NJ77DDJNTAE) and repeated in the current audit brief. Preserved unchanged. NSAL is not a dual license and not "MIT OR Apache". **Status:** DECIDED.
