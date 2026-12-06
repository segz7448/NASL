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
and an earlier state never proves a later one.

1. **Draft.** Working text. Not approved by anyone. Current state of
   NASL 1.0.
2. **Owner-reviewed draft.** The project owner reviewed the draft.
3. **Legal-review candidate.** Sent to a licensed attorney (Caleb Williams (15 years of experience, law firm APEX; owner-stated, not independently verified)). Completed.
4. **Attorney-reviewed release candidate.** The owner states the attorney
   review is complete and passed. Recorded in `docs/legal-review-status.md`.
   NASL 1.0 RC5 was at this state.
5. **Owner-approved release.** The project owner has explicitly approved
   the reviewed text for release. NASL 1.0 is at this state: the owner
   stated on 2026-12-05 that the master correction prompt, including its
   release steps, is the go-ahead (owner-stated). The tag is `nasl-1.0`.
6. **Official NASL release.** Published with a version tag. Only at this
   state is a version "released".

Changes of state are recorded in `CHANGELOG.md`.

## Current status

NASL 1.0 is owner-approved for release. The license text itself is
Version 1.0 and carries no RC label. RC5 was the repository and
documentation release candidate. NASL 1.0 has not yet been tagged, published, or
officially released. The owner has approved the release; the tag `nasl-1.0` and the
GitHub release "NASL 1.0" are created from the release commit only after
the final checks, and this section is updated after publication.
