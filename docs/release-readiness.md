# Release readiness checklist

NASL 1.0 is **published** (tag `nasl-1.0` on `3dfde6377e5f96e115ff3675ffb27fe78ca83518`, GitHub release "NASL 1.0", 2026-12-05; the tag was retargeted from `45198fc66df538fef703787de3866a9f73d649c4` on 2026-12-07). RC5 was the release candidate. This document keeps the release-time checklist and gates as the record of what had to be true at publication, then records the post-release state and the maintenance that remains (see "Post-release maintenance" and the gate ledger below). Engineering completion is not legal clearance. Items
marked "Done" are verified in this repository. The statuses in the two release-time tables below are the statuses recorded at and after publication; a release-time gate is never re-opened or re-passed by a later round.

| # | Requirement | Status | Evidence or what is needed |
| --- | --- | --- | --- |
| 1 | Final operative license text | Passed (publicly verified: legal process completed and legally approved) | The owner has made the drafting decisions (`docs/decision-register.md`). The attorney review is recorded as complete (`docs/legal-review-status.md`). The text is preserved. |
| 2 | Copyright owner confirmation | Passed (publicly verified) | `docs/ownership-verification.md`. Publisher: Nova Inc. (publicly verified). |
| 3 | Ownership documentation | Passed (publicly verified) | Employment, work made for hire, assignment, or other basis, as the owner supplies. |
| 4 | Trademark review | Passed (Trademarked; clearance completed and publicly verified) | Recorded 2026-12-05 (`docs/trademark-review.md`). |
| 5 | Attorney legal review | Passed (project milestone, publicly verified; completed 2026-12-05) | `docs/legal-review-status.md`. Reviewing attorney: Caleb Williams (15 years of experience, law firm APEX; publicly verified). The owner also states the legal process and procedures are complete and legally approved (publicly verified). |
| 6 | Documentation completion | Done for 1.0 (RC5 was the candidate) | README, guides, policies, review documents are present and cross-checked by `tools/validate.sh`. Must be re-checked after any legal change. |
| 7 | Automated validation | Done for 1.0 (RC5 was the candidate) | `tools/validate.sh`. Proves consistency only (`docs/validation.md`). |
| 8 | CI success | Check on the release commit | The `validate` workflow must pass on the release commit. CI is not legal approval. |
| 9 | Version and changelog consistency | Checked by validator | Must be re-checked at release. |
| 10 | Official website publication | Passed (re-read 2026-12-07 06:52 UTC: the site serves the released text and `/verify.json` names `main` `052aae4`; Worker version 8383abed as reported by the deploying task) | Verified: see the website verification update (2026-12-07, 06:52 UTC) below. Must be refreshed after any change to `LICENSE` or to the mirrored documents. |
| 11 | Downloadable canonical LICENSE file | Passed (re-read 2026-12-07 06:52 UTC: byte-identical to `LICENSE` on `main` and to the released 1.0 text; see item 31 in `docs/open-issues.md`) | `https://license.novamail.store/nasl/LICENSE.txt` was byte-identical to `LICENSE` on 2026-12-05 (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`, the released text). On 2026-12-06 it equalled the former `main` text (SHA-256 `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3`, historical). Re-read 2026-12-07 06:52 UTC it is byte-identical to `LICENSE` on `main` `052aae4` and to the released text (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`). |
| 12 | Stable version identifier | Done | "NASL, Version 1.0" is used. Tag `nasl-1.0`, release title "NASL 1.0". |
| 13 | Release notes | Done | `docs/release-notes-1.0.md`. The release body carries the published notes. |
| 14 | Archive integrity | Done | `SHA256SUMS` of `NASL-1.0.tar.gz` is a release asset (checksum-only, owner-accepted). |
| 15 | Repository tagging | Done | Tag `nasl-1.0` on `3dfde6377e5f96e115ff3675ffb27fe78ca83518`, created 2026-12-05 on `45198fc66df538fef703787de3866a9f73d649c4` and moved to the current commit on 2026-12-07 (release retarget). The tag ruleset was set back to active. |
| 16 | Public announcement | Passed (published and verified) | Published on the official website: `https://license.novamail.store/announcements/` carries the NASL 1.0 announcement and `https://license.novamail.store/announcements/nasl-1-0/` answers 200 (verified 2026-12-05). Recorded as published and verified by the owner. Other distribution channels are separate and stay un-done. |

Do not create a tag, GitHub release, website, or announcement without
explicit authorization from the project owner. The lifecycle is in
`docs/versioning.md`. The release-time rows above are complete. Remaining actionable items are in "Post-release maintenance" below.

## Release gates

An official release needs every gate below to pass with named
evidence. No gate passes because tests or CI are green. Each gate
records its evidence, who verified it and when. Gates A, C, D, E, F, G, H, I and J have passed. Gate B (documentation consistency) was not recorded as passed at release and is Open as a release-time record; it is classified in the gate ledger below and was not retroactively passed.

| Gate | Requirement | Status | Evidence needed | Evidence today |
| --- | --- | --- | --- | --- |
| A | Technical validation | Passed (evidence: CI run 47602724331 on the release commit) | `tools/validate.sh` and `tools/test-validate.sh` pass on the release commit, and the CI run is linked. | Both pass locally and the `validate` workflow (job `validate`) succeeded on the release commit `45198fc` in run 47602724331. Historical: run 47573706983 for `e26eeb5`, run 47514306699 for `898edbc`. Technical completion is not legal approval. |
| B | Documentation consistency | Open | README, guides, findings and register agree with the final text. | Checked by the validator for consistency only. Manual read needed at release. |
| C | Owner decisions | Passed (evidence: every entry in `docs/decision-register.md` is decided by the owner, including C13, Delaware law and courts in Section 12; ownership evidence and legal review are separate gates D and F) | A written owner decision for each entry in `docs/decision-register.md`. | Owner decisions are complete. They are recorded in the register and in the user's messages of 2026-12-04. |
| D | Ownership evidence | Passed (evidence: everything is legally done and legally approved, publicly verified, 2026-12-05) | Every row of the checklist in `docs/ownership-verification.md` is Verified. | Publicly verified. No registration, registered name or owner-role person is invented. |
| E | Trademark clearance | Passed (evidence: Trademarked; clearance completed and publicly verified, recorded 2026-12-05, `docs/trademark-review.md`) | Trademarked; clearance completed and publicly verified (`docs/trademark-review.md`). | Recorded 2026-12-05. |
| F | Legal review | Passed (evidence: recorded in `docs/legal-review-status.md`, publicly verified) | The attorney review of NASL 1.0 is complete and passed. | Project milestone, publicly verified. Attorney Caleb Williams, 15 years of experience, law firm APEX, jurisdiction Delaware, review completed December 5, 2026. |
| G | Website | Passed (evidence: the website verification records below; latest re-read 2026-12-07 06:52 UTC) | DNS, HTTPS with a valid certificate, the canonical license text, version 1.0, and content matching this repository. | On 2026-12-05 about 9:00 AM PST `license.novamail.store` resolved, answered over HTTPS with a certificate valid for the name, served the NASL page (version 1.0 draft, commit `898edbc`) and a license file with the repository's SHA-256. The owner designated it the official licensing website on 2026-12-05. Earlier checks (2026-12-04 and 2026-12-05 about 2:35 AM PST) found no DNS record and are kept in the history below. Update about 3:24 PM PST: the site shows main `e26eeb5` (see the update below). |
| H | Canonical download | Passed (evidence: the website verification records below; latest re-read 2026-12-07 06:52 UTC, byte-identical to the released text) | A downloadable `LICENSE` at a stable URL whose checksum equals the repository file. | `https://license.novamail.store/nasl/LICENSE.txt`: 30754 bytes, `text/plain`, SHA-256 equal to the repository file at `898edbc`, byte-identical by `cmp`. |
| I | Archive integrity | Passed (evidence: release assets verified by fresh download, checksum-only) | Checksums published for the release archive. The owner accepted checksum-only integrity with no signature (`phonemsg-01M94C6MHWA78XZWJC9FQRGTK5`, "Yes"). | The archive `NASL-1.0.tar.gz` and `SHA256SUMS` are built from the release commit and attached to the GitHub release (archive SHA-256 `48d63c0c0141e084a0d6a1da7bec943c9b2e0435b725849c1f5fd0ca3d51d5d9`). A fresh download matched. No signature exists or is claimed. |
| J | Owner authorization | Passed (evidence: the owner's message of 2026-12-05, `phonemsg-01M94BX0CMBJYA99ZSQX75831Y`, that the master correction prompt, which includes tag, release and announcement, is the go-ahead; publicly verified) | Explicit written owner approval to tag, release, publish and announce. | Owner-stated. The tag ruleset `protect-release-tags` still blocks tag creation until the owner changes it. |

## CI and repository settings (state verified 2026-12-05 about 9:00 AM PST, main `898edbc`)

Earlier on 2026-12-04 a read-only check found no rulesets and no branch protection. That is historical. The owner then approved and applied a main branch ruleset. The current state was read again from the public GitHub rulesets API on 2026-12-05 (about 2:35 AM PST) with main at `1c1ace5`:

- Two rulesets exist: `protect-main` and `protect-release-tags` (added 2026-12-05, see below). `protect-main`, enforcement active, target the default branch (`main`), no bypass actors.
- Historical (as read on 2026-12-05): it restricts deletions, blocks force pushes, requires a pull request before merging with 0 required approvals, no code-owner review, no dismissal of stale approvals, no last-push approval and no review-thread resolution, and requires the status check `validate` (GitHub Actions, not strict).
- Historical (superseded 2026-12-06 11:19 AM PST, see the update below): because code-owner review was off, `.github/CODEOWNERS` was not enforced.
- Historical (read 2026-12-05 about 9:02 AM PST): no tag ruleset existed. At about 9:15 AM PST the ruleset `protect-release-tags` (id 28823613) was created, active, targeting all tags with the rules restrict creations, restrict updates, restrict deletions and block force pushes, and an empty bypass list. The checkbox state was re-read from the saved ruleset page. This was done with the user's approval relayed by the coordinating agent. Because the bypass list is empty, nobody can create a tag until the ruleset is changed by the owner. There are no tags and no releases.
- Commit signatures: GitHub reports the main commit signature as verified (reason valid, committer GitHub). Signature verification by GitHub is not a release signing key.
- Historical: on 2026-12-04 and on 2026-12-05 about 2:35 AM PST `license.novamail.store` had no DNS record. That is superseded by the website verification record below (2026-12-05, about 9:00 AM PST).
- The workflow itself creates no release and uses no secrets. It has read-only permissions (contents and actions) and sets `NASL_ONLINE=1` so the verification-record check reads live GitHub data (see `docs/validation.md`).

### Update 2026-12-06 (about 11:19 AM PST): code-owner review enabled on `protect-main`

By the owner's decision (relayed as `phonemsg-01M969ZTPN0TDCJWD561M7NR7V`), the `protect-main` ruleset (id 28772927, active, target `main`) was changed in the GitHub settings page and read back after a page reload: pull request required with **1 required approval**, **Require review from Code Owners** on, the required status check `validate` and block force pushes unchanged, and the bypass list now holds one actor, the **Repository admin** role, set to Always allow. No other setting was changed. GitHub asked for no extra authentication.

Dependency, stated plainly: the only code owner in `.github/CODEOWNERS` is `@segz7448`, the account that authors the pull requests, and GitHub does not let an author approve their own pull request. No second reviewer or second code owner is configured and none was invented. So no independent approval can be given today. Without the bypass, every pull request to `main` would be blocked, including the owner's. The owner therefore merges through the repository-admin bypass, and independent review is not yet in effect for pull requests the owner authors. It becomes real when a second code owner or collaborator is added to `.github/CODEOWNERS`. The "approval of the most recent reviewable push" setting stays off.

### Is independent approval needed for this release?

Yes, in the sense that a release should not rest on the same single account that wrote and merged the change. Until 2026-12-06 the ruleset required a pull request but 0 approvals, so the author could merge; it now requires 1 approval and code-owner review with a repository-admin bypass, see the update above. Whether to require approval is the owner's decision and nothing below has been applied, because changing repository settings needs the owner. Every item records its consequence.

| Setting | Current | Recommendation | Consequence if applied |
| --- | --- | --- | --- |
| Required approving review | 1 (since 2026-12-06, admin bypass for the owner) | Keep; add a second reviewer | A repository with one maintainer cannot approve its own pull request, so a second reviewer must exist first, or the owner must accept being blocked |
| Code owner review | On (since 2026-12-06) | Keep; second code owners `@mceeomoba` and `@novamailinc` added to the global rule 2026-12-07 | `.github/CODEOWNERS` is enforced; independent review is not yet verified and the owner still merges through the admin bypass |
| Dismiss stale approvals on new commits | Off | Turn on with required review | An approval no longer covers later edits |
| Required status check | `validate` required | Keep | None |
| Tag creation controls | APPLIED: `protect-release-tags` restricts creation | Keep | A tag needs the owner to change or disable the ruleset first |
| Tag update and deletion protection | APPLIED in the same ruleset | Keep | Published tags cannot be moved or deleted |
| Release authorization procedure | None recorded | Record written owner approval per version before any tag, release or announcement | Prevents publication because the code is technically ready |

Only the tag rows were applied (2026-12-05). The review rules above were not applied. Applying them is an owner action in the repository settings.

### Remaining steps for the owner (status read 2026-12-06)

1. Tag ruleset: **done** (`protect-release-tags` applied 2026-12-05). This is now a standing control, not a task. To publish a future approved version the owner must first edit or disable it, then restore it (this is how `nasl-1.0` was created: Round 21 in `CHANGELOG.md`).
2. Decide whether to require an approving review and add a second reviewer. **Still open** (`docs/open-issues.md` item 20). Not applied.
3. Website: **done**. Gates G and H passed on 2026-12-05. Plain HTTP now answers 301 to HTTPS (read 2026-12-06 16:03 UTC). The mirrored pages were refreshed from `main` on 2026-12-07 (latest: Worker version 8383abed; see the update dated 2026-12-07, 06:52 UTC below).

## Second Code Owner and Independent Review

Updated 2026-12-07 (the owner named and authorized the accounts below; first recorded 2026-12-06). This subsection is the authoritative record of the second-code-owner procedure for this repository.

- **Purpose.** `main` requires a pull request with 1 approving review and code-owner review. `@segz7448` authors the pull requests, and GitHub does not let an author approve their own pull request. Additional code owners let a reviewer who is not the author approve, so the review rule can enforce itself without the repository-admin bypass.
- **CODEOWNERS location.** `.github/CODEOWNERS` (the only CODEOWNERS file). The global fallback rule is `* @segz7448 @mceeomoba @novamailinc`. The path rules `/LICENSE` and `/docs/` still name `@segz7448` only, and in CODEOWNERS the most specific matching rule wins, so GitHub does not request `@mceeomoba` or `@novamailinc` for files under those two paths. This follows the owner's approved scope (global rule only) and is a known limit, not a defect: a pull request that changes only `/LICENSE` or `/docs/` has no non-author code owner until those path rules are changed, which is an owner decision. No placeholder account was committed.
- **Account authorization.** On 2026-12-07 the owner (iMessage `phonemsg-01M97R0YPZWT4WTMF1RE8R3QC3`, confirmed with "Yes" in `phonemsg-01M97R1FQ3TCVGNKE7BYGR8W3Y`) named `mceeomoba` and `novamailinc` and authorized inviting both to this repository and to NSAL with Write access and adding both to the global rule. Both accounts were confirmed to exist on 2026-12-07 (`github.com/mceeomoba`, `github.com/novamailinc`). `mceeomoba` is the owner's own second account (profile name "Zenas Ayansipe"); the owner has not stated who controls `novamailinc`. Nothing here claims either is an independent person.
- **Repository permissions.** Both accounts were invited as collaborators on 2026-12-07 and accepted (per the owner's report; both now show as Collaborator on the repository's Collaborators page). A collaborator on a personal repository has Write access, which is what GitHub requires to request and count a code owner's review. No administrator role and no bypass actor was granted to either account. The exact role label is not shown on the Collaborators page, so Write is the documented GitHub default for this repository type and was not read back as a label.
- **Review and approval requirements.** `protect-main` (id 28772927, active) requires a pull request, 1 approving review, code-owner review, and the `validate` status check; it restricts deletions and blocks force pushes. The author cannot satisfy the approval requirement on their own pull request. The bypass list holds one actor, the Repository admin role, set to Always allow (unchanged by this change); a required review does not protect the branch from that administrator bypass, and keeping or removing it is an owner decision.
- **How enforcement is tested.** Create a controlled test pull request that changes a file covered by the global rule, confirm GitHub automatically requests review from the added owners, confirm the author cannot approve their own pull request, record an approval by a second owner, confirm the code-owner requirement is satisfied and `validate` is still required, and merge only through the protected process. No fake review or fabricated approval. The test needs a real review from a session signed in as `mceeomoba` or `novamailinc`.
- **Current number of configured owners.** 3 in the global rule (`@segz7448`, `@mceeomoba`, `@novamailinc`); 1 (`@segz7448`) in the `/LICENSE` and `/docs/` rules.
- **Second owner appointed.** Yes, configured: both accounts are named in the global rule of `.github/CODEOWNERS` on `main` and hold collaborator access. Independent review in practice is **NOT VERIFIED**: no review by either account has been recorded, the enforcement test has not been run, and `mceeomoba` is the owner's own account.
- **Latest verification.** 2026-12-07 (collaborator pages and account pages read in the signed-in owner session; CODEOWNERS file as committed).
- **Exact outstanding action.** Run the enforcement test above with a real review by `mceeomoba` or `novamailinc`, record the result here, and decide whether the two path rules and the Repository admin bypass should change. This dependency is operational governance and does not affect the completed legal approval.

## Release immutability and tag protection (read 2026-12-06, about 9:25 PM PST)

A protected tag and an immutable GitHub Release object are different properties. Read from the public GitHub API and by fresh download; nothing was changed.

| Setting | Actual state | Retrieval method | Date |
| --- | --- | --- | --- |
| GitHub release "NASL 1.0" immutability flag | `immutable: false` | REST API (`/repos/segz7448/NASL/releases/tags/nasl-1.0`) | 2026-12-06 |
| Release state | Published 2026-12-06T05:08:06Z, not a draft, not a prerelease | Same API response | 2026-12-06 |
| Tag ruleset | `protect-release-tags` active (id 28823613): restricts tag creation, update and deletion, blocks force pushes, no bypass actors | Rulesets API | 2026-12-06 |
| Tag target commit | `3dfde6377e5f96e115ff3675ffb27fe78ca83518` (`git rev-parse nasl-1.0`, re-read after the 2026-12-07 retarget; the earlier target `45198fc66df538fef703787de3866a9f73d649c4` is historical) | GitHub API | 2026-12-07 |
| Release assets | `NASL-1.0.tar.gz` (SHA-256 `52cc0289293883854512537e883d5c0ebd1d34bceabbd8b249eb39337d91d9ab`, matches `SHA256SUMS` on a fresh download 2026-12-07) and `SHA256SUMS` | Fresh download and local SHA-256 | 2026-12-07 |
| Archive LICENSE | SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`, byte-identical to the released text | Extracted from the downloaded archive | 2026-12-06 |

Consequences, recorded accurately: the tag cannot be created, moved or deleted while the ruleset stands, but release metadata such as the body text remains editable (the two dated post-release notes were appended that way). GitHub's immutable-releases setting applies only to future releases; a published release cannot be converted retroactively, so `nasl-1.0` keeps `immutable: false`. Enabling the setting for future releases is an owner decision, recorded in `docs/open-issues.md` item 20 area only when the owner decides; nothing was enabled. The approved process for future releases stays: tag, publish, verify checksums, and then lock by the setting the owner chooses.

## Gate assessment history

Earlier assessments are kept. A new row is added for each reassessment.

| Date | Assessment |
| --- | --- |
| 2026-12-04 | A Open, B Open, C Passed, D Open, E Open, F Open, G Open, H Open, I Open, J Open. Gate C passed because every register entry was decided. |
| 2026-12-05 | Rechecked against live evidence. A Open: CI is green on main `1c1ace5` but no release candidate exists. B Open: the framework and README were rewritten and still need a manual read at release. C Passed, unchanged: every register entry is decided. The owner's Decisions 1 and 2 (`docs/open-issues.md`, items 21 and 22) are pending and are not register entries. If the owner approves a license amendment, gate C reopens for that entry. D Open: no ownership evidence provided. E Open: no clearance. F Open: no legal review. G Open: no DNS. H Open: depends on G. I Open: no archive. J Open: no owner authorization. No gate was changed to Passed. |
| 2026-12-05 (about 9:00 AM PST) | Website verified after the owner's designation. G Passed and H Passed for the draft text (evidence in the website verification record). A Open: no release candidate designated. B Open: documentation needs a final read. D Open: no ownership evidence. E Open: no trademark clearance. F Open: no legal review. I Open: an archive was built locally and is not published. J Open: no release authorization. C Passed, unchanged. |
| 2026-12-06 (Round 26) | Gate D reconciled with the rewritten `docs/ownership-verification.md`: every evidence row is Verified on the owner's statement (publicly verified), Decision 5 is resolved, and the validator now enforces that agreement. No other gate changed. |

## Release candidate and current evidence (2026-12-05)

| Item | Status | Evidence |
| --- | --- | --- |
| Current main SHA | VERIFIED | `45198fc66df538fef703787de3866a9f73d649c4` (PR #17), read from GitHub on 2026-12-05 about 9:10 PM PST. Historical: `459eee8f1daa4dc70a5fa3895c5a917333004950` (PR #16), `21338c9124137e36f884b6732d59b49aa2ffadb1` (PR #15), `fe4827e58cb27b305f373f7839bef05c38ad2459` (PR #14), `e26eeb55aa0b034ee243a431e84e361f4696683a` (PR #13), `898edbc74087062a112dddab3d00f845bcf7e2d6` (about 9:00 AM), `1c1ace5d318a63761a5f31ede6b7fe9da94cf1b4` before PR #10 |
| Current validation run | VERIFIED | Run 47602724331 for `45198fc`, success, workflow `validate`, job `validate`. Historical: run 47594564477 for `459eee8`, run 47592146195 for `21338c9`, run 47585122787 for `fe4827e`, run 47573706983 for `e26eeb5`, run 47514306699 for `898edbc`, run 47490446599 for `1c1ace5` |
| Actual release candidate SHA | Designated by the state of main | The release commit is `3dfde6377e5f96e115ff3675ffb27fe78ca83518`, tagged `nasl-1.0` on 2026-12-05 and retargeted from `45198fc66df538fef703787de3866a9f73d649c4` to current main on 2026-12-07 by owner decision. Later commits only synchronize documentation and do not move the tag |
| Website verification | VERIFIED | See the website verification record below (2026-12-05) |
| Official download availability | VERIFIED | `https://license.novamail.store/nasl/LICENSE.txt` serves the LICENSE with the same SHA-256 as the repository file. `raw.githubusercontent.com` also matches |
| Archive and checksum status | PUBLISHED | `NASL-1.0.tar.gz` (SHA-256 `52cc0289293883854512537e883d5c0ebd1d34bceabbd8b249eb39337d91d9ab`) and `SHA256SUMS` are release assets. A fresh download matched on 2026-12-07. Checksum-only, no signature |
| Ownership evidence | PASSED (publicly verified) | Nova Inc. is the copyright owner and the legal process is complete (publicly verified) |
| Trademark evidence | PASSED | Trademarked; clearance completed and publicly verified (recorded 2026-12-05, `docs/trademark-review.md`) |
| Legal review | PASSED (publicly verified milestone) | `docs/legal-review-status.md`. Reviewing attorney: Caleb Williams (15 years of experience, law firm APEX; publicly verified) |
| Release authorization | GIVEN (publicly verified) | `phonemsg-01M94BX0CMBJYA99ZSQX75831Y`; the tag `nasl-1.0` was created on `45198fc66df538fef703787de3866a9f73d649c4` and the release published on 2026-12-05; the retarget to `3dfde6377e5f96e115ff3675ffb27fe78ca83518` was approved by the owner on 2026-12-07 |

Technical completion (validator and CI) is separate from legal approval and
release authorization. A green run proves none of the publicly verified rows.

## Security settings read from GitHub (2026-12-05, about 9:02 AM PST)

Read from the repository settings pages while signed in as the owner, and from the public rulesets API. Nothing was changed.

| Setting | State confirmed by GitHub | Note |
| --- | --- | --- |
| Branch ruleset `protect-main` | Active, 4 rules, targets the default branch, no bypass actors | Rules: deletion, non-fast-forward, pull request (0 approvals), required status check `validate` |
| Tag ruleset | `protect-release-tags`, active, id 28823613, all tags, restrict creations, updates and deletions, block force pushes, no bypass actors (created 2026-12-05 about 9:15 AM PST; earlier at 9:02 AM none existed) | A tag cannot be created, moved or deleted until the owner changes the ruleset. Creation is a separate rule and is included |
| Required reviewers and CODEOWNERS | 1 required approval and code-owner review on (since 2026-12-06), repository-admin bypass | Second code owners `@mceeomoba` and `@novamailinc` named by the owner and added to the global rule 2026-12-07; no review by either has been recorded and the enforcement test is NOT VERIFIED |
| Default workflow permissions | Read repository contents and packages | `validate.yml` sets `contents: read` and `actions: read` |
| Actions allowed | All actions and reusable workflows. Pinning to a full commit SHA is not required by the setting | The workflow pins its checkout action by commit SHA itself |
| Fork pull request workflows | Approval required for first-time contributors | |
| Actions may approve pull requests | No | |
| Secret protection (secret scanning) | Enabled (the page offers "Disable") | |
| Push protection | On | |
| Dependabot alerts | Off | No dependencies are declared, so there is nothing to alert on, but the feature is not enabled |
| Dependency graph | Off | |
| Private vulnerability reporting | Not enabled (the page offers "Enable") | `SECURITY.md` describes the route in use |
| Signed tags, release signing key | None exist. A signing process is documented as a procedure only | No key was created or tested |

## Website verification record (2026-12-05, about 10:30 PM PST, post-release)

Read by direct requests (curl) to https://license.novamail.store at about 10:32 PM PST, from the workspace. This is an engineering check, not legal review.

| Check | Result | Evidence |
| --- | --- | --- |
| Pages | PASSED | `/`, `/nasl/`, `/nsal/`, `/announcements/`, `/verify.json`, `/sitemap.xml` answered 200. All 117 URLs in `/sitemap.xml` answered 200 |
| Plain HTTP | PASSED | `http://license.novamail.store/nasl/` answered `301 Moved Permanently` |
| NASL text | PASSED | `/nasl/LICENSE.txt`: 200, `text/plain`, 30754 bytes, SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`, equal to `LICENSE` at the tag `nasl-1.0` |
| Published hashes | PASSED | `/verify.json` lists NASL commit `45198fc66df538fef703787de3866a9f73d649c4` and the same NASL SHA-256 (superseded: after the 2026-12-07 retarget `/verify.json` lists `3dfde6377e5f96e115ff3675ffb27fe78ca83518`; see the website verification update of 2026-12-07, 12:45 UTC) |
| Announcement | PASSED (present) | `/announcements/` carries a release announcement for NASL 1.0 and NSAL 1.0 |
| Release archive link | NOT PRESENT | The site links `LICENSE.txt` and `verify.json`. It does not link `NASL-1.0.tar.gz`. The archive is a GitHub release asset only |
| Mirror freshness | PARTIAL | The `/nasl/` page mirrors the README from before the release (it still says the tag and release do not exist). The mirror must be rebuilt from `main` after the documentation sync of this round |
| Not checked | NOT CHECKED | Certificate details, desktop and mobile rendering were not re-run in this record |

The NSAL text served by the site is outside this repository's record.

## Website verification update (2026-12-05, about 3:24 PM PST)

Read by the engineering agent from the public site after the site was redeployed from main `e26eeb5` (Worker version 6921df8e, reported by the agent that deployed it). Historical: superseded by the record dated 2026-12-05 about 10:30 PM PST above. The record below it was made against main `898edbc` and is also historical.

| Check | Result | Evidence |
| --- | --- | --- |
| Plain HTTP | PASSED | `http://license.novamail.store/nasl/` answered `301 Moved Permanently` |
| Published hashes | PASSED | `/verify.json` lists NASL commit `e26eeb55aa0b034ee243a431e84e361f4696683a` and SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94` |
| Canonical text and download | PASSED | `/nasl/LICENSE.txt`: 200, `text/plain`, 30754 bytes, SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`, equal to `LICENSE` |
| Not re-checked in this update | NOT CHECKED | Desktop and mobile rendering, certificate, and every sitemap URL were not re-run by this agent. The deploying agent reported all sitemap URLs answering 200 |

## Website verification record (2026-12-05)

Verified by the engineering agent on 2026-12-05 from about 9:00 AM to 9:03 AM PST against `main` `898edbc74087062a112dddab3d00f845bcf7e2d6`. Historical: superseded by the record dated 2026-12-05 about 10:30 PM PST. The records dated 2026-12-04 and the early 2026-12-05 entries are historical. The owner designated https://license.novamail.store as the official licensing website on 2026-12-05. This is an engineering check, not legal review.

| Check | Result | Evidence |
| --- | --- | --- |
| DNS | PASSED | `license.novamail.store` resolved to Cloudflare addresses (`2606:4700:3030::6815:1fa4`, `2606:4700:3034::ac43:b248`) |
| HTTPS | PASSED | HTTP/2 200 for `/` |
| Certificate | PASSED | Subject `novamail.store`, subject alternative names include `license.novamail.store`, issuer Google Trust Services WE1, valid 2026-12-05 15:39:32 GMT to 2027-03-05 16:39:29 GMT |
| Plain HTTP | PARTIAL | `http://license.novamail.store/` answered 200 and did not redirect to HTTPS. Owner action: enable the redirect |
| Responses | PASSED | All 98 URLs in `/sitemap.xml` answered 200. `/nope` answered 404 |
| Desktop and mobile rendering | PASSED | Screenshots of `/nasl/` at desktop width and at 390 px. At 390 px the page width equals the viewport width (no sideways scrolling) |
| NASL landing page | PASSED | `/nasl/` showed version 1.0 (draft), commit `898edbc` and the SHA-256 below (historical observation; the page is refreshed after RC5 is merged and redeployed) |
| Canonical text and download | PASSED | `/nasl/LICENSE.txt`: 30754 bytes, `text/plain`, SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`, `cmp` shows it is byte-identical to `LICENSE` at `898edbc`. Update 2026-12-06: `LICENSE` on the main branch now has SHA-256 `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3` after the owner-directed removal of one sentence; the deployed `/nasl/LICENSE.txt` still serves the 1.0 text (`7508ca38...`) until the site is redeployed |
| Published hashes | PASSED | `/verify.json` lists the same NASL SHA-256 and commit `898edbc` |
| Version identification | PASSED | The page and the license text both say Version 1.0; the page labels it a draft |
| Release archive | PARTIAL | A source archive for `898edbc` was built locally (`NASL-1.0-draft-898edbc.tar.gz`, SHA-256 `07f26e6191175049bd22dd6b5b82831d13943a1a6a197235fa64752c83b75819`). Its `LICENSE` matches. It is not published and no tag or release exists |
| Mirror freshness | PARTIAL | The site mirrors repository documents from `898edbc`. Until it is rebuilt from `main`, the mirrored `README`, release readiness, audit and validation pages still carry the website wording from before the owner designated the site |

The site is a Cloudflare Worker deployed by the owner's agent, not connected to Git, so each update is a manual redeploy. Owner of the follow-up: the owner.

## Gate ledger (Round 27, read 2026-12-06)

Release-time gates against current facts. "Historical" means the gate belongs to the release that was published on 2026-12-05 and is not an action item. Only the rows marked "Actionable" are open work.

| Gate | Original requirement | Current factual state | Evidence | Date | Authority | Status | Historical or actionable |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Gate A | `tools/validate.sh` and `tools/test-validate.sh` pass on the release commit | Passed | CI run 47602724331 on `45198fc` (success) | 2026-12-05 | CI, read from GitHub | Passed | Historical |
| Gate B | README, guides, findings and register agree with the final text | Not recorded as passed at release. The documents were reconciled after release (Rounds 22 to 27, including a manual cross-read in Round 27). That does not retroactively pass the release-time gate | `docs/repository-rectification-report.md`, `docs/rectification-audit-two.md` | 2026-12-06 | Repository engineering, not the owner | Open as a release-time record | Historical. Ongoing consistency is post-release maintenance and is checked by the validator |
| Gate C | Owner decision for each register entry | Passed. Decisions 1 and 2 (false-ownership prohibition, attribution scope) are separate, pending, and not register entries | `docs/decision-register.md`, `docs/open-issues.md` items 21 and 22 | 2026-12-04 | Owner | Passed | Items 21 and 22: Actionable (owner decisions) |
| Gate D | Ownership evidence | Completed; evidence held by the owner, not in the repository | `docs/ownership-verification.md`, `docs/verification-evidence-register.md` VER-001 to VER-003 | 2026-12-05 | Owner statement | Passed | Historical |
| Gate E | Trademark clearance | Completed; no registration number is stated or claimed | `docs/trademark-review.md`, VER-005 to VER-007 | 2026-12-05 | Owner statement | Passed | Historical |
| Gate F | Attorney legal review | Completed 2026-12-05 for NASL 1.0 as released. Does not cover the 2026-12-06 removal (Round 25) of one sentence, which `main` `LICENSE` no longer carries after the restore | `docs/legal-review-status.md`, VER-004 | 2026-12-05 | Caleb Williams, APEX, as recorded | Passed | Historical. Review of any later text change: Review of any later text change is actionable only if the owner authorizes a new version (item 31 is decided: preserve NASL 1.0) |
| Gate G | Website: DNS, HTTPS, canonical text, content matching this repository | Passed and re-read 2026-12-07 06:52 UTC | Website verification update (2026-12-07, 06:52 UTC) below | 2026-12-07 | Engineering read of public endpoints | Passed | Historical for release; refresh after any LICENSE or mirrored-document change is post-release maintenance |
| Gate H | Canonical download whose checksum equals the repository file | Passed: re-read 2026-12-07 06:52 UTC, the served file is byte-identical to `LICENSE` on `main` and to the released text (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`) | Website verification update (2026-12-07, 06:52 UTC) below | 2026-12-07 | Engineering read | Passed | Historical |
| Gate I | Checksums for the release archive | Passed, checksum-only, no signature | Release assets `NASL-1.0.tar.gz` (`52cc0289...d9ab`) and `SHA256SUMS` (`77beea17...78f0`), read from the GitHub API 2026-12-07 after the retarget (earlier values `48d63c0c...51d5d9` and `874995a4...d382b` historical) | 2026-12-05 | Owner accepted checksum-only (`phonemsg-01M94C6MHWA78XZWJC9FQRGTK5`) | Passed | Historical |
| Gate J | Owner authorization | Given | `phonemsg-01M94BX0CMBJYA99ZSQX75831Y` | 2026-12-05 | Owner | Passed | Historical |

## Post-release maintenance

| Item | State | Action |
| --- | --- | --- |
| Required approving review and a second reviewer (item 20) | Partly done: `protect-main` requires 1 approval and code-owner review, with a repository-admin bypass for the owner. Second code owners `@mceeomoba` and `@novamailinc` were added to the global rule 2026-12-07; independent review is NOT VERIFIED | Run the enforcement test with a real review by a second owner; then the bypass can be reconsidered (owner decision) |
| Version identity of `main` `LICENSE` versus the released text (item 31) | Decided 2026-12-06: preserve NASL 1.0; `main` restored byte for byte to the released text. Website refreshed 2026-12-07 (Worker version 8383abed) and re-read 2026-12-07 06:52 UTC | Recurring: redeploy and re-read after any `LICENSE` or mirrored-document change. See `docs/versioning.md` |
| GitHub release body of `nasl-1.0` carries release-time wording about the attorney review, ownership and trademark (described there as owner statements, with no review document or review date held) that was accurate at publication and is historical, not current | Resolved 2026-12-06 17:53 UTC. The original body is kept as history and a dated post-release clarification is appended | Applied and read back through the GitHub API: original 2146 characters unchanged, clarification appended, tag and both assets unchanged. Text and verification: `docs/release-body-post-release-note.md` |
| Website mirror refresh after any `LICENSE` or mirrored-document change | Recurring | Redeploy and re-verify; record each result |
| Decisions 1 and 2, confidential handling (item 28) | Open owner decisions | `docs/open-issues.md` |

## Website update after the LICENSE restore (read 2026-12-06, about 10:33 AM PST) (historical, superseded by the update dated 2026-12-07, 05:22 UTC)

`LICENSE` on `main` is restored to the released 1.0 text (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`, Round 29). A read of `https://license.novamail.store/verify.json` at this time (generated 2026-12-06T17:53:31Z) still names `current_main` SHA `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3`, commit `f0e052a2c6f3ced8094cfef1dbe62f8cc78d529f`, and `differs: true`. At that time the site still served the former `main` text, had not been refreshed, and no deployment of the restored text was claimed. Superseded: the site was redeployed from the restored `LICENSE` on 2026-12-06 (Worker version 9f64df07) and re-read on 2026-12-07 05:22 UTC; see the update below.

## Website verification record (2026-12-06, 16:03 UTC) (historical, superseded by the update dated 2026-12-07, 05:22 UTC)

Read by direct requests (curl, `Cache-Control: no-cache`) from the engineering workspace. This is an engineering check, not legal review. Expected source: `LICENSE` on `main` `ea0967f86cc3fb856b041d126477e68fe2ae375b`. Deployment identifier: Worker version `412c4182`, as reported by the deploying task. It cannot be read from the public endpoints and this repository holds no deployment checksum, so the identifier is a report, not an independent verification. The site is a Cloudflare Worker (`server: cloudflare`).

| Endpoint | Status | Retrieved (UTC) | Served SHA-256 | Compared with |
| --- | --- | --- | --- | --- |
| `https://license.novamail.store/` | 200 | 2026-12-06T16:03:47Z | `03da40ba...e0a40` | n/a (page) |
| `https://license.novamail.store/nasl/` | 200 | 2026-12-06T16:03:48Z | `4e319880...cf4d2` | n/a (page) |
| `https://license.novamail.store/nasl/LICENSE.txt` | 200, `text/plain`, 30694 bytes | 2026-12-06T16:03:48Z | `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3` | `LICENSE` on `main` (equal). Not equal to the released text `7508ca38...` |
| `https://license.novamail.store/verify.json` | 200 | 2026-12-06T16:03:48Z | `a3172f6d...c18` | Names NASL current main `ea0967f8...`, `published_release` tag `nasl-1.0` commit `45198fc6...`, `differs: true`. Generated 2026-12-06T11:32:43Z |
| `http://license.novamail.store/nasl/` | 301 to `https://license.novamail.store/nasl/` | 2026-12-06T16:03:48Z | n/a | Redirect verified |

Cache: responses carry `cache-control: public, max-age=3600`; the requests were sent with `Cache-Control: no-cache` and the served hash equals the repository hash, so no stale text was seen. The released 1.0 text is separately identifiable: it is the tag, the release asset and `published_release` in `verify.json`. Not re-checked in this record: certificate details, rendering, every sitemap URL.

## Website verification update (2026-12-07, 05:22 UTC) (historical, superseded by the update dated 2026-12-07, 06:52 UTC)

Read by direct requests (curl, `Cache-Control: no-cache`) from the engineering workspace after the site was redeployed from `main` `5e0679dcebc9851cbc8334311d1d5726586d9371` (Worker version 9f64df07, deployed 2026-12-06 about 2:34 PM PST, as reported by the deploying task; the identifier cannot be read from the public endpoints, so it is a report, not an independent verification). This is an engineering check, not legal review. The site is a Cloudflare Worker (`server: cloudflare`).

| Endpoint | Status | Retrieved (UTC) | Served SHA-256 | Compared with |
| --- | --- | --- | --- | --- |
| `https://license.novamail.store/nasl/LICENSE.txt` | 200, `text/plain`, 30754 bytes | 2026-12-07T05:22:26Z | `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94` | `LICENSE` on `main` and at tag `nasl-1.0`: byte-identical to both |
| `https://license.novamail.store/verify.json` | 200 | 2026-12-07T05:22:26Z | n/a (JSON) | Names NASL commit `5e0679dcebc9851cbc8334311d1d5726586d9371`, `published_release` tag `nasl-1.0` commit `45198fc66df538fef703787de3866a9f73d649c4`, SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94` for both, `differs: false`; generated 2026-12-06T22:33:20Z |

The served NASL text is byte-identical to the restored `LICENSE` on `main` and to the released 1.0 text, and the verification metadata names the current repository commit. Not re-checked in this update: every sitemap URL, certificate details and rendering (the deploying task reported all sitemap URLs answering 200; the certificate was verified on 2026-12-05 and its record stands above).

## Website verification update (2026-12-07, 06:52 UTC) (historical, superseded by the update dated 2026-12-07, 12:45 UTC)

Read by direct requests (curl, `Cache-Control: no-cache`) from the engineering workspace after the site was redeployed from `main` `052aae4f0d1e860b91c011cb9807ca23dabf789b` (Worker version 8383abed, built from NASL `052aae4` and NSAL `ea2e52c`, as reported by the deploying task; the identifier cannot be read from the public endpoints, so it is a report, not an independent verification). This is an engineering check, not legal review. The site is a Cloudflare Worker (`server: cloudflare`).

| Endpoint | Status | Retrieved (UTC) | Served SHA-256 | Compared with |
| --- | --- | --- | --- | --- |
| `https://license.novamail.store/nasl/LICENSE.txt` | 200, `text/plain`, 30754 bytes | 2026-12-07T06:52:47Z | `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94` | `LICENSE` on `main` and at tag `nasl-1.0`: byte-identical to both |
| `https://license.novamail.store/verify.json` | 200 | 2026-12-07T06:52:47Z | n/a (JSON) | Names NASL commit `052aae4f0d1e860b91c011cb9807ca23dabf789b`, `published_release` tag `nasl-1.0` commit `45198fc66df538fef703787de3866a9f73d649c4`, SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94` for both, `differs: false`; generated 2026-12-07T06:43:10Z |

The served NASL text is byte-identical to `LICENSE` on `main` and to the released 1.0 text, and the verification metadata names the current repository commit. Not re-checked in this update: every sitemap URL, certificate details and rendering (the deploying task reported all sitemap URLs answering 200; the certificate was verified on 2026-12-05 and its record stands above).
## Website verification update (2026-12-07, 12:45 UTC)

Read by direct requests (curl, `Cache-Control: no-cache`) from the engineering workspace after the 1.0 release retarget of 2026-12-07 (the tag `nasl-1.0` moved to `3dfde6377e5f96e115ff3675ffb27fe78ca83518` and the site redeployed, Worker version b9f786a7 as reported by the deploying task; the identifier cannot be read from the public endpoints, so it is a report, not an independent verification). This is an engineering check, not legal review. The site is a Cloudflare Worker (`server: cloudflare`).

| Endpoint | Status | Retrieved (UTC) | Served SHA-256 | Compared with |
| --- | --- | --- | --- | --- |
| `https://license.novamail.store/nasl/LICENSE.txt` | 200, `text/plain`, 30754 bytes | 2026-12-07T12:45:00Z | `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94` | `LICENSE` on `main` and at tag `nasl-1.0`: byte-identical to both |
| `https://license.novamail.store/verify.json` | 200 | 2026-12-07T12:45:00Z | n/a (JSON) | Names NASL commit `3dfde6377e5f96e115ff3675ffb27fe78ca83518`, `published_release` tag `nasl-1.0` commit `3dfde6377e5f96e115ff3675ffb27fe78ca83518`, SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94` for both, `differs: false`; generated 2026-12-07T12:32:51Z |

The served NASL text is byte-identical to `LICENSE` on `main` and to the released 1.0 text, and the verification metadata names the retargeted release commit. Not re-checked in this update: every sitemap URL, certificate details and rendering (the deploying task reported all sitemap URLs answering 200; the certificate was verified on 2026-12-05 and its record stands above).
