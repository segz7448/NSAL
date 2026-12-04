> Historical record of a decision made earlier on 2026-12-04. Its "open decisions" were later decided by the owner (see [legal/LEGAL-DECISIONS.md](../legal/LEGAL-DECISIONS.md)) and RC3 replaced rc2 as the root LICENSE (see decisions/0003). Kept unchanged below.

# ADR 0001: keep LICENSE rc2 unchanged during the directive pass

Date: 2026-12-04. Status: accepted by the working team, subject to owner review.

**Context.** The directive says the existing LICENSE must not be replaced until a replacement is drafted, reviewed, compared and shown consistent. The internal review found 14 drafting defects (DD-1 to DD-14). Several turn on legal choices (patent trigger, jurisdiction, binaries) that need counsel and decisions D1 to D14 from the owner.

**Decision.** Leave LICENSE at rc2. Record defects, a direction for each, and the open decisions. Do not write rc3 text that settles legal questions by guesswork.

**Consequences.** The recorded checksum of rc2 stays valid. The license is still not ready to publish. An rc3 should be drafted after the owner or counsel answers the open decisions, then diffed against rc2.
