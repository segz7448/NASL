# Versioning and release lifecycle

## Version numbers

NASL versions are numbered MAJOR.MINOR (1.0, 1.1, 2.0).

- A **major** version changes the legally operative terms of the license
  (grants, conditions, patent rules, termination).
- A **minor** version makes clarifying or corrective changes that do not
  narrow the permissions granted.

Adopters choose a version by keeping its LICENSE file. NASL has no
"or any later version" clause; adopting 1.0 does not adopt future
versions.

## Release lifecycle

Every version moves through these states, in order. No state is skipped,
and an earlier state never proves a later one. A state belongs to one
version. A later change to the text never moves an earlier version back
to an earlier state.

1. **Draft.** Working text. Not approved by anyone.
2. **Owner-reviewed draft.** The project owner reviewed the draft.
3. **Legal-review candidate.** Sent to a licensed attorney (Caleb Williams (15 years of experience, law firm APEX; publicly verified)). Completed.
4. **Attorney-reviewed release candidate.** The attorney review is complete and passed. Recorded in `docs/legal-review-status.md`.
   NASL 1.0 RC5 was at this state.
5. **Owner-approved release.** The project owner has explicitly approved
   the reviewed text for release. The owner stated on 2026-12-05 that the
   master correction prompt, including its release steps, is the go-ahead
   (publicly verified).
6. **Official NASL release.** Published with a version tag. Only at this
   state is a version "released".
7. **Post-release maintenance.** Corrections to documentation, validation
   code and records after publication. They do not change the released
   text, the tag or the release assets.
8. **Future version development.** A change to the license text after
   publication starts a new draft of a new version. It needs its own owner
   review, legal review scope, owner approval and release authorization
   (states 1 to 6 again). It is not part of a version that is already
   released.

Changes of state are recorded in `CHANGELOG.md`.

## Current lifecycle state (read 2026-12-06)

| Item | State |
| --- | --- |
| NASL 1.0 | State 6, **official release**, published 2026-12-05. Tag `nasl-1.0` on commit `3dfde6377e5f96e115ff3675ffb27fe78ca83518`, GitHub release "NASL 1.0". It is not a draft. States 1 to 5 are completed history for 1.0. The tag was created on `45198fc66df538fef703787de3866a9f73d649c4` and moved to the current commit on 2026-12-07 (release retarget, owner decision of 2026-12-07); the earlier target is historical. |
| NASL 1.0 as released | The `LICENSE` at tag `nasl-1.0`, SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`. Immutable. |
| NASL 1.0 RC5 | Historical release candidate (state 4). Its "draft" and "not published" wording was accurate when written. |
| `LICENSE` on `main` | SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`. Byte-identical to the released 1.0 text. Restored on 2026-12-06 (Round 29) by the owner's decision to preserve NASL 1.0. It has no version identifier of its own and none is invented. |
| Repository documents on `main` | State 7, post-release maintenance. |

### History of `LICENSE` on `main` and the owner's decision

- Round 25 (PR #22, 2026-12-06) removed the sentence "That declaration has
  not been independently verified." from the document copyright notice,
  by owner directive. `main` then carried SHA-256 `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3`, which differed from
  the released text in that one sentence.
- On 2026-12-06 the owner decided to preserve NASL 1.0: the published
  `nasl-1.0` text is the authoritative NASL 1.0 text
  (`phonemsg-01M969ZTPN0TDCJWD561M7NR7V`). Round 29 restored `LICENSE` on
  `main` to be byte-identical to the released text (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`). The tag
  and the release assets were not touched.
- The Round 25 removal is kept here as history. It is not part of NASL 1.0
  and it is not folded into it.

What the records support:

- The attorney review is recorded as completed on 2026-12-05
  (`docs/legal-review-status.md`). It covers NASL 1.0 as released that day,
  which is the text now on `main`. The repository holds no record that the
  attorney reviewed the Round 25 removal. This document does not extend the
  review to it.
- The restored notice sentence qualifies the owner's declaration of ownership
  as not verified by an independent party, while the repository records
  (`docs/ownership-verification.md`, `docs/verification-evidence-register.md`)
  record independent verification as completed. The text of the released
  license is not changed here to remove that difference. Changing operative
  or notice text of NASL 1.0 needs a separately authorized versioning process
  with legal review (state 8). No version number is invented here.

The released NASL 1.0 is identified by the tag and by the `7508ca38...` checksum.
`LICENSE` on `main` is byte-identical to the released 1.0 text.

Any future change follows state 8.
