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
2. **Owner-reviewed draft.** The project owner has reviewed the draft
   and approved it as a candidate for legal review.
3. **Legal-review candidate.** Sent to a qualified intellectual property
   lawyer. The review checklist is `docs/legal-review-checklist.md`.
4. **Legally reviewed candidate.** Legal review is complete and its
   outcome is recorded as described under Legal review in
   `docs/project-governance.md`.
5. **Owner-approved release.** The project owner has explicitly approved
   the reviewed text for release.
6. **Official NASL release.** Published with a version tag. Only at this
   state is a version "released".

Changes of state are recorded in `CHANGELOG.md`.

## Current status

NASL 1.0 is a **draft**. It has not been tagged, published, or
officially released. No OSI approval, SPDX identifier, or legal
approval exists or is claimed.
