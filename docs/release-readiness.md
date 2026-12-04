# Release readiness checklist

NASL 1.0 is a draft. This checklist says what must be true before an
official release. Engineering completion is not legal clearance. Items
marked "Done" are verified in this repository; everything else is open.

| # | Requirement | Status | Evidence or what is needed |
| --- | --- | --- | --- |
| 1 | Final operative license text | Open | The owner has made the drafting decisions (`docs/decision-register.md`). Legal review is still needed (`docs/legal-review-findings.md`). |
| 2 | Copyright owner confirmation | Open | `docs/ownership-verification.md`. Owner declared as Nova Inc.; not independently verified. No registration or address stated. |
| 3 | Ownership documentation | Open | Employment, work made for hire, assignment, or other basis, as the owner supplies. |
| 4 | Trademark review | Open | `docs/trademark-review.md`. The owner declared Nova Inc. owns the names; this is not independently verified and no registration is recorded. A preliminary search found conflicts for "NASL"; professional clearance is required. |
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

## Release gates

An official release needs every gate below to pass with named
evidence. No gate passes because tests or CI are green. Each gate
records its evidence, who verified it and when. Gate C has passed. Every other gate is open.

| Gate | Requirement | Status | Evidence needed | Evidence today |
| --- | --- | --- | --- | --- |
| A | Technical validation | Open | `tools/validate.sh` and `tools/test-validate.sh` pass on the release commit, and the CI run is linked. | The audit ran both locally (see `docs/full-repository-audit.md`). A release-commit run does not exist yet. |
| B | Documentation consistency | Open | README, guides, findings and register agree with the final text. | Checked by the validator for consistency only. Manual read needed at release. |
| C | Owner decisions | Passed (evidence: every entry in `docs/decision-register.md` is decided by the owner, including C13, Delaware law and courts in Section 12; ownership evidence and legal review are separate gates D and F) | A written owner decision for each entry in `docs/decision-register.md`. | Owner decisions are complete. They are recorded in the register and in the user's messages of 2026-12-04. |
| D | Ownership evidence | Open | Every row of the checklist in `docs/ownership-verification.md` is Verified. | None provided. |
| E | Trademark clearance | Open | Official register searches and professional clearance (`docs/trademark-review.md`). | Preliminary search only. Conflicts found for "NASL". |
| F | Legal review | Open | Written review by a qualified lawyer, and resolution of the counsel items. | Not performed. |
| G | Website | Open | DNS, HTTPS with a valid certificate, the canonical license text, version 1.0, and content matching this repository. | On 2026-12-04 at 7:11 AM PST, `license.novamail.store` had no DNS record (name not found), so nothing could be fetched. The apex `novamail.store` resolved and answered with HTTP 200. The site is not verified. |
| H | Canonical download | Open | A downloadable `LICENSE` at a stable URL whose checksum equals the repository file. | Not available. Depends on gate G. |
| I | Archive integrity | Open | Checksums published for the release archive. | No archive exists. |
| J | Owner authorization | Open | Explicit written owner approval to tag, release, publish and announce. | None. |

## CI and repository settings check (2026-12-04)

Read-only check of the repository settings page while signed in as the
repository owner. Nothing was changed.

- Rulesets: none ("You haven't created any rulesets").
- Branch protection rules: none listed on the Branches settings page.
- Tag protection: deprecated page, no rule shown. No tag ruleset exists.
- Consequence: `main` is not protected, no review or status check is required before a push, and nothing in the repository settings stops someone with write access from creating a tag or a release. The workflow itself creates no release, uses no secrets, and has read-only contents permission.
- Recommendation for the owner (not done): add a ruleset that requires pull request review and the `validate` check on `main`, require a second reviewer for `LICENSE`, and add a tag ruleset so releases need approval.

### Exact steps for the owner (not applied)

These changes were not made. Repository settings need the owner's approval.

1. Repository, Settings, Rules, Rulesets, New ruleset, New branch ruleset. Name it `protect-main`, set enforcement to Active, target the default branch.
2. Turn on "Restrict deletions" and "Block force pushes".
3. Turn on "Require a pull request before merging" with 0 required approvals and no code-owner review, so the sole maintainer (`@segz7448`) can still merge. Add a second reviewer account later if a real second review is wanted.
4. Turn on "Require status checks to pass" and add the check `validate` (the job in `.github/workflows/validate.yml`).
5. Add a tag ruleset (New tag ruleset) that restricts creation and deletion, so a release needs approval.
6. Website: create the DNS record for `license.novamail.store`, publish the canonical `LICENSE`, then record the result under gate G. Until then the site stays unverified.
