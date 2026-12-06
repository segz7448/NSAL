# Nova support and enforcement framework (explanation, not part of the license)

Status: supplementary documentation, added 2026-12-04 on the owner's instruction. It is not a license term, not legal advice and not legal review, and it has not been reviewed by a lawyer. It creates no obligation under NSAL. Section numbers refer to the root [LICENSE](../LICENSE) (NSAL 1.0 RC4, candidate). The license text controls if anything here differs from it.

NASL and NSAL are two separate licenses with separate operative terms. This framework describes one shared way of thinking about Nova's role. It does not merge the licenses, and where their terms differ this document says so. The NASL counterpart is in the NASL repository (https://github.com/segz7448/NASL), which is the only authoritative place for NASL.

## 1. Purpose and scope

This framework explains what Nova does and does not do for the people and organizations that publish software under NSAL, and for the lawyers they may hire. It covers licensing, forks, attribution, suspected violations, requests for documents and the limits of Nova's role.

It applies to the licensing model Nova maintains for both NASL and NSAL, while keeping their operative terms apart. It is a companion to the license. It does not replace, amend or add to [LICENSE](../LICENSE). The existing explanations it builds on are [docs/enforcement-model.md](../docs/enforcement-model.md) (termination and cure), [docs/copyright-ownership.md](../docs/copyright-ownership.md), [docs/contributor-rights.md](../docs/contributor-rights.md), [COPYRIGHT-AND-ATTRIBUTION.md](../COPYRIGHT-AND-ATTRIBUTION.md) and [REDISTRIBUTION-GUIDE.md](../REDISTRIBUTION-GUIDE.md). This file is the single place for the support model; it does not repeat those documents.

## 2. Nova's role as license maintainer

Nova maintains the official NSAL text, its version history ([VERSIONING.md](../VERSIONING.md), [CHANGELOG.md](../CHANGELOG.md)), the explanatory documents in this repository and the repository's own governance ([GOVERNANCE.md](../GOVERNANCE.md)). Publisher and steward of the text is Nova Inc. ([legal/LEGAL-DECISIONS.md](LEGAL-DECISIONS.md) D1, D2).

Two things are kept apart throughout this framework, because they are different rights held by different people:

| | Whose right | What it covers | Who decides what to do about a problem |
|---|---|---|---|
| Nova's own rights | Nova Inc. (D1, D2) | The NSAL text, its name and version labels, the NOVA INC. logo and credits file, Nova's official documentation | Nova, through the process in Section 7, part B |
| The project owner's rights | The project owner (in the example, Jerry) | Jerry's copyright in Jerry's original project | Jerry, with a lawyer Jerry chooses and pays |

If Nova receives a complaint about Jerry's copyright, Nova does not decide it. Jerry and Jerry's lawyer decide what action to take, and Nova may provide its own official documentation and the factual records it actually holds (Sections 9 and 10). If Nova receives a complaint about misuse of Nova's own license identity, logo or official documentation, Nova treats that as its own matter under Section 7, part B, and that process does not stand in for Jerry's rights.

That role covers the license text and these materials only. It does not make Nova the copyright owner, licensor, partner or representative of any project that uses NSAL (LICENSE, opening paragraph; Section 11.5). A project that applies NSAL has its own Licensor, named in its own notice.

## 3. Project owner and copyright ownership

Applying NSAL to a project does not transfer the project to Nova (LICENSE 5.1, 11.5). The project owner keeps whatever copyright they actually hold. NSAL does not assume that the person who applies it owns everything in the repository: each Licensor grants rights only in what they own or are authorized to license (1.1, 5.7).

A fork, contribution, modification or redistribution does not by itself move ownership of the original work (5.1, 5.2, 5.3). NSAL does not assume that contributors have assigned their copyright to the repository owner: a contribution is licensed under NSAL alone unless the parties sign a separate agreement, and an assignment needs its own express agreement (6.1, 6.2). Nova's CLA is a draft and is not in force ([CLA.md](../CLA.md), [docs/cla-acceptance-process.md](../docs/cla-acceptance-process.md)). A project may adopt its own contribution policy; that policy is separate from the license.

Project owner responsibilities. Jerry, as the owner of his project, is responsible for:

- establishing and keeping his own evidence of ownership;
- choosing and applying the correct license and keeping his copyright notices;
- monitoring his project as he thinks appropriate;
- deciding whether to pursue a suspected violation, and whether to negotiate, send a notice, file a claim or do nothing;
- choosing, hiring and paying his own lawyer, and giving that lawyer the evidence.

Nova is not Jerry's lawyer, law firm, legal representative, copyright owner, litigation team or private investigator, and it is not the enforcement authority for every project that uses a Nova license.

## 4. Forking and redistribution

Terms used here follow LICENSE Section 1 and are different things:

| Term | Meaning in this framework |
|---|---|
| Original project | The Licensor's repository and the Original Work as first released under NSAL (1.3). |
| Fork | A separate copy of the repository under another account. A fork is a hosting fact. It is not a transfer of ownership. |
| Modified fork | A fork where files were changed. Changes are Modifications (1.4). |
| Derivative work | A work based on the Original Work that is, as a whole, original authorship. It is a Modification (1.5). Software that only interoperates through published interfaces, runs as a separate program or links without copying or deriving from the code is not a Modification (1.5, 5.8). |
| Independent contribution | An Original Modification or Contribution that its author wrote. Its author owns it (5.2, 6.1). |
| Redistribution | Making a copy of Covered Software available to anyone else (1.8). Letting people use a running copy over a network is not Distribution (1.8). |
| Original copyright | The Licensor's copyright in the Original Work. |
| Contributor copyright | The copyright of whoever wrote an Original Modification or Contribution (5.2, 5.4, 6.1). |

### Illustration: Jerry, Alex and the license

This is an illustration of the example below. It describes a way of thinking about ownership and licensing, not a license term.

```text
                    JERRY
             Original project owner
                       |
                       |
              Creates original work
                       |
                       v
              JERRY'S ORIGINAL CODE
                       |
                       |
             Selects a Nova license
                       |
              +--------+--------+
              |                 |
             NASL              NSAL
              |                 |
              +--------+--------+
                       |
                       v
                ALEX FORKS IT
                       |
                       v
                ALEX MODIFIES IT
                       |
             +---------+---------+
             |                   |
       Jerry retains        Alex may own
       original copyright   original contribution
             |                   |
             +---------+---------+
                       |
                       v
             Applicable license terms
             continue to govern the work
```

In ordinary language: Jerry writes a project and owns the copyright in what he wrote, unless someone else holds a real right in it. He picks NASL or NSAL and applies it. Alex copies (forks) the project and changes it. Forking does not hand Jerry's copyright to Alex, and changing the code does not make Alex the author of Jerry's original work. Alex may own the copyright in the new parts Alex wrote himself, but that does not make Alex the owner of the whole project. The license Jerry chose keeps governing Jerry's original work, and Alex must keep the notices and meet the conditions that license actually contains. Choosing a Nova license does not give Nova ownership of Jerry's project or of Alex's contribution, and not every contribution belongs to Jerry.

Whether a developer may fork or modify depends on the license that applies. Under NSAL, noncommercial viewing, running, modifying and distributing are allowed if Section 4 and the other conditions are met (2.1). Commercial Use needs a written Commercial Agreement with the Licensor (3, 4.4, 5.5). Under NASL, commercial and noncommercial use are both permitted (NASL LICENSE Section 2), subject to its own conditions (Section 4 and the About-this-document condition). Permission under one license says nothing about the other.

### Example: Jerry and his project

**A. Original repository.** Jerry publishes `github.com/jerry/example-project` with his own code, his copyright notice, the license he chose, and the documentation. Jerry is the original project owner to the extent of the rights he actually holds. Nova is not the owner, and Jerry stays responsible for keeping evidence of his own authority to license.

**B. A developer forks it.** Another developer forks it into `github.com/developer/example-project` and changes it. The fork is a separate repository. It does not make the developer the owner of Jerry's original work. The developer may own the copyright in the original contributions they write. The license that Jerry applied still governs Jerry's original material. Under NSAL the notices in LICENSE 4.1 must be kept; under NASL the conditions in NASL Section 4 apply. No additional attribution requirement exists beyond what the applicable license states.

**C. A modified version is redistributed.** The developer publishes a modified version elsewhere. Under NSAL that is Distribution. It may be done noncommercially with the license text, the notices, change marks, any NOTICE file and the NOVA INC. logo and logo notice file (4.1, 11.4), and the developer licenses their own Original Modifications to recipients under NSAL as a condition of Distribution (5.4). Commercial Distribution needs a Commercial Agreement (4.4). NASL permits modified and commercial redistribution if its Section 4 conditions are met, and it lets the modifier add different terms for their own modifications. The two licenses are not interchangeable here.

**D. Alleged removal of required notices.** A developer allegedly removes a copyright or license notice that the license requires to be kept. Under NSAL, removing required notices is named as a material breach (9.1). Under NASL, failing a Section 4 condition is a violation that ends the license grant automatically, with a 30 day cure window (NASL Section 11). Other legal claims may also exist depending on the facts and the law that applies. The project owner may preserve evidence and talk to their own lawyer. Nova may provide the documents described in Section 9. Nova does not become the owner's lawyer or enforcement agent.

**E. False ownership claim.** A developer allegedly presents Jerry's work as their own. These are different things and are not treated as identical: claiming ownership of the developer's own original contributions (which can be true); claiming ownership of the entire original project (a false claim of ownership, named in NSAL 9.1); failing to keep required notices (4.1(b)); making an inaccurate statement about where the project came from (which may or may not break a specific license condition); and breaking one particular license condition. Before making any claim, the project owner should identify the exact conduct, the evidence, and the legal basis, with their own lawyer.

### Example notice (illustration only)

This is an example of a notice a fork might carry. It is not a mandatory legal form. The real notice has to be adapted to the actual project and license, and it does not replace the notices and license text the applicable license requires.

```text
This project is based on:

Original project: Jerry's Project
Original author: Jerry
Original repository: [repository URL]
Original license: [NASL or NSAL version]

Modifications:
This fork contains modifications made by Alex.

Original copyright notices and applicable license
notices have been preserved.

Copyright in independently original contributions
remains subject to the applicable law and agreements.
```

### Example: a false ownership claim (illustration only)

```text
Incorrect:

Alex forks Jerry's project, changes the README and
announces that Alex created the original project.

Correct:

Alex identifies the project as a fork or derivative
of Jerry's original project, preserves applicable
notices, identifies Alex's own modifications and
does not claim Jerry's original work as Alex's own.
```

The first case misdescribes who created the original work. Whether it breaks a particular license condition, creates another legal claim, or is only a misleading statement depends on the facts, the license text that applies and the law of the place. This example does not decide anyone's liability. The five situations below are different and are not treated as identical violations:

| Situation | What it is | Where the rule comes from |
|---|---|---|
| A. Removing or altering a copyright or license notice | A breach if the operative license requires the notice to be kept | The license text: NSAL 4.1(b) and 9.1; NASL Section 4(c) |
| B. Not giving attribution where the license requires it | A breach only to the extent the license requires attribution | The license text. Neither license requires crediting the owner by name beyond the notices (Section 5 table) |
| C. Not marking modifications where the license requires it | A breach only to the extent the license requires change notices | NSAL 4.1(c); NASL Section 4(b) |
| D. Falsely presenting someone else's original work as one's own | A false statement about authorship. NSAL 9.1 lists false claims of ownership among its examples of a material breach (a breach of the Sections 9.1 names, not a free-standing prohibition); the NASL text read on 2026-12-05 has no condition of that kind, so under NASL the question turns on the other conditions, general law and the facts | NSAL 9.1; otherwise general law |
| E. Owning a new contribution while keeping the upstream copyright intact | Normal and lawful. It is not a violation | NSAL 5.2, 6.1; NASL Sections 5 and 6 |

Remedies depend on the license, the facts and the jurisdiction. Guidance here is explanation, not a license condition. Whether the two licenses should add an express, separate prohibition on false ownership claims is an open owner question (Decision 1 in [OWNER-DECISIONS-PENDING.md](OWNER-DECISIONS-PENDING.md)) and nothing in this file adds one.

## 5. Attribution and copyright notices

The table below reports what each license text actually says. It was filled from the NSAL LICENSE in this repository and from NASL `LICENSE` at https://github.com/segz7448/NASL commit `97eecad68d7691f2e8b64f708eaf2e0aa3f898f5`. Only the license text creates a duty. Everything labelled "recommended" is practice, not a requirement.

| Attribution issue | NASL actual requirement | NSAL actual requirement | Documentation action |
|---|---|---|---|
| Preserve original copyright notice | Required for Derivative Works that are distributed: keep all copyright, patent, trademark and attribution notices from the Source form, except those that do not pertain to the Derivative Work (Section 4(c)). | Required when You Distribute: keep all copyright, patent, trademark, attribution and NSAL notices from the Source Form, and put the notice and a pointer to the license where a recipient will see it (4.1(b)). Removing required notices is a material breach (9.1). | State the difference: NASL limits this duty to notices that pertain to the Derivative Work; NSAL has no such exception in 4.1(b). |
| Preserve license text or notice | Required: give every recipient a copy of the License (Section 4(a)). The Appendix says a source header does not replace the full LICENSE file. | Required: give every recipient a copy of the license text (4.1(a)). | Both require a copy of the license. Neither is satisfied by a link alone. |
| Credit the original project owner | No separate duty to credit the owner by name beyond keeping the attribution notices in Section 4(c) and (d). Adding your own attribution notice is allowed (4(d)). | No separate duty to credit the owner by name beyond keeping the notices in 4.1(b). Adding your own copyright notice and attribution to your Original Modifications is allowed (4.1, last sentence). | Say that public credit beyond the notices is a recommended practice and not a license requirement under either license. |
| Identify modified files or versions | Required: modified files must carry prominent notices that You changed them (Section 4(b)). | Required: mark each changed file or component as changed, say what You changed and who changed it, and do not remove earlier change notices (4.1(c)). | NSAL asks for more detail (what and who) than NASL (that You changed it). |
| Preserve attribution in forks | A fork that is distributed as a Derivative Work must keep the Section 4(c) and 4(d) notices. A fork that is only hosted and not distributed does not trigger 4(a) by itself (Section 4, closing paragraph) but still triggers the Nova identity display where the service presents the Work. | A fork that You Distribute must keep the 4.1(b) notices. Hosting a running copy is not Distribution (1.8) but is addressed in Section 1.10(b). The logo duty in 11.4 reaches anyone who hosts Covered Software. | Explain Distribution against hosting for each license separately. |
| Redistribution conditions | Commercial and noncommercial redistribution are both allowed if Section 4 is met. The modifier may add different terms for their own modifications and does not have to publish source (4, last paragraph). | Noncommercial redistribution only, if 4.1 is met. Commercial Distribution needs a Commercial Agreement (4.4). The modifier licenses their own Original Modifications to recipients under NSAL when Distributing (5.4). Publishing source of Your Modifications is not required (4.5). | Do not present one license's permissions as the other's. |
| Additional notices | Include a readable copy of the attribution notices of any NOTICE file that pertain to the Derivative Work (Section 4(d)). Required Nova identity display: show the animated Nova Inc. logo and the statement "Licensed under the Nova All-purpose Software License (NASL), Version 1.0" wherever the Work, its license, documentation or credits are presented, and under any license heading (Section 4, "Nova identity display", and condition 4(e)). The About-this-document section sets the same display as a condition for reproducing the NASL text. | Include any NOTICE file that came with the software, unmodified (4.1(d)). Required NOVA INC. logo (Section 11.4): show it where the software, its license or its documentation is presented, keep it and the logo notice file (NSAL-CREDITS.md) in every copy, and carry it into larger works. Failing it is a material breach (9.1, 11.6). Third-party components keep their own licenses and notices (4.3). Trademarks: Section 8. | Both licenses already contain a mandatory logo display condition. This framework reports it as a term the license contains. It adds no new duty. The logo texts differ (NASL requires the statement; NSAL requires the logo notice file) and must be described separately. |

Two points matter for readers. First, "preserving legally required notices" and "giving extra public credit" are not the same. A project owner may ask for credit as a courtesy, but a license condition is what the text of Section 4 (NASL) or Section 4.1 and 11.4 (NSAL) says. Second, nothing in this table changes either license. If a reader finds a table entry that disagrees with a license, the license text controls and the entry should be corrected.

## 6. Contributions and modified projects

A fork or modification is a new work that includes the original. It is related to the original project through the license, not through ownership. A contributor may keep rights in what they wrote, depending on the law, any agreement and the facts (5.2, 6.1; NASL Sections 5 and 6). Contributing does not grant ownership of the original repository.

For the original licensed material, the applicable license says what is allowed. If a repository has its own contributor agreement, contribution policy or assignment document, that document is separate from the license and has to be read separately. NSAL's own CLA is a draft, it never assigns ownership, and nobody has accepted it ([CLA.md](../CLA.md)). Nova does not invent a contributor ownership transfer here or anywhere else.

## 7. Alleged license violations

A project owner who suspects a violation can follow this careful sequence. It is a checklist, not legal advice.

1. Identify the original project and its official repository.
2. Identify which license applies and which version, from the project's own notice.
3. Record the material that appears to be noncompliant.
4. Preserve the relevant URLs and repository references.
5. Preserve relevant commits, file versions and dates where available.
6. Compare the original work with the disputed material.
7. Identify the specific license condition that appears to be broken.
8. Avoid unsupported public accusations.
9. Consider contacting the person or the hosting platform.
10. Get legal advice where appropriate.
11. Decide independently whether to pursue enforcement.

Four things are kept separate when a violation is alleged:

- **A. The project owner enforces the owner's own rights.** Jerry decides what to do, with his own lawyer.
- **B. Nova protects its own licensing identity and rights.** This covers misuse of the NSAL text, its name and version labels, the NOVA INC. logo and credits file, impersonation of Nova and tampering with official documents. It is a separate process from A. For tampering and impersonation, report through GitHub private vulnerability reporting ([SECURITY.md](../SECURITY.md)). For the logo condition, NSAL 11.6 lets Nova Inc. give notice of a breach of the logo condition (see below). Nova decides whether to act. Nothing here is a promise to act on any report.
- **C. Nova provides official documents and the factual records it holds** (Sections 9 and 10).
- **D. Independent legal representation** is for the owner to arrange (Section 8).

Nova does not promise to investigate, pursue or contact an alleged violator on behalf of a project owner, and does not promise legal representation. An alleged license violation or copyright infringement is not automatically a criminal offence. Many disputes are civil. Whether conduct has civil consequences, criminal consequences or none depends on the conduct, the law that applies and the jurisdiction, and Nova does not label an attribution dispute a crime, promise a criminal prosecution or promise any enforcement outcome.

Nova does not automatically investigate or enforce any allegation. For NSAL, the Licensor chooses whether to give written notice of a breach and how (9.2); termination and the 30 day cure are described in [docs/enforcement-model.md](../docs/enforcement-model.md). The one place NSAL names Nova Inc. in a notice role is the logo condition, where the steward of the text may give notice (11.6). Whether any claim would succeed depends on the facts and the law that applies. Possible contract, copyright and other remedies are not guaranteed outcomes.

## 8. Project owner legal representation

Each project owner gets their own legal representation. The owner chooses the lawyer, makes their own arrangement with that lawyer, and pays their own fees and makes their own decisions. Nova does not automatically represent the project owner and has no attorney-client relationship with the owner or the owner's lawyer by reason of this framework or of the license.

## 9. Support available from Nova

Subject to what Nova actually has, and to law, Nova may be able to point to or provide:

- the official NSAL text for a version and its published checksum ([VERSIONING.md](../VERSIONING.md), [legal/CHECKSUMS.txt](CHECKSUMS.txt));
- published documentation and explanations in this repository;
- version history and public change records ([CHANGELOG.md](../CHANGELOG.md), the repository's Git history);
- published explanations of license requirements;
- administrative records Nova actually possesses and is authorized to disclose (none beyond the repository's own documents is established by this framework);
- technical documentation about the licensing framework and how to apply it ([ADOPTION.md](../ADOPTION.md), the tools in `tools/`);
- clarification of where official Nova publications are located and which ones are official.

This is documentary assistance. It is not legal representation. An explanation from Nova of its published terms is informal and is not a binding legal opinion, and it does not change the license.

## 10. Requests from project owners' lawyers

A lawyer acting for a project owner can ask Nova for documents about the Nova license the project uses. This section is the procedure. It uses only the routes the official repository already has. It promises no response time and no outcome.

**Step 1. Work out whose records are needed.**

- Records about the project itself (its copyright notice, commit history, contributors, who owns what) belong to the project owner and to GitHub. Nova does not hold them. The lawyer gets them from the client and from the platform.
- Records about the license (the official text for a version, its checksum, version history, published explanations, who publishes it) are in this repository. Section 9 lists them. The lawyer can take them directly from the repository at a stated commit, with no request to Nova.
- Records about a Nova-owned project, or other records Nova may hold as the license steward, are asked for through Nova (steps 2 and 3).

**Step 2. Choose the route that exists.**

| Need | Route |
|---|---|
| A question about what the published terms say | A public issue on the official repository, using the "License question" template. Do not post confidential or client information in it. |
| A request that concerns a Nova-owned project, or that needs a response that is not public | The contact the README publishes under "Commercial authorization for Nova-owned projects". That is the only contact the repository publishes. Check it against the README of the official repository (https://github.com/segz7448/NSAL) before sending anything, because the README and SECURITY.md warn about fake "official" emails. |
| Tampering with the license text, a fake release tag, impersonation of Nova or of this project | GitHub private vulnerability reporting on the Security tab, as [SECURITY.md](../SECURITY.md) describes. Not a public issue. |

Public issues are visible to everyone. Anything the lawyer would not want public goes to the second or third route, not the first.

**Step 3. What the lawyer provides** (nothing more sensitive than needed):

1. Name and professional contact details.
2. The client they represent.
3. Confirmation that they have authority to make the request.
4. The repository URL.
5. The Nova license that applies, and its version.
6. The issue the request concerns.
7. The documents or records requested.
8. Why those records are relevant.
9. Any deadline, if one exists.

**Step 4. What Nova may check.** Whether the request concerns a Nova license. Whether the lawyer's identity and the client's authority over the project are established. Whether the requested record exists. Whether Nova may disclose it. Whether confidentiality or privacy limits apply. Whether it needs more detail.

**Step 5. What Nova can supply.** Only what it publishes or actually holds: the official text and checksum for a version, version history and change records, published explanations, and any record it holds and may disclose. Nova states which items are published originals and which are copies (Section 11). If Nova does not hold a record, it says so. If it cannot verify a fact, it says so. If a request is outside Nova's role, it explains the limit.

**Step 6. What Nova cannot do.** It cannot supply records it does not hold, such as a client's ownership evidence or a project's contribution history. It cannot give legal advice or a binding opinion, represent the owner, investigate or enforce for the owner, or promise a result. It states no response time and no service level, because none is published.

**Step 7. Records of the exchange.** Where appropriate, Nova keeps a record of the request and the response. The lawyer should keep their own record and note the commit, checksum and retrieval date of anything received.

**Example request (an illustration, not a mandatory legal form).** A lawyer may adapt this text. Nova does not publish a mailbox or endpoint for it: use the routes in Step 2. Do not put confidential client information in a public issue.

```text
Subject: Official Nova License Documentation Request

Project name:
Project repository:
Project owner:
Applicable Nova license:
License version:
Requester's name:
Requester's role:
Law firm, if applicable:
Authorization confirmation:

Requested official documents:
1.
2.
3.

Purpose of request:

Relevant public repository references:

Preferred response method:

Declaration:
This request seeks official licensing documentation
and factual records available from Nova. It does not
constitute a request for Nova to provide legal
representation or legal advice.
```

Nova confirms receipt and records the request only through the route used (for a public issue, the issue itself is the record). It answers on the same route. Personal data in a request is limited to what the requester supplies and is not published by Nova unless the requester posts it publicly. A request that exceeds Nova's role or records gets a plain answer saying so (Steps 5 and 6). An official contact route for non-public requests other than the one in Step 2 does not exist: if the owner wants a dedicated one, that is the owner's to create, and it is recorded as BLOCKED in [OWNER-DECISIONS-PENDING.md](OWNER-DECISIONS-PENDING.md) until then.

## 11. Evidence and document integrity

An official Nova document is one that matches the text Nova publishes for a version, and, for the license text, whose SHA-256 matches the published checksum (LICENSE 11.3, [legal/CHECKSUMS.txt](CHECKSUMS.txt)). An externally supplied record, such as a screenshot, a GitHub export or a project owner's file, is a different thing and is only as reliable as its source.

When a document is supplied, the supplier should say:

| Field | What to state |
|---|---|
| Document title | The name of the document |
| Version | The license or document version |
| Publication date | When it was published, if known |
| Source | Where it came from (URL, repository, platform) |
| File checksum | SHA-256 of the file as supplied |
| Repository commit reference | The commit that holds it |
| Retrieval date | When it was fetched |
| Status | A published original, a copy, or a supplied record |
| Known limits | What the document cannot show |

A checksum shows that two files are the same. It does not prove copyright ownership. A Git commit does not prove every element of ownership. Nova does not promise that any record would be admissible in court. Whether evidence is accepted is decided under the legal rules that apply. Nova does not claim to hold ownership certificates, project histories or logs for adopters' projects, and it supplies none that it does not have. See [legal/OWNERSHIP-EVIDENCE.md](OWNERSHIP-EVIDENCE.md) for what is recorded about Nova's own ownership.

| Kind of record | Who holds it |
|---|---|
| Documents Nova publishes | Nova, in this repository |
| Records Nova actually keeps | The repository's own history and documents. Nothing else is claimed. |
| Records a project owner supplies | The project owner |
| Records from GitHub or another platform | That platform |
| Records Nova may be able to obtain | Unknown until asked, and not promised |
| Records Nova cannot access or guarantee | Everything not listed above |

## 12. Limits of Nova's support

Nova does not:

- automatically provide a lawyer to any adopter;
- automatically represent any adopter;
- guarantee enforcement;
- guarantee any litigation outcome;
- automatically investigate every allegation;
- assume ownership of an adopter's project;
- replace the project owner's own legal advice;
- create legal obligations beyond the operative license through explanatory documentation.

## 13. Jurisdiction and legal review

Copyright, contract and enforcement rules differ between countries and places, and one country's rules do not automatically govern every project. NSAL leaves governing law and venue to each Licensor's notice (12.1). Nova's own notice states Delaware law and courts for Nova-owned projects ([NOTICE](../NOTICE)); that choice does not apply to other adopters' projects, and a choice of law does not make terms enforceable everywhere ([docs/international-considerations.md](../docs/international-considerations.md)). NASL states its own governing law in its Section 12.

Privacy: Nova keeps no register of adopters' projects, and this framework does not create one. Requests are handled on the route they arrive by, and personal data in them is used only to answer them.

Open owner decisions that affect this framework: Decision 1 (an express false ownership prohibition in the license texts) and Decision 2 (attribution scope) in [OWNER-DECISIONS-PENDING.md](OWNER-DECISIONS-PENDING.md). They are PENDING OWNER DECISION. Until the owner decides, the operative license files are unchanged and everything in this framework about attribution and false ownership is explanation, not a license condition.

No lawyer has reviewed this framework. A legal review of the license text is recorded as completed and passed (owner-sourced record, [LEGAL-REVIEW.md](LEGAL-REVIEW.md), 2026-12-05); the repository did not conduct it and cannot independently verify it. Legal review is needed before any new operative legal obligation or major legal policy is published; before the final release it was required through [legal/RELEASE-READINESS.md](RELEASE-READINESS.md) Gate L, recorded as passed. The owner waived counsel review of the owner's own decisions; that waiver is not independent legal review.

## 14. Document versioning and governance

The repository owner, GitHub user `segz7448`, is the named legal maintainer ([GOVERNANCE.md](../GOVERNANCE.md)). Changes to this file are made by pull request, are recorded in [CHANGELOG.md](../CHANGELOG.md) and Git history, and follow the review levels in GOVERNANCE.md. No signing or approval process exists beyond that, and none is invented here. The current version of this document is the one on the `main` branch of the official repository; an older copy found elsewhere, or an earlier commit, is historical. The official repository is https://github.com/segz7448/NSAL. Tag `nsal-1.0` and the GitHub release NSAL 1.0 exist; they were published on 2026-12-05.
