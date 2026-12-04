# Release readiness checklist

NASL 1.0 is a draft. This checklist says what must be true before an
official release. Engineering completion is not legal clearance. Items
marked "Done" are verified in this repository; everything else is open.

| # | Requirement | Status | Evidence or what is needed |
| --- | --- | --- | --- |
| 1 | Final operative license text | Open | Draft text exists. Owner review and legal review must settle it (`docs/legal-review-findings.md`). |
| 2 | Copyright owner confirmation | Open | `docs/ownership-verification.md`. Owner not yet confirmed; placeholder remains in LICENSE. |
| 3 | Ownership documentation | Open | Employment, work made for hire, assignment, or other basis, as the owner supplies. |
| 4 | Trademark review | Open | `docs/trademark-review.md`. |
| 5 | Qualified legal review | Open | `docs/legal-review-checklist.md`. Not performed. |
| 6 | Documentation completion | Done for this draft | README, guides, policies, review documents are present and cross-checked by `tools/validate.sh`. Must be re-checked after any legal change. |
| 7 | Automated validation | Done for this draft | `tools/validate.sh`. Proves consistency only (`docs/validation.md`). |
| 8 | CI success | Check on the release commit | The `validate` workflow must pass on the release commit. CI is not legal approval. |
| 9 | Version and changelog consistency | Checked by validator | Must be re-checked at release. |
| 10 | Official website publication | Open | Publish https://license.novamail.store with the canonical LICENSE and confirm it serves the release text. |
| 11 | Downloadable canonical LICENSE file | Open | To be published with the site and the release. |
| 12 | Stable version identifier | Open | "NASL, Version 1.0" is used; confirm at release. |
| 13 | Release notes | Open | Prepare at release from `CHANGELOG.md`. |
| 14 | Archive integrity | Open | Publish checksums of the release archive. |
| 15 | Repository tagging | Open | Not done. Needs explicit owner authorization. |
| 16 | Public announcement | Open | Not done. Needs explicit owner authorization. |

Do not create a tag, GitHub release, website, or announcement without
explicit authorization from the project owner. The lifecycle is in
`docs/versioning.md`.
