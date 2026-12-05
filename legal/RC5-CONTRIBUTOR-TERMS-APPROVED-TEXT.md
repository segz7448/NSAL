# RC5 contributor terms and income-sharing pool: approved text and conflict analysis (local, not in force, not part of LICENSE)

Sources: the owner's messages phonemsg-01M93WX2JS0Y3VSH0QES7TAZW3 (contributor terms, four sections) and phonemsg-01M940KGZXMFFETX4G85PFV7XS (revised voluntary income-sharing pool, six sections, current), both 2026-12-05, stored verbatim below. The earlier pool text is kept only as marked superseded history. The owner stated both texts apply independently to NASL and NSAL. Some terms the pool text uses are still undefined and are listed under missing source material (see [RC5-BLOCKED-SOURCE-MATERIAL.md](RC5-BLOCKED-SOURCE-MATERIAL.md)). Nothing undefined is drafted here.

Status: the words below are the owner's, unedited. Part of them is now placed in `CLA.md` (see the owner decision below). Nothing is placed in `LICENSE` or `rc5/LICENSE`.

## Owner decision of 2026-12-05, 1:25 PM (phonemsg-01M941JW77DCJ8YBESDHK89HZ1)

The owner answered no to the proposed changes in the sections below. For NSAL he said: preserve the existing CLA provision that lets Nova Inc. use covered contributions in commercial agreements, including sublicensing as part of the project; do not remove or weaken it; update the acceptance mechanism; incorporate the revised voluntary sharing provision without changing the existing commercial rights. NSAL contributions stay under the NSAL CLA with Nova Inc.'s existing relicensing permission, and the pool and six-month period apply without overriding it.

What was applied locally in `CLA.md` (nothing else changed; `LICENSE`, `rc5/LICENSE` and their checksum are unchanged):

| Owner text | Disposition |
|---|---|
| Contributor terms Section 1 (acceptance at submission, record retained, no new acceptance because of a later commercial arrangement) | Applied word for word as the acceptance rule in `CLA.md` Section 5. The record fields and methods stay as the way the project keeps the record. |
| Contributor terms Section 2 (noncommercial-only terms, commercial use needs a separate signed agreement) | Not applied. It conflicts with `CLA.md` 3(b) and 3(c), which the owner kept. |
| Contributor terms Section 3 (no automatic copyright transfer) | No change needed. `CLA.md` Section 3(e) and the "You keep ownership" statement already say it. |
| Contributor terms Section 4 (subsequent commercial licensing needs separate commercial authorization) | Not applied. Same reason as Section 2. Its first paragraph (the recorded acceptance remains the record) is already in Section 1 above. |
| Revised pool text | Applied word for word as `CLA.md` Section 7. |

Still undefined, not drafted: "eligible licensing income", "qualifying contribution records", "eligible contributors", the contribution-size allocation method, the rules for expiry, and when the six-month period starts. The rows 1, 2 and 4 of the conflict table below are resolved by the owner's decision (the CLA clause stays). Row 1 is resolved by applying his Section 1; one tension remains: `CLA.md` still says the CLA is not in force until the owner activates it.

## Approved contributor terms (verbatim)

```text
Contributor Terms and Commercial Use

1. Contributor Acceptance

By submitting a contribution to a project governed by this License, the contributor acknowledges and accepts the applicable contributor terms in effect for that project and license version at the time of submission.

Acceptance must occur at the time the contribution is submitted. The project must retain an appropriate record of the contributor’s acceptance and the contribution to which that acceptance applies.

This acceptance establishes the applicable contributor terms without requiring the contributor to execute another acceptance solely because the project subsequently enters into a commercial licensing arrangement.

2. Noncommercial Contribution Terms

Contributions submitted under this License are subject to the noncommercial-only contributor terms.

Commercial use of a contribution subject to these terms requires a separate written commercial agreement signed by the parties whose authorization is required for that use.

Submission of a contribution does not, by itself, constitute permission for commercial use, a transfer of copyright ownership, or an assignment of the contributor’s intellectual property rights.

3. No Automatic Copyright Transfer

A contributor retains ownership of copyright in their original contribution, subject to the rights and permissions expressly granted under the applicable License and any separate signed agreement.

Submitting a contribution does not transfer ownership of the upstream project, its existing code, or other contributors’ original work.

4. Subsequent Commercial Licensing

Where a project enters into a commercial licensing arrangement, the contributor acceptance recorded at submission remains the applicable acceptance record.

A commercial transaction does not automatically require every contributor to execute a new contributor acceptance. Any separate commercial authorization required for the relevant contribution must be obtained through the applicable signed commercial agreement.
```

## Approved voluntary income-sharing pool text, revised (verbatim, current)

Source: phonemsg-01M940KGZXMFFETX4G85PFV7XS (2026-12-05, 1:09 PM). It supersedes the earlier pool text for both NASL and NSAL.

```text
Voluntary Contributor Income-Sharing Pool

1. Voluntary Sharing

The applicable Licensor or rights holder receiving eligible licensing income may, at its sole discretion, elect to establish and distribute a contributor income-sharing pool.

Participation in this arrangement by the applicable Licensor or rights holder is voluntary. This provision does not independently create an automatic royalty, guaranteed payment, recurring compensation obligation, or ownership interest for any contributor.

2. Maximum Pool Percentage

Where the applicable Licensor or rights holder elects to distribute income under this arrangement, the contributor-sharing pool shall not exceed ten percent (10%) of the applicable eligible licensing income.

Ten percent (10%) is the absolute aggregate maximum for the contributor-sharing pool, regardless of the number of contributors, the number of contributions, or the size of the project.

The aggregate pool must never exceed this limit.

3. Contribution-Based Allocation

Where a pool is established, its allocation among eligible contributors shall be determined according to the applicable contribution-size allocation method and the qualifying contribution records.

There is no separate individual monetary cap for an eligible contributor. However, all individual allocations collectively remain subject to the absolute aggregate pool limit of ten percent (10%).

4. Sharing Period and Expiry

The applicable contributor-sharing period shall be exactly six (6) months.

The sharing period shall not be shorter than six months or longer than six months.

An allocation or sharing opportunity that reaches the end of its applicable six-month period expires in accordance with the governing distribution records and rules.

5. No Automatic Payment Obligation

The existence of this provision does not require the applicable Licensor or rights holder to establish a pool or distribute licensing income.

The pool applies only where the applicable Licensor or rights holder affirmatively elects to share eligible licensing income.

6. No Change to Copyright Ownership or Commercial Permissions

This provision does not transfer copyright ownership, grant commercial permissions, amend the underlying license grant, or alter any separate commercial agreement.

All rights and restrictions under the applicable license and any valid separate agreement remain in effect.
```

## Missing source material for the pool

The revised text answers the cap, expiry and party questions: the pool is an absolute aggregate maximum of 10%, there is no individual monetary cap, the sharing period is exactly six months, and the party is "the applicable Licensor or rights holder". These items are still not defined anywhere in the supplied text, the repository or the owner's messages, and are not drafted here:

- "eligible licensing income" (and "applicable eligible licensing income"): which income counts.
- "qualifying contribution records": what a record contains and who keeps it.
- "the applicable contribution-size allocation method": how contribution size is measured and the allocation calculated.
- "eligible contributors": who is eligible.
- "the governing distribution records and rules": what applies when a six-month period ends.
- When the six-month period starts and how it is counted.

Placement once supplied: definitions and the allocation method in the document that holds the pool provision (`CLA.md` or a separate sharing document). No calculator, example amount or test of amounts was written.

## Superseded pool text (history only, not current, do not use)

Superseded by the revised text above (phonemsg-01M940KGZXMFFETX4G85PFV7XS). It named "the project owner", fixed the pool at 10% as the pool itself, and deferred caps, expiry and calculation rules to a governing contributor-sharing schedule. Source: phonemsg-01M93WXJCJ00RD804F6TM5E9HR.

```text
Voluntary Contributor Income-Sharing Pool

1. Voluntary Participation

The project owner may, at the owner’s sole discretion, elect to establish and distribute a contributor income-sharing pool from applicable licensing income received by the project owner.

Establishing, funding, or distributing this pool is voluntary. Nothing in this provision automatically creates a royalty, recurring payment obligation, guaranteed compensation, ownership interest, or mandatory entitlement for any contributor.

2. Pool Allocation

If the project owner elects to distribute income under this provision, ten percent (10%) of the applicable licensing income shall constitute the contributor-sharing pool.

The pool shall be allocated among eligible contributors according to the relative size of their qualifying contributions, subject to the applicable contribution-allocation rules, individual allocation caps, and expiry provisions.

3. Contribution-Based Distribution

An eligible contributor’s allocation shall be determined by the contributor’s qualifying contribution size in relation to the qualifying contributions included in the applicable distribution.

The applicable allocation method and evidence of qualifying contributions shall be maintained in accordance with the project’s contributor-sharing records.

4. Allocation Caps and Expiry

Individual contributor allocations are subject to the applicable maximum allocation caps and expiry periods established for the contributor-sharing arrangement.

An allocation that reaches its applicable cap or expiry is treated according to the governing cap and expiry rules.

The applicable cap amounts, expiry periods, and calculation rules must be specified in the project’s governing contributor-sharing schedule. They must not be replaced by assumptions or informal calculations.

5. No Automatic Payment Guarantee

The existence of this provision does not require the project owner to establish a pool, distribute income, or make a payment in the absence of an affirmative decision to share.

The ten percent (10%) pool applies when the project owner elects to distribute applicable licensing income under this provision.

6. Separate Commercial Agreements

This income-sharing provision does not itself grant commercial-use permission to a contributor or third party.

Any commercial use requiring separate authorization remains subject to the applicable signed commercial agreement.

7. Records

Where a distribution is elected, the project shall maintain appropriate records of the applicable income, pool calculation, qualifying contribution allocations, caps, expiry treatment, and distributions.
```

## Conflicts with the current operative text

| # | Approved text | Current text | Conflict |
|---|---|---|---|
| 1 | Section 1: submitting a contribution is acceptance of the applicable contributor terms in effect at submission. The project retains a record. | `CLA.md` Section 5 and `docs/cla-acceptance-process.md`: acceptance needs a record made by an approved method (electronic signing, or signed commits with a sign-off line naming the CLA version and checksum). A pull request comment alone is not proof. `CLA.md` is "not in force" until a first valid record exists. A Contribution with no record is a default NSAL-only Contribution (`LICENSE` 6.1). | Direct. The approved text makes submission itself the acceptance and puts only a retention duty on the project. The CLA makes a verified method the condition. The two need one rule. |
| 2 | Section 2: contributions are under "the noncommercial-only contributor terms". Commercial use needs a separate written commercial agreement signed by the parties whose authorization is required. Submission is not permission for commercial use, a copyright transfer or an assignment. | `LICENSE` 6.1 and 6.2 say the same in substance: no Commercial Use or commercial sublicensing from the license alone, a separate written agreement for more, no assignment. `CLA.md` 3(b) and 3(c) grant Nova Inc. a perpetual license to include the Contribution in commercial agreements and to sublicense it as part of the project. | Direct with `CLA.md` 3(b) and 3(c): they give Nova Inc. commercial relicensing rights at acceptance, which the approved text says submission does not give. No conflict with `LICENSE` 6.1 and 6.2. The phrase "noncommercial-only contributor terms" is not defined in the supplied text or in `LICENSE`. |
| 3 | Section 3: the contributor keeps copyright in the original contribution, subject to rights expressly granted. No transfer of ownership of the upstream project, existing code or other contributors' work. | `LICENSE` 6.1 (no copyright assigned), `CLA.md` 3(e) and the "no assignment" option. | None in substance. The sentence on upstream ownership is new but consistent. |
| 4 | Section 4: after a commercial licensing arrangement, the recorded acceptance remains the applicable one. No new acceptance from every contributor. Any separate commercial authorization needed for a contribution comes through the signed commercial agreement. | `LICENSE` 6.2 (rights beyond the license need a separate written agreement that discloses the rights and scope). `CLA.md` 3(c) (Nova Inc. may sublicense in commercial agreements without a further step). | Partial. It fits `LICENSE` 6.2. It conflicts with `CLA.md` 3(c) for the same reason as row 2. It is also unclear who "the parties whose authorization is required" are: if a contributor must sign for commercial use of their contribution, that is a new signature, which the section says is not required. The owner's definition of those parties is needed. |

## Conflicts of the revised pool text with the current operative text

| # | Revised pool text | Current text | Conflict |
|---|---|---|---|
| 5 | Sections 1 and 5: voluntary, no automatic royalty, guaranteed payment, recurring obligation or ownership interest, no duty to establish a pool. | `LICENSE`, `CLA.md` and `docs/contributor-rights.md` say nothing about payment to contributors. "Royalty-free" appears only in grants. | None. It adds a provision. |
| 6 | Section 2: the pool is at most 10% of applicable eligible licensing income, an absolute aggregate limit. | No text defines licensing income or any limit. | Gap, not a conflict. The income base is undefined. |
| 7 | Section 3: allocation by the contribution-size method and qualifying contribution records. No individual monetary cap. | No size measure, record or cap exists. | Gap. The allocation method and the records are undefined. |
| 8 | Section 4: sharing period exactly six months; an allocation that reaches the end expires under the governing distribution records and rules. | No period or expiry exists. | Gap. The start of the period and the expiry rules are not stated. |
| 9 | Section 6: no transfer of copyright, no commercial permission, no amendment of the underlying license grant, no change to a separate commercial agreement. | `LICENSE` 3, 6.1, 6.2. | None. It agrees. |
| 10 | The party is "the applicable Licensor or rights holder". | `LICENSE` 1 defines "Licensor" as the Copyright Holder named in the notice. `CLA.md` names Nova Inc. as grantee. | Mostly answered. "Rights holder" is not defined in `LICENSE`, and for a contribution under `CLA.md` the rights holder could be the contributor, Nova Inc. or an adopter. Needs a definition. |
| 11 | Section 3 says individual allocations collectively remain under the 10% limit. Section 1 says participation is voluntary. | n/a | No conflict. A pool smaller than 10% is allowed ("shall not exceed"). The text does not say what happens to a share below 10%. |

## What I would change, after the owner confirms

1. `CLA.md`: replace 3(b) and 3(c) so that no commercial relicensing right exists without the separate signed agreement the approved text describes, and replace the Section 5 acceptance rule with the approved Section 1 rule (keep a retained record). Keep 3(a), 3(d) and 3(e). This also affects decisions D6 and D7 in `legal/LEGAL-DECISIONS.md`, which the owner decided on the older text.
2. `LICENSE`: no change is needed for Sections 2 to 4 of the approved text, because 6.1 and 6.2 already say it. Section 1 (acceptance at submission) would be a new clause in Section 6 if the owner wants it in the license itself ("a project governed by this License"). That changes the license text and its checksum, so it needs a decision on RC5 versus a new candidate. I have not made it.
3. `docs/cla-acceptance-process.md`, `templates/cla-acceptance-record.*` and the CLA checks in `tools/nsal-check.sh`: align with the retained-record rule.
4. Pool text: add the revised text as a section of `CLA.md` or as a separate sharing document next to it, word for word, with the undefined terms left undefined until supplied. It does not change `LICENSE` text. `docs/contributor-rights.md` and the support framework would get a pointer.
5. Open questions for the owner: the definitions and allocation method listed above, what "rights holder" means in each license, the meaning of "noncommercial-only contributor terms", the parties whose authorization is required, and whether the text goes in `LICENSE`, `CLA.md` or both.
