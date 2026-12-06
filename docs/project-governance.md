# NASL project governance

This document describes how the NASL project is maintained. It does not
invent a legal entity, address, governing law, or representative; the
the organizational information, with what the owner holds, is recorded at the end.

## Roles

- **Project owner.** The owner of the NASL project, Nova Inc.
  (publicly verified, see `docs/ownership-verification.md`), acting through the repository owner account
  `segz7448`. Nova Inc. is the copyright owner of the NASL text (publicly verified). The owner approves license-text
  changes, new versions, legal review outcomes, and official releases.
- **Maintainers.** People the owner authorizes to review and merge
  routine changes (documentation, templates, validation, typos).
- **Contributors.** Anyone who submits a change.

## How changes are made

1. Anyone may open an issue or pull request proposing a change.
2. Maintainers review routine documentation changes and may merge them.
3. **Changes to the legally operative text of `LICENSE` require explicit
   project owner approval.** No contributor or maintainer may change the
   official NASL terms unilaterally.
4. Corrections are recorded in `CHANGELOG.md`.
5. Version numbers change per `docs/versioning.md`.

## Legal review

- The attorney review of NASL 1.0 is complete and passed. It is recorded in `docs/legal-review-status.md`. The reviewing attorney is Caleb Williams (15 years of experience, law firm APEX; publicly verified).
- The approved legal provisions are preserved. A change to the legal
  terms needs explicit owner approval and a version decision.
- The reviewer's name, firm, jurisdiction and review date are recorded in `docs/legal-review-status.md`.

## Releases

An official release requires, in order: owner review, the completed attorney review,
explicit owner approval, then tagging and publication. See
`docs/versioning.md`.

## Security reports

Handled per `SECURITY.md`. For a license-text project, "security"
issues are usually wording defects that could be exploited (for example
an ambiguous patent trigger). They get priority review by the owner.

## Contributor submissions

Per Section 5 of the license: submissions are licensed under NASL unless
the contributor states otherwise; submission is a license, not an
assignment, and a submitter grants only rights it owns or is authorized
to license. A pull request alone never changes the official license
text: only explicit project owner approval, recorded with a version
decision, does. The project does not operate a CLA and claims no commercial
relicensing rights.

## Organizational information

- The legal identity behind "Nova" is Nova Inc., and the basis on which it
  owns the copyright in the NASL text is recorded on the owner's statement
  (publicly verified; `docs/ownership-verification.md`, Decision 5
  resolved). Registration details are held by the owner and are not stated
  in this repository.
- Authority to act as project owner: Nova Inc., through the repository
  owner account (owner authorization of 2026-12-05).
- Governing law and venue: decided by the owner (Delaware, Section 12).
