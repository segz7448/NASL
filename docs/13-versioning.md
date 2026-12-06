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
| NASL 1.0 | State 6, **official release**, published 2026-12-05. Tag `nasl-1.0` on commit `45198fc66df538fef703787de3866a9f73d649c4`, GitHub release "NASL 1.0". It is not a draft. States 1 to 5 are completed history for 1.0. |
| NASL 1.0 as released | The `LICENSE` at tag `nasl-1.0`, SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`. Immutable. |
| NASL 1.0 RC5 | Historical release candidate (state 4). Its "draft" and "not published" wording was accurate when written. |
| `LICENSE` on `main` | SHA-256 `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3`. It differs from the released 1.0 text by one removed sentence (see below). It is a **post-release change that is not part of the nasl-1.0 release**. It has not been through states 1 to 6 as a new version, and it has no version identifier of its own. |
| Repository documents on `main` | State 7, post-release maintenance. |

### The one difference between `main` and the released 1.0 text

A byte comparison of `LICENSE` at the tag and on `main` shows exactly one
difference, in the document copyright notice (the lines near line 479):
the sentence "That declaration has not been independently verified." is
present at the tag and absent on `main`. The owner directed the removal on
2026-12-06 (Round 25, PR #22). Nothing else differs.

What the records support, and what they do not:

- The attorney review is recorded as completed on 2026-12-05
  (`docs/legal-review-status.md`). It covers NASL 1.0 as released that day.
  The repository holds no record that the attorney reviewed the 2026-12-06
  removal. This document does not extend the review to it.
- The released 1.0 text and the `main` text are not the same file, and no
  document may say they always were.
- The text on `main` is not labelled as a new version. Giving it a version
  identifier, treating it as a corrective revision, or restoring the
  released text on `main` is an owner decision. No version number is
  invented here. See `docs/open-issues.md` (item 31).

Until the owner decides, the released NASL 1.0 is the controlling version,
identified by the tag and by the `7508ca38...` checksum. The text on `main`
is the maintained working copy and must be described as differing from it.

Any future change follows state 8.
