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
| A | Technical validation | Open | `tools/validate.sh` and `tools/test-validate.sh` pass on the release commit, and the CI run is linked. | Both pass locally and the `validate` workflow (job `validate`) succeeded on main commit `1c1ace5` in run 47490446599. No release candidate commit has been designated, so no release-commit run exists. Technical completion is not legal approval. |
| B | Documentation consistency | Open | README, guides, findings and register agree with the final text. | Checked by the validator for consistency only. Manual read needed at release. |
| C | Owner decisions | Passed (evidence: every entry in `docs/decision-register.md` is decided by the owner, including C13, Delaware law and courts in Section 12; ownership evidence and legal review are separate gates D and F) | A written owner decision for each entry in `docs/decision-register.md`. | Owner decisions are complete. They are recorded in the register and in the user's messages of 2026-12-04. |
| D | Ownership evidence | Open | Every row of the checklist in `docs/ownership-verification.md` is Verified. | None provided. |
| E | Trademark clearance | Open | Official register searches and professional clearance (`docs/trademark-review.md`). | Preliminary search only. Conflicts found for "NASL". |
| F | Legal review | Open | Written review by a qualified lawyer, and resolution of the counsel items. | Not performed. |
| G | Website | Open | DNS, HTTPS with a valid certificate, the canonical license text, version 1.0, and content matching this repository. | On 2026-12-04 at 7:11 AM PST and again on 2026-12-05 at about 2:35 AM PST, `license.novamail.store` had no DNS record (name not found), so nothing could be fetched. The apex `novamail.store` resolved and answered with HTTP 200 on 2026-12-05. The site is not verified. |
| H | Canonical download | Open | A downloadable `LICENSE` at a stable URL whose checksum equals the repository file. | Not available. Depends on gate G. |
| I | Archive integrity | Open | Checksums published for the release archive. | No archive exists. |
| J | Owner authorization | Open | Explicit written owner approval to tag, release, publish and announce. | None. |

## CI and repository settings (state verified 2026-12-05, after the round 11 merge)

Earlier on 2026-12-04 a read-only check found no rulesets and no branch protection. That is historical. The owner then approved and applied a main branch ruleset. The current state was read again from the public GitHub rulesets API on 2026-12-05 (about 2:35 AM PST) with main at `1c1ace5`:

- One ruleset exists: `protect-main`, enforcement active, target the default branch (`main`), no bypass actors.
- It restricts deletions, blocks force pushes, requires a pull request before merging with 0 required approvals, no code-owner review, no dismissal of stale approvals, no last-push approval and no review-thread resolution, and requires the status check `validate` (GitHub Actions, not strict).
- Because code-owner review is off, `.github/CODEOWNERS` is not enforced.
- No tag ruleset exists. Nothing in the settings stops a tag or release from being created. There are no tags and no releases.
- Commit signatures: GitHub reports the main commit signature as verified (reason valid, committer GitHub). Signature verification by GitHub is not a release signing key.
- The website `license.novamail.store` is unverified: it had no DNS record on 2026-12-04 and on 2026-12-05. This is a recorded fact, not a claim that it is up.
- The workflow itself creates no release and uses no secrets. It has read-only permissions (contents and actions) and sets `NASL_ONLINE=1` so the verification-record check reads live GitHub data (see `docs/validation.md`).

### Is independent approval needed for this release?

Yes, in the sense that a release should not rest on the same single account that wrote and merged the change. Today the ruleset requires a pull request but 0 approvals, so the author can merge. Whether to require approval is the owner's decision and nothing below has been applied, because changing repository settings needs the owner. Every item records its consequence.

| Setting | Current | Recommendation | Consequence if applied |
| --- | --- | --- | --- |
| Required approving review | 0 | Require 1 for `LICENSE` and release changes | A repository with one maintainer cannot approve its own pull request, so a second reviewer must exist first, or the owner must accept being blocked |
| Code owner review | Off | Turn on once a second reviewer exists | `.github/CODEOWNERS` would then be enforced |
| Dismiss stale approvals on new commits | Off | Turn on with required review | An approval no longer covers later edits |
| Required status check | `validate` required | Keep | None |
| Tag creation controls | No tag ruleset | Add a tag ruleset restricting creation | A tag then needs the owner's action |
| Tag update and deletion protection | No tag ruleset | Add to the same ruleset | Published tags could not be moved or deleted |
| Release authorization procedure | None recorded | Record written owner approval per version before any tag, release or announcement | Prevents publication because the code is technically ready |

None of these was applied. The exact missing settings are the tag ruleset and the review rules above. Applying them is an owner action in the repository settings.

### Remaining steps for the owner (not applied)

1. Add a tag ruleset (New tag ruleset) that restricts creation, update and deletion, so a release needs approval.
2. Decide whether to require an approving review and add a second reviewer.
3. Website: create the DNS record for `license.novamail.store`, publish the canonical `LICENSE`, then record the result under gate G. Until then the site stays unverified.

## Gate assessment history

Earlier assessments are kept. A new row is added for each reassessment.

| Date | Assessment |
| --- | --- |
| 2026-12-04 | A Open, B Open, C Passed, D Open, E Open, F Open, G Open, H Open, I Open, J Open. Gate C passed because every register entry was decided. |
| 2026-12-05 | Rechecked against live evidence. A Open: CI is green on main `1c1ace5` but no release candidate exists. B Open: the framework and README were rewritten and still need a manual read at release. C Passed, unchanged: every register entry is decided. The owner's Decisions 1 and 2 (`docs/open-issues.md`, items 21 and 22) are pending and are not register entries. If the owner approves a license amendment, gate C reopens for that entry. D Open: no ownership evidence provided. E Open: no clearance. F Open: no legal review. G Open: no DNS. H Open: depends on G. I Open: no archive. J Open: no owner authorization. No gate was changed to Passed. |

## Release candidate and current evidence (2026-12-05)

| Item | Status | Evidence |
| --- | --- | --- |
| Current main SHA | VERIFIED | `1c1ace5d318a63761a5f31ede6b7fe9da94cf1b4`, read from the GitHub API |
| Current validation run | VERIFIED | Run 47490446599, success, workflow `validate`, job `validate` |
| Actual release candidate SHA | NOT STARTED | None designated. The owner has not chosen a release candidate |
| Website verification | BLOCKED | No DNS record for `license.novamail.store` |
| Official download availability | PARTIAL | `raw.githubusercontent.com` serves the LICENSE with the same SHA-256 as the repository file, but it is not an official download location |
| Archive and checksum status | NOT STARTED | No release archive exists |
| Ownership evidence | BLOCKED | None provided; owner declaration only |
| Trademark evidence | BLOCKED | None provided |
| Legal review | BLOCKED | Not performed |
| Release authorization | BLOCKED | None given |

Technical completion (validator and CI) is separate from legal approval and
release authorization. A green run proves none of the BLOCKED rows.
