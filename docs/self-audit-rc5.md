# RC5 self-audit (NASL)

Scope: NASL only. NSAL was not touched or inspected. Status words used in the final report: Implemented, Tested and passed, Verified against live publication, Prepared but not published, Published and independently verified, Blocked by missing source material. Nothing here is legal review.

Candidate: NASL 1.0 RC5 on top of main `e26eeb55aa0b034ee243a431e84e361f4696683a` (PR #13; the release candidate SHA recorded in `docs/release-readiness.md`). Audits 1 and 2 below were performed while the candidate was being built on top of main `a011a135ad17531edb0afe28bf7f3780fbdd7a6e`; main has since moved through `20690fb6f416d4d32c7600bf82b87ba9934ddc7a` (PR #12, the RC5 squash merge) to `e26eeb5` (PR #13, the pool document).

## Audit 1: defects found while building the candidate, and their fixes

| Defect | How it showed | Fix |
|---|---|---|
| Test fixtures still used the round 13 main SHA and CI run id | Online fixture tests reported NOT DETECTED and FALSE POSITIVE | Constants updated to `a011a135ad17531edb0afe28bf7f3780fbdd7a6e` and run 47550688681 |
| The "inconsistent record" fixture mutated "Round 13" | NOT DETECTED, because the latest round is now 14 | Fixture now mutates "Round 14" |
| The RC5 heading fixture named a failing check by the wrong label | WRONG REASON | Fixture now expects the label the validator prints |
| Operative text called OSI and SPDX a requirement or a gap | Repository-wide search | Removed from README, FAQ, comparison, governance, templates, checks and tests |
| Operative text called the legal review pending | Search of review wording | Reworded as completed and passed, owner-stated, with no claim that the project checks conducted it |
| The audit inventory and validation record did not list the new documents or checks | Inventory and count checks | Rows and counts synchronized (153 checks, 238 tests) |

## Audit 2: attempts to disprove the candidate

| Attempt | Result |
|---|---|
| `LICENSE` changed? | No. SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`, same as main. It is not in the changed-file list. |
| Any NSAL path or text changed or copied in? | No tracked path contains NSAL in its name. Mentions of NSAL in existing comparison text were not edited beyond OSI and SPDX removal. |
| OSI and SPDX removed? | A whole-word search outside `tools/` finds only: `NOTICE` (names the publisher URL of the MIT text, third-party provenance, and the Apache and MIT matter was left alone), and historical or change records (`CHANGELOG.md`, `docs/change-report.md`, `docs/self-audit-round-13.md`, `docs/release-notes-1.0-rc5.md`) that say the terms were removed. `tools/` holds the checks that fail if they come back. |
| Stale "pending legal review" wording? | Search found none outside historical banners. |
| Invented contributor, noncommercial or 10% sharing text? | None. `docs/contributor-provisions-status.md` records the missing source material. The only mentions of 10% are in that file and the release notes, and they say no text exists. |
| Accidental mandatory royalty wording? | Search of royalty and sharing wording finds only the existing royalty-free grant and statements that sharing is not automatic. |
| Claim that the project or its checks conducted the attorney review? | None. A validator pattern now fails if one appears. |
| History kept? | The 1.0 draft changelog heading and all earlier entries remain. Legal review documents carry historical banners and were not deleted. |
| Claim of publication, tag or release? | None. The validator fails if RC5 is called published, released, final or stable. 0 tags and 0 releases. |

## Round 15 addendum (owner-supplied contributor text)

- The owner's wording was copied byte for byte from the supplied files into `docs/contributor-pool.md` by a program, not retyped, and checked against the source text.
- `LICENSE` was not edited (SHA-256 unchanged). No definition of eligible licensing income, qualifying contribution records or the allocation method was invented. The revised pool text replaced the earlier one; the earlier text is kept as marked history.
- Conflicts with `LICENSE` Sections 2 and 5 are listed in `docs/contributor-provisions-status.md`, with no operative change made.

## Round 16 addendum (owner decision)

- The owner decided that NASL keeps its existing license and contribution model. The noncommercial-only terms are marked not applied; the earlier pool text is marked superseded. Both are kept unchanged and byte for byte.
- `LICENSE` SHA-256 is unchanged. Search of `LICENSE`, README and FAQ shows no new payment duty and no restriction of a commercial permission. The pool is described as voluntary, as the owner's text says.
- No definition of eligible licensing income, the allocation method, qualifying contribution records or distribution rules was invented.

## Limits

The attorney review is owner-stated. This audit did not verify it and the repository holds no opinion, name or date. Contributor provisions are Blocked by missing source material. Historical: at the time of this audit the website still needed a redeploy after the merge; that redeploy and the plain-HTTP redirect are done (2026-12-05, verified by direct requests about 3:24 PM PST, `docs/release-readiness.md`).

## Round 17 addendum (documentation synchronization and pool invariant checks)

- The current verification record in `docs/change-report.md` was synchronized to live main `e26eeb55aa0b034ee243a431e84e361f4696683a` (PR #13, CI run 47573706983, success), and the PR #12 record was kept as history. The adoption guide no longer calls the text an unreviewed draft.
- The website verification update was recorded in `docs/release-readiness.md`: plain HTTP answers 301 to HTTPS and the deployed `/nasl/LICENSE.txt` is byte-identical to `LICENSE`; `docs/open-issues.md` items 26 and 30 were updated to match.
- New validator checks pin the owner-supplied pool invariants in `docs/contributor-pool.md` (ten percent absolute aggregate maximum, no scaling by contributor or contribution count, no separate individual monetary cap, exactly six months, voluntary participation, no automatic royalty or guaranteed payment, no amendment of `LICENSE`, Parts 2 and 3 not in effect) and a new check keeps noncommercial wording out of `LICENSE`. New negative regression fixtures mutate each invariant and require the matching check to fail.
- `LICENSE` is unchanged (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`). No tag and no release were created.
