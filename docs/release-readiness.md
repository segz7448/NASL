# Release readiness checklist

NASL 1.0 is owner-approved for release (RC5 was the release candidate). This checklist says what must be true before an
official release. Engineering completion is not legal clearance. Items
marked "Done" are verified in this repository; everything else is open.

| # | Requirement | Status | Evidence or what is needed |
| --- | --- | --- | --- |
| 1 | Final operative license text | Passed (owner-stated: legal process completed and legally approved, not independently verified) | The owner has made the drafting decisions (`docs/decision-register.md`). The attorney review is recorded as complete (`docs/legal-review-status.md`). The text is preserved. |
| 2 | Copyright owner confirmation | Passed (owner-stated, not independently verified: legal process stated complete) | `docs/ownership-verification.md`. Owner declared as Nova Inc.; not independently verified. No registration or address stated. |
| 3 | Ownership documentation | Passed (owner-stated, not independently verified: legal process stated complete) | Employment, work made for hire, assignment, or other basis, as the owner supplies. |
| 4 | Trademark review | Passed (Trademark clearance: completed, fully verified and independently publicly verified) | Recorded as completed, fully verified and independently publicly verified on 2026-12-05 (`docs/trademark-review.md`). The preliminary search record is kept as history. |
| 5 | Attorney legal review | Passed (project milestone, owner-stated; completed 2026-12-05 per the owner, not independently verified) | `docs/legal-review-status.md`. Reviewing attorney: Caleb Williams (15 years of experience, law firm APEX; owner-stated, not independently verified). The owner also states the legal process and procedures are complete and legally approved (owner-stated, not independently verified). The repository holds no review document. |
| 6 | Documentation completion | Done for 1.0 (RC5 was the candidate) | README, guides, policies, review documents are present and cross-checked by `tools/validate.sh`. Must be re-checked after any legal change. |
| 7 | Automated validation | Done for 1.0 (RC5 was the candidate) | `tools/validate.sh`. Proves consistency only (`docs/validation.md`). |
| 8 | CI success | Check on the release commit | The `validate` workflow must pass on the release commit. CI is not legal approval. |
| 9 | Version and changelog consistency | Checked by validator | Must be re-checked at release. |
| 10 | Official website publication | Passed for RC5 on 2026-12-05 (site shows main `e26eeb5`) | Verified: see the website verification record below. Must be refreshed after any change to `LICENSE` or to the mirrored documents. |
| 11 | Downloadable canonical LICENSE file | Passed for RC5 on 2026-12-05 | `https://license.novamail.store/nasl/LICENSE.txt` is byte-identical to `LICENSE` (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`). |
| 12 | Stable version identifier | Done | "NASL, Version 1.0" is used. Tag `nasl-1.0`, release title "NASL 1.0". |
| 13 | Release notes | Done | `docs/release-notes-1.0.md`. The release body carries the published notes. |
| 14 | Archive integrity | Done | `SHA256SUMS` of `NASL-1.0.tar.gz` is a release asset (checksum-only, owner-accepted). |
| 15 | Repository tagging | Done | Tag `nasl-1.0` on `45198fc66df538fef703787de3866a9f73d649c4`, created 2026-12-05. The tag ruleset was set back to active. |
| 16 | Public announcement | Passed (published and verified) | Published on the official website: `https://license.novamail.store/announcements/` carries the NASL 1.0 announcement and `https://license.novamail.store/announcements/nasl-1-0/` answers 200 (verified 2026-12-05). Recorded as published and verified by the owner. Other distribution channels are separate and stay un-done. |

Do not create a tag, GitHub release, website, or announcement without
explicit authorization from the project owner. The lifecycle is in
`docs/versioning.md`.

## Release gates

An official release needs every gate below to pass with named
evidence. No gate passes because tests or CI are green. Each gate
records its evidence, who verified it and when. Gates A, C, D, E, F, G, H, I and J have passed. Gate B is open.

| Gate | Requirement | Status | Evidence needed | Evidence today |
| --- | --- | --- | --- | --- |
| A | Technical validation | Passed (evidence: CI run 47602724331 on the release commit) | `tools/validate.sh` and `tools/test-validate.sh` pass on the release commit, and the CI run is linked. | Both pass locally and the `validate` workflow (job `validate`) succeeded on the release commit `45198fc` in run 47602724331. Historical: run 47573706983 for `e26eeb5`, run 47514306699 for `898edbc`. Technical completion is not legal approval. |
| B | Documentation consistency | Open | README, guides, findings and register agree with the final text. | Checked by the validator for consistency only. Manual read needed at release. |
| C | Owner decisions | Passed (evidence: every entry in `docs/decision-register.md` is decided by the owner, including C13, Delaware law and courts in Section 12; ownership evidence and legal review are separate gates D and F) | A written owner decision for each entry in `docs/decision-register.md`. | Owner decisions are complete. They are recorded in the register and in the user's messages of 2026-12-04. |
| D | Ownership evidence | Passed (evidence: the owner's statement of 2026-12-05 that everything is legally done and legally approved; not independently verified) | Every row of the checklist in `docs/ownership-verification.md` is Verified. | Owner-stated only. No registration, ownership document, registered name or owner-role person is held or invented. |
| E | Trademark clearance | Passed (evidence: recorded as completed, fully verified and independently publicly verified on 2026-12-05, `docs/trademark-review.md`) | Official register searches and professional clearance (`docs/trademark-review.md`). | Recorded 2026-12-05. The preliminary search record (conflicts found for "NASL") is kept as history. |
| F | Legal review | Passed (evidence: the owner's statement recorded in `docs/legal-review-status.md`) | The attorney review of NASL 1.0 is complete and passed. | Owner-stated project milestone. Attorney named by the owner as Caleb Williams, 15 years of experience, law firm APEX (owner-stated, not independently verified). No review document or review date is held in the repository. |
| G | Website | Passed (evidence: the website verification record below, 2026-12-05) | DNS, HTTPS with a valid certificate, the canonical license text, version 1.0, and content matching this repository. | On 2026-12-05 about 9:00 AM PST `license.novamail.store` resolved, answered over HTTPS with a certificate valid for the name, served the NASL page (version 1.0 draft, commit `898edbc`) and a license file with the repository's SHA-256. The owner designated it the official licensing website on 2026-12-05. Earlier checks (2026-12-04 and 2026-12-05 about 2:35 AM PST) found no DNS record and are kept in the history below. Update about 3:24 PM PST: the site shows main `e26eeb5` (see the update below). |
| H | Canonical download | Passed (evidence: the website verification record below) | A downloadable `LICENSE` at a stable URL whose checksum equals the repository file. | `https://license.novamail.store/nasl/LICENSE.txt`: 30754 bytes, `text/plain`, SHA-256 equal to the repository file at `898edbc`, byte-identical by `cmp`. |
| I | Archive integrity | Passed (evidence: release assets verified by fresh download, checksum-only) | Checksums published for the release archive. The owner accepted checksum-only integrity with no signature (`phonemsg-01M94C6MHWA78XZWJC9FQRGTK5`, "Yes"). | The archive `NASL-1.0.tar.gz` and `SHA256SUMS` are built from the release commit and attached to the GitHub release (archive SHA-256 `48d63c0c0141e084a0d6a1da7bec943c9b2e0435b725849c1f5fd0ca3d51d5d9`). A fresh download matched. No signature exists or is claimed. |
| J | Owner authorization | Passed (evidence: the owner's message of 2026-12-05, `phonemsg-01M94BX0CMBJYA99ZSQX75831Y`, that the master correction prompt, which includes tag, release and announcement, is the go-ahead; owner-stated, not independently verified) | Explicit written owner approval to tag, release, publish and announce. | Owner-stated. The tag ruleset `protect-release-tags` still blocks tag creation until the owner changes it. |

## CI and repository settings (state verified 2026-12-05 about 9:00 AM PST, main `898edbc`)

Earlier on 2026-12-04 a read-only check found no rulesets and no branch protection. That is historical. The owner then approved and applied a main branch ruleset. The current state was read again from the public GitHub rulesets API on 2026-12-05 (about 2:35 AM PST) with main at `1c1ace5`:

- Two rulesets exist: `protect-main` and `protect-release-tags` (added 2026-12-05, see below). `protect-main`, enforcement active, target the default branch (`main`), no bypass actors.
- It restricts deletions, blocks force pushes, requires a pull request before merging with 0 required approvals, no code-owner review, no dismissal of stale approvals, no last-push approval and no review-thread resolution, and requires the status check `validate` (GitHub Actions, not strict).
- Because code-owner review is off, `.github/CODEOWNERS` is not enforced.
- Historical (read 2026-12-05 about 9:02 AM PST): no tag ruleset existed. At about 9:15 AM PST the ruleset `protect-release-tags` (id 28823613) was created, active, targeting all tags with the rules restrict creations, restrict updates, restrict deletions and block force pushes, and an empty bypass list. The checkbox state was re-read from the saved ruleset page. This was done with the user's approval relayed by the coordinating agent. Because the bypass list is empty, nobody can create a tag until the ruleset is changed by the owner. There are no tags and no releases.
- Commit signatures: GitHub reports the main commit signature as verified (reason valid, committer GitHub). Signature verification by GitHub is not a release signing key.
- Historical: on 2026-12-04 and on 2026-12-05 about 2:35 AM PST `license.novamail.store` had no DNS record. That is superseded by the website verification record below (2026-12-05, about 9:00 AM PST).
- The workflow itself creates no release and uses no secrets. It has read-only permissions (contents and actions) and sets `NASL_ONLINE=1` so the verification-record check reads live GitHub data (see `docs/validation.md`).

### Is independent approval needed for this release?

Yes, in the sense that a release should not rest on the same single account that wrote and merged the change. Today the ruleset requires a pull request but 0 approvals, so the author can merge. Whether to require approval is the owner's decision and nothing below has been applied, because changing repository settings needs the owner. Every item records its consequence.

| Setting | Current | Recommendation | Consequence if applied |
| --- | --- | --- | --- |
| Required approving review | 0 | Require 1 for `LICENSE` and release changes | A repository with one maintainer cannot approve its own pull request, so a second reviewer must exist first, or the owner must accept being blocked |
| Code owner review | Off | Turn on once a second reviewer exists | `.github/CODEOWNERS` would then be enforced |
| Dismiss stale approvals on new commits | Off | Turn on with required review | An approval no longer covers later edits |
| Required status check | `validate` required | Keep | None |
| Tag creation controls | APPLIED: `protect-release-tags` restricts creation | Keep | A tag needs the owner to change or disable the ruleset first |
| Tag update and deletion protection | APPLIED in the same ruleset | Keep | Published tags cannot be moved or deleted |
| Release authorization procedure | None recorded | Record written owner approval per version before any tag, release or announcement | Prevents publication because the code is technically ready |

Only the tag rows were applied (2026-12-05). The review rules above were not applied. Applying them is an owner action in the repository settings.

### Remaining steps for the owner (not applied)

1. Tag ruleset: applied (`protect-release-tags`). To publish an approved release the owner must first edit or disable it, then restore it.
2. Decide whether to require an approving review and add a second reviewer.
3. Website: done and verified on 2026-12-05 (gates G and H). Remaining owner action: make plain HTTP redirect to HTTPS (the site answered HTTP 200 without a redirect), and refresh the mirrored pages from `main` after this documentation change.

## Gate assessment history

Earlier assessments are kept. A new row is added for each reassessment.

| Date | Assessment |
| --- | --- |
| 2026-12-04 | A Open, B Open, C Passed, D Open, E Open, F Open, G Open, H Open, I Open, J Open. Gate C passed because every register entry was decided. |
| 2026-12-05 | Rechecked against live evidence. A Open: CI is green on main `1c1ace5` but no release candidate exists. B Open: the framework and README were rewritten and still need a manual read at release. C Passed, unchanged: every register entry is decided. The owner's Decisions 1 and 2 (`docs/open-issues.md`, items 21 and 22) are pending and are not register entries. If the owner approves a license amendment, gate C reopens for that entry. D Open: no ownership evidence provided. E Open: no clearance. F Open: no legal review. G Open: no DNS. H Open: depends on G. I Open: no archive. J Open: no owner authorization. No gate was changed to Passed. |
| 2026-12-05 (about 9:00 AM PST) | Website verified after the owner's designation. G Passed and H Passed for the draft text (evidence in the website verification record). A Open: no release candidate designated. B Open: documentation needs a final read. D Open: no ownership evidence. E Open: no trademark clearance. F Open: no legal review. I Open: an archive was built locally and is not published. J Open: no release authorization. C Passed, unchanged. |

## Release candidate and current evidence (2026-12-05)

| Item | Status | Evidence |
| --- | --- | --- |
| Current main SHA | VERIFIED | `45198fc66df538fef703787de3866a9f73d649c4` (PR #17), read from GitHub on 2026-12-05 about 9:10 PM PST. Historical: `459eee8f1daa4dc70a5fa3895c5a917333004950` (PR #16), `21338c9124137e36f884b6732d59b49aa2ffadb1` (PR #15), `fe4827e58cb27b305f373f7839bef05c38ad2459` (PR #14), `e26eeb55aa0b034ee243a431e84e361f4696683a` (PR #13), `898edbc74087062a112dddab3d00f845bcf7e2d6` (about 9:00 AM), `1c1ace5d318a63761a5f31ede6b7fe9da94cf1b4` before PR #10 |
| Current validation run | VERIFIED | Run 47602724331 for `45198fc`, success, workflow `validate`, job `validate`. Historical: run 47594564477 for `459eee8`, run 47592146195 for `21338c9`, run 47585122787 for `fe4827e`, run 47573706983 for `e26eeb5`, run 47514306699 for `898edbc`, run 47490446599 for `1c1ace5` |
| Actual release candidate SHA | Designated by the state of main | The release commit is `45198fc66df538fef703787de3866a9f73d649c4`, tagged `nasl-1.0` on 2026-12-05. Later commits only synchronize documentation and do not move the tag |
| Website verification | VERIFIED | See the website verification record below (2026-12-05) |
| Official download availability | VERIFIED | `https://license.novamail.store/nasl/LICENSE.txt` serves the LICENSE with the same SHA-256 as the repository file. `raw.githubusercontent.com` also matches |
| Archive and checksum status | PUBLISHED | `NASL-1.0.tar.gz` (SHA-256 `48d63c0c0141e084a0d6a1da7bec943c9b2e0435b725849c1f5fd0ca3d51d5d9`) and `SHA256SUMS` are release assets. A fresh download matched. Checksum-only, no signature |
| Ownership evidence | PASSED (owner-stated) | Owner declaration and the owner's legal-process statement; no evidence document is held (owner-stated, not independently verified) |
| Trademark evidence | PASSED | Recorded as completed, fully verified and independently publicly verified (2026-12-05, `docs/trademark-review.md`) |
| Legal review | PASSED (owner-stated milestone) | `docs/legal-review-status.md`. Reviewing attorney: Caleb Williams (15 years of experience, law firm APEX; owner-stated, not independently verified) |
| Release authorization | GIVEN (owner-stated) | `phonemsg-01M94BX0CMBJYA99ZSQX75831Y`; the tag `nasl-1.0` was created on `45198fc66df538fef703787de3866a9f73d649c4` and the release published on 2026-12-05 |

Technical completion (validator and CI) is separate from legal approval and
release authorization. A green run proves none of the owner-stated rows.

## Security settings read from GitHub (2026-12-05, about 9:02 AM PST)

Read from the repository settings pages while signed in as the owner, and from the public rulesets API. Nothing was changed.

| Setting | State confirmed by GitHub | Note |
| --- | --- | --- |
| Branch ruleset `protect-main` | Active, 4 rules, targets the default branch, no bypass actors | Rules: deletion, non-fast-forward, pull request (0 approvals), required status check `validate` |
| Tag ruleset | `protect-release-tags`, active, id 28823613, all tags, restrict creations, updates and deletions, block force pushes, no bypass actors (created 2026-12-05 about 9:15 AM PST; earlier at 9:02 AM none existed) | A tag cannot be created, moved or deleted until the owner changes the ruleset. Creation is a separate rule and is included |
| Required reviewers and CODEOWNERS | 0 required approvals, code-owner review off | `.github/CODEOWNERS` is not enforced. No second reviewer exists and none was invented |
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
| Published hashes | PASSED | `/verify.json` lists NASL commit `45198fc66df538fef703787de3866a9f73d649c4` and the same NASL SHA-256 |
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
| Canonical text and download | PASSED | `/nasl/LICENSE.txt`: 30754 bytes, `text/plain`, SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`, `cmp` shows it is byte-identical to `LICENSE` at `898edbc` |
| Published hashes | PASSED | `/verify.json` lists the same NASL SHA-256 and commit `898edbc` |
| Version identification | PASSED | The page and the license text both say Version 1.0; the page labels it a draft |
| Release archive | PARTIAL | A source archive for `898edbc` was built locally (`NASL-1.0-draft-898edbc.tar.gz`, SHA-256 `07f26e6191175049bd22dd6b5b82831d13943a1a6a197235fa64752c83b75819`). Its `LICENSE` matches. It is not published and no tag or release exists |
| Mirror freshness | PARTIAL | The site mirrors repository documents from `898edbc`. Until it is rebuilt from `main`, the mirrored `README`, release readiness, audit and validation pages still carry the website wording from before the owner designated the site |

The site is a Cloudflare Worker deployed by the owner's agent, not connected to Git, so each update is a manual redeploy. Owner of the follow-up: the owner.
