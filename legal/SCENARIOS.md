> Historical scenario report against RC2 (clause numbers are RC2 numbers). Kept as history. Current RC3 scenarios: legal/SCENARIOS-RC3.md.

# Scenario test report

Internal self-check against LICENSE rc2 (not legal advice, not an independent review). 32 scenarios; the earlier 23-row table is preserved in [SCENARIOS-v1.md](SCENARIOS-v1.md). A scenario that has two plausible readings is a drafting defect and is linked to [DRAFTING-DEFECTS.md](DRAFTING-DEFECTS.md).

Columns: relevant clause, user rights, copyright holder rights, authorization needed, what happens after breach, whether the wording is clear, whether legal review is needed.

| # | Scenario | Clause | User rights | Holder rights | Authorization needed | After breach | Wording clear? | Legal review? |
|---|---|---|---|---|---|---|---|---|
| 1 | Student studies the source | 2, 1.8 | Study, run, learn | Nothing | No | None | Clear | No |
| 2 | Researcher modifies code for an academic project | 2, 1.8, 6.2 | Modify, run, publish findings; owns own changes | Original Work rights | No | Notice if breached | Clear | No |
| 3 | Individual fixes bugs | 2(c), 6.2 | Modify and keep own fix | Original Work | No | None | Clear | No |
| 4 | Hobbyist redistributes a modified version | 2(d), 5 | Distribute noncommercially with notices and change marks | Original Work | No | Breach of 5 can end rights (10.1) | Clear except binaries (DD-5) | Yes, binaries |
| 5 | Developer uses it in a personal project | 2, 1.8 | Use | None | No | None | Clear | No |
| 6 | Freelancer experiments | 2, 1.8 | Experiment without client | Commercial rights | No unless for a client | Breach if delivered to client | Open (DD-3) | Yes |
| 7 | Employee uses it internally | 1.6(e), 1.7 | Evaluation up to 30 days | Production use | Yes for production | Commercial Use without agreement | Open (DD-1, DD-13) | Yes |
| 8 | Company deploys it internally | 1.6(e), 3 | Nothing beyond evaluation | Authorizes by agreement | Yes | No right; may demand stop | Clear | No |
| 9 | Company builds it into a paid product | 1.6(a),(c), 3 | Needs agreement | Same | Yes | No right | Clear | No |
| 10 | Developer offers a paid API | 1.6(b), 3 | Needs agreement | Same | Yes | No right | Clear | No |
| 11 | Hosting provider operates it | 1.6(b), 3 | Needs agreement | Same | Yes | No right | Clear for paid; free hosting open (DD-2) | Yes |
| 12 | Company sells a modified version | Sec 2 end, 1.6(a) | Needs agreement | Same | Yes | No right | Clear | No |
| 13 | Startup seeks commercial authorization | 3, COMMERCIAL-LICENSE | Asks Licensor | Chooses terms | Yes, the agreement | n/a | Clear | No |
| 14 | Contributor submits a pull request | 7, CLA | Licensed under NSAL only without a CLA | May decline | CLA for relicensing | n/a | Clear; no acceptance mechanism (D6) | Yes |
| 15 | Contributor withdraws a proposed contribution | CLA 6 | Unmerged: not used. Used: license survives | Keeps used licenses | No | n/a | Partly clear (law may limit withdrawal) | Yes |
| 16 | Developer forks an NSAL project | 2(c),(d), 5 | Fork noncommercially, keep notices | Original Work | Commercial use of fork: yes | 10.1 | Clear | No |
| 17 | Developer adopts NSAL for their own project | 12 | Becomes Licensor of own work | Nothing to Nova | No | n/a | Clear; header names Nova (DD-9) | Yes, DD-9 |
| 18 | Downstream distributor | 5 | Distribute noncommercially; commercial needs agreement | Direct license to recipients | Commercial: yes | 10.1, 10.3 | Clear | No |
| 19 | User redistributes binary software | 5 | Not addressed | Not addressed | Unclear | Unclear | Defect DD-5 | Yes |
| 20 | Commercial licensee violates its agreement | 10.4, agreement | Governed by agreement | Remedies in agreement | n/a | Per agreement; NSAL sections still apply to Original Work | Depends on the agreement (none drafted) | Yes |
| 21 | User violates noncommercial conditions | 10.1 | Rights can end by notice | Notice and remedies | n/a | Termination | Clear | No |
| 22 | User corrects a violation | 10.2 | Reinstated if no notice in 30 days or on confirmation | May object in 30 days | n/a | Past breach not excused | Silence default unclear (DD-12) | Yes |
| 23 | Third-party dependency has another license | 6.4 | Third-party license applies to it | Does not relicense | Per that license | Per that license | Clear | No |
| 24 | Project combines multiple licenses | 6.4, 6.6 | Each part under its license | Own parts | Combined distribution only noncommercially | Per license | Compatibility not analyzed per license pair | Yes |
| 25 | Trademark misuse | 9 | No right to marks, truthful reference allowed | Mark owner's rights | n/a | Breach of 9 is a breach | Marks unverified (D12, DD-8) | Yes |
| 26 | Patent dispute | 8.2 | Licenses end for claimant | Patent rights it holds | n/a | 8.2 | Wide trigger (DD-7) | Yes |
| 27 | Copyright ownership dispute | 6, NOTICE | Not decided by NSAL | Not decided | n/a | Court | No clause; ownership unverified (D2) | Yes |
| 28 | Project moves from one NSAL version to another | VERSIONING | Only by express adoption | Existing grants keep their version | n/a | n/a | Clear | No |
| 29 | User receives a copy from an unauthorized distributor | 5 | Recipient's license comes from the Licensor if notices intact | Direct license | n/a | Unclear for tampered copy | Open | Yes |
| 30 | Adopter changes their commercial contact | Notice, templates | Update the notice in new commits | Keeps rights | n/a | n/a | No process stated | No |
| 31 | Noncommercial fork accepts donations | 1.6 | Unclear | Unclear | Unclear | Unclear | Open (D9) | Yes |
| 32 | Employee learns at home on own time | 1.8 | Permitted | None | No | None | Clear | No |

**Result (internal judgment, not independent):** 15 of 32 are marked clear. The rest map to DD items or open decisions. None is resolved by this report.
