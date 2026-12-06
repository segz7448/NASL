# NASL project governance

This document describes how the NASL project is maintained. It does not
invent a legal entity, address, governing law, or representative; the
open items are listed at the end.

## Roles

- **Project owner.** The owner of the NASL project, described in the
  project brief as Nova, subject to verification of the appropriate
  legal identity and ownership details. Nova Inc. is the copyright owner of the NASL text by the owner's
  declaration, not independently verified. The owner approves license-text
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

- The attorney review of NASL 1.0 is complete and passed, as stated by
  the owner. It is recorded in `docs/legal-review-status.md`. The owner names the
  reviewing attorney as Caleb Williams (15 years of experience, law firm APEX; owner-stated, not independently verified).
- The approved legal provisions are preserved. A change to the legal
  terms needs explicit owner approval and a version decision.
- The reviewer's name is recorded as the owner supplied it. The date and the
  written outcome are recorded only if the owner supplies them. They are not invented.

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

## Open organizational information (owner to supply)

- The legal identity behind "Nova" and its registration details, and the
  basis on which Nova owns the copyright in the NASL text
  (`docs/ownership-verification.md`).
- Who is authorized to act as project owner in practice.
- Governing law and venue: decided by the owner (Delaware, Section 12).
