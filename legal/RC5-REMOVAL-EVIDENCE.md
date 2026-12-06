# RC5 removal evidence: removed certification wording

Scope: the owner's RC5 directive (section 6) removes two kinds of wording from the project: statements about approval by an external open-source certification body, and statements about a license-registry identifier. The owner's later directive (2026-12-05, phonemsg-01M94AQYDSCPX91PQ30HF1JN76) extends the removal to every file, including history, test fixtures, checker text and the website. The two names are not written anywhere in this repository, including in this record.

Result: a case-insensitive search of the whole working tree (excluding `.git`) for the two names, the certification body's full name and the registry's license-reference prefix returns no match. This was run against the tree of the pull request that carries this record.

What changed:
- `LICENSE` and `rc5/LICENSE`: the two sentences were removed from the status paragraph (RC5 pass). No operative license term changed.
- `rc4/LICENSE`, `rc3/LICENSE`, `versions/rc2/LICENSE`: the same two sentences were removed from the historical status paragraphs by owner directive. No operative term changed. Their SHA-256 values changed and every record that listed them was updated (legal/CHECKSUMS.txt, CHANGELOG, readiness and audit records, decision records, tests). The previous values are listed in the CHANGELOG entry of this pass.
- Historical records, the change record, the audit records, the checker and the fixtures were reworded without the names.
- The checker patterns are written so the names are not spelled out (a bracketed letter inside each pattern). The `obsolete` and `identity` checks now fail on a match in any file.

No operative statement, requirement, claim, badge or identifier about these names exists in the repository.
