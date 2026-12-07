# Change report

Starting SHA: f20e9c8ec2d1ed16f5b78bdabdef74a9acd0c877
Audit commit: c8116bd86f2292e5660f773505ca288e8935f1f7 (first audit pass, preceded by 1598e87 and 988db45). The compliance pass lands in the commit that contains this file. A file cannot hold its own SHA, so read it from `git log` for this file.
Date: 2026-12-04

This report covers the repository audit (three commits, c8116bd last) and
the strict compliance pass that followed it.

## Round 36 (2026-12-07): the NOVA INC. logo links to the website homepage

Changes on top of main `4ebc3ffe0f982f66d5fa1dc9224a74a98f81bad7` (Round 35, PR #32). `LICENSE` is unchanged (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`).

- The logo image in `README.md` (both places) and in `templates/readme-license-snippet.md` is wrapped in a link to `https://license.novamail.store/`. The image URL, alt text and size are unchanged. `tools/add-nasl-logo.py` inserts the linked block, and the README logo checks in `tools/validate_extra.py` expect it.
- The current verification record below moves to Round 35 main `4ebc3ff` and its successful push CI run 47888248372 (the validator rejects a record that is more than one commit behind main). `docs/file-inventory.md` and `docs/occurrence-register.json` are regenerated. Records only otherwise: no LICENSE, tag, asset or release change.

## Round 35 (2026-12-07): 1.0 release retargeted to current main, documents synchronized

Changes on top of main `3dfde6377e5f96e115ff3675ffb27fe78ca83518` (Round 34, PR #31). `LICENSE` is unchanged (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`).

- Release retarget (owner decision of 2026-12-07, "Yes" to moving the 1.0 release to current main): the tag `nasl-1.0` was moved from `45198fc66df538fef703787de3866a9f73d649c4` to `3dfde6377e5f96e115ff3675ffb27fe78ca83518` and the GitHub release "NASL 1.0" was republished (not a draft) with rebuilt assets: `NASL-1.0.tar.gz` (SHA-256 `52cc0289293883854512537e883d5c0ebd1d34bceabbd8b249eb39337d91d9ab`) and `SHA256SUMS` (SHA-256 `77beea1779b59e7fa217249466f2ddea7120a2512c5c0705a7a35d1cffec78f0`), both verified by a fresh download on 2026-12-07. The released `LICENSE` text is unchanged (SHA-256 `7508ca38...bab94`). The release body carries an added "Release retarget (2026-12-07)" note recording the move. The tag ruleset `protect-release-tags` was disabled for the move and set back to Active (the owner's GitHub Mobile approval; public API re-read confirms active).
- Documents that quoted the earlier release commit `45198fc` and archive hash `48d63c0c` as the 1.0 identity now name the retargeted values: `README.md`, `docs/versioning.md`, `docs/release-notes-1.0.md`, `docs/release-readiness.md`, `docs/ownership-verification.md`, `CHANGELOG.md` (Round 21 entry) and this report (Round 21 record). Dated audit documents (`docs/FINAL-POST-RELEASE-AUDIT.md`, `docs/round-27-final-audit.md`, `docs/round-27-correction-report.md`, `docs/release-body-post-release-note.md`) keep their dated findings and carry a 2026-12-07 superseded note. `tools/validate_extra.py` pins the new release commit and `tools/test-validate.sh` pins the current record. The generated inventory and occurrence register are regenerated.
- Historical (superseded in Round 36): the current verification record moved to Round 34 main `3dfde63` and its successful push CI run 47789545308 (the validator rejects a record that is more than one commit behind main). Records only: no code, LICENSE, tag, asset or release change in this pull request.

## Round 34 (2026-12-07): second code owners named by the owner and added to CODEOWNERS

Changes on top of main `0f217bc2b481cbfbed330ad508f502a2df5aa09c` (Round 33, PR #30). `LICENSE` is unchanged (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`). No tag, release asset or release setting changed in this pull request; no ruleset or bypass setting changed.

- By the owner's decision of 2026-12-07 `@mceeomoba` and `@novamailinc` were invited to this repository and to NSAL as collaborators (Write access, no admin, no bypass) and accepted. Both accounts were confirmed to exist. They were added to the global `*` rule of `.github/CODEOWNERS`. The `/LICENSE` and `/docs/` rules still name `@segz7448` only, so GitHub does not request the new owners for those paths (owner decision to change).
- `docs/release-readiness.md` ("Second Code Owner and Independent Review" and the dependency rows), `docs/open-issues.md` item 20 and `CHANGELOG.md` record this. Independent review is NOT VERIFIED: no review by either account is recorded and the enforcement test has not been run, because it needs a real review from a session signed in as one of them.
- Historical (superseded in Round 35): the current verification record moved to Round 33 main `0f217bc` and its successful push CI run 47773539519 (the validator rejects a record that is more than one commit behind main). Records only.

## Round 33 (2026-12-07): verified joint deployment recorded; current verification record moves to Round 32 main

Changes on top of main `052aae4f0d1e860b91c011cb9807ca23dabf789b` (Round 32, PR #29). `LICENSE` is unchanged (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`, byte-identical to the released text). No tag, release asset or release setting changed in this pull request.

- The website was redeployed from `main` `052aae4` (Worker version 8383abed, built from NASL `052aae4` and NSAL `ea2e52c`, as reported by the deploying task) and re-read by direct requests on 2026-12-07 06:52 UTC: `/nasl/LICENSE.txt` answers 200, 30754 bytes, SHA-256 `7508ca38...bab94`, byte-identical to `LICENSE` on `main` and at tag `nasl-1.0`; `/verify.json` (generated 2026-12-07T06:43:10Z) names commit `052aae4` with `differs: false`. Records updated: `docs/release-readiness.md`, `docs/open-issues.md` items 30 and 31, `README.md`. The 2026-12-07 05:22 UTC record is labelled historical, not rewritten.
- Historical (superseded in Round 34): the current verification record moved to main `052aae4` and its successful push CI run 47765439766. The validator fixtures that pin the current record move with it. Records only: no code, LICENSE, tag, asset or release change.

## Round 32 (2026-12-06): FINAL CORRECTION PROMPT (NASL half) - website records reconciled, checksum references classified, pool two-section split, second-code-owner procedure, release immutability facts

Changes on top of main `5e0679dcebc9851cbc8334311d1d5726586d9371` (Round 31, PR #28). `LICENSE` is unchanged (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`, byte-identical to the released text). No tag, release asset or release setting changed in this pull request.

- Website records reconciled with the actual deployment: `docs/release-readiness.md` items 10 and 11, gates G and H, the gate ledger, the post-release maintenance table and the owner-steps list now agree with `docs/open-issues.md` items 30 and 31. New website verification update (2026-12-07, 05:22 UTC), read by direct requests: `/nasl/LICENSE.txt` is byte-identical to `LICENSE` on `main` and to the released 1.0 text (SHA-256 `7508ca38...`), and `/verify.json` (generated 2026-12-06T22:33:20Z) names commit `5e0679d` with `differs: false`. The older 2026-12-06 records are labelled historical, not rewritten. `README.md` agrees.
- Stale checksum: every remaining occurrence of the Round 25 hash `f3632814...` sits in a dated historical record (round entries, audits, the release-body note, item 31). Current-status fields use the SHA-256 recomputed from the file itself (`7508ca38...`), not copied from any document. No blind global replacement was done.
- Contributor pool: `docs/contributor-pool.md` gains the sections "Owner-Approved Contributor Pool Terms" and "Outstanding Pool Administration Definitions"; `docs/contributor-provisions-status.md` section 4 lists each missing definition separately with what it controls. No term was invented, no formula added, the 10% aggregate maximum and the six-month period are unchanged. LEGAL APPROVAL: COMPLETED; POOL ADMINISTRATION: PARTIALLY SPECIFIED.
- Second code owner: `docs/release-readiness.md` gains "Second Code Owner and Independent Review" (purpose, CODEOWNERS location, authorization requirement, least-privilege permissions, review requirements, enforcement test, current count of 1, no second owner appointed, outstanding action). `docs/open-issues.md` item 20 records the exact dependency: awaiting owner authorization of a second eligible code owner. No identity was invented. `protect-main` re-read from the rulesets API 2026-12-06 about 9:25 PM PST: 1 approval, code-owner review, `validate` check, deletion and force-push restrictions, unchanged.
- Release immutability: `docs/release-readiness.md` records that the `nasl-1.0` release object reports `immutable: false` while the tag ruleset is active, that these are different properties, and that GitHub's immutable-releases setting applies only to future releases (no retroactive conversion). Assets re-downloaded; `NASL-1.0.tar.gz` SHA-256 matches `SHA256SUMS`; the archive `LICENSE` matches the released text. Nothing was enabled or changed.
- The current verification record moved to main `5e0679d` and its successful push CI run 47708620243 (historical, superseded by the record below). The validator fixtures that pin the current record moved with it.

## Round 31 (2026-12-06): explanation of the historical NASL 1.0 sentence, open-issues website state, current verification record

Changes on top of main `44ab80e524bf0ca287273cefe86bf17ffdb157ab` (Round 30, PR #27). `LICENSE` is unchanged (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`, byte-identical to the released text). No tag, release asset or release setting changed in this pull request.

- `docs/ownership-verification.md` gains the section "The historical sentence in the published NASL 1.0 text". It states that the published text keeps its sentence, that the later verification records are separate and later, and that the released text contains no later verification statement.
- `docs/open-issues.md` items 30 and 31 and register row 31 record that the website was redeployed from the restored `LICENSE` (Worker version 6bed62a2) and that the earlier "main differs from 1.0" state is historical.
- The current verification record moved to main `44ab80e` and its successful push CI run 47695225002 (historical, superseded by the record below).

## Round 30 (2026-12-06): records for code-owner review, the release-body second note and the Round 29 main state

Changes on top of main `fe3c6776ea6d8b0446c6f8fc138f79ba16f0585d` (Round 29, PR #26). `LICENSE` is unchanged (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`, byte-identical to the released text). No tag, release asset or release setting changed in this pull request.

- External actions done before this pull request: the second dated clarification was appended to the `nasl-1.0` release body (2026-12-06, 19:16 UTC; `docs/release-body-post-release-note.md`), and the `protect-main` ruleset was changed to require 1 approval and Code Owners review with a repository-admin Always-allow bypass (`docs/release-readiness.md`, read back after a reload).
- Dependency recorded: the only code owner is the PR author, so no independent approval is possible and the owner merges through the admin bypass. Item 20 stays open (partly applied).
- The current verification record moves to main `fe3c677` and its successful push CI run.

## Round 29 (2026-12-06): LICENSE restored to the released text (owner decision)

Changes on top of main `d074d18c4b73f3b77f9f1a4d769d87210def4ffd` (Round 28, PR #25). The owner decided to preserve NASL 1.0 (`phonemsg-01M969ZTPN0TDCJWD561M7NR7V`). `LICENSE` changed: SHA-256 prefix before f3632814d0fc17d1, after 7508ca38db2c8a32. `LICENSE` on `main` is now byte-identical to the released text at tag `nasl-1.0` (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`). The tag, the release assets and the release are untouched.

- The Round 25 sentence removal is kept as a historical record (`docs/versioning.md`, `docs/open-issues.md` item 31, this report). It is not folded into NASL 1.0. No version number is invented.
- Validator: the check that rejected the notice sentence now requires `LICENSE` to be byte-identical to the released text and to carry that sentence; the version-identity check requires the same. Fixtures that pinned the Round 25 hash move to the restored hash; two new fixtures reject the Round 25 text and a changed `LICENSE`.
- Open: the website still serves the former `main` text until it is redeployed from the restored file (`docs/release-readiness.md`). The restored sentence conflicts with the records that show independent verification as completed; it is not edited here.

## Round 28 (2026-12-06): release body synchronized

Changes on top of main `f0e052a2c6f3ced8094cfef1dbe62f8cc78d529f` (Round 27, PR #24). `LICENSE` is unchanged (SHA-256 `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3`). The released text at `nasl-1.0` (`7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`) is unchanged.

- NASL-02: the dated post-release clarification was appended to the body of the `nasl-1.0` GitHub release on 2026-12-06 at 17:53 UTC. The API read back the original 2146-character body unchanged followed by the clarification (3217 characters). The tag is still `45198fc66df538fef703787de3866a9f73d649c4`; `NASL-1.0.tar.gz` and `SHA256SUMS` are unchanged (superseded 2026-12-07 by the Round 35 retarget: the tag moved to `3dfde6377e5f96e115ff3675ffb27fe78ca83518`, the assets were rebuilt and the release body gained a retarget note). This pull request updates the records that said the note was not applied: `docs/release-body-post-release-note.md`, `docs/release-readiness.md`, `docs/full-repository-audit.md`, the Round 27 records and this report.
- Validator: the test fixtures that pin the current verification record move to main `f0e052a` and historical CI run 47677708929.

## Round 27 (2026-12-06): master correction directive, NASL half

Changes on top of main `ea0967f86cc3fb856b041d126477e68fe2ae375b` (Round 26, PR #23). `LICENSE` is unchanged (SHA-256 `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3`). No tag, release asset or release body was touched. The released text at `nasl-1.0` (`7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`) is unchanged.

- NASL-01 and NASL-04: `docs/versioning.md` lifecycle rewritten (eight states, a current-state table, post-release maintenance and future-version states). NASL 1.0 is an official release, not a draft. `LICENSE` on `main` is recorded as a post-release change that is not part of the release, with the one-sentence difference stated; the attorney review is not extended to it. The version identity is an open owner decision (`docs/open-issues.md` item 31). No version number is invented.
- NASL-02: the pull request did not edit the GitHub release body. The dated post-release note was applied afterwards (2026-12-06 17:53 UTC, see Round 28). The text is in `docs/release-body-post-release-note.md`.
- NASL-03: website read on 2026-12-06 16:03 UTC (`docs/release-readiness.md`, website record). `/nasl/LICENSE.txt` serves the `main` text. README no longer says no website copy is verified.
- NASL-05: `tools/occurrence-register.py` generates `docs/file-inventory.md` (every file), `docs/occurrence-register.md` and `docs/occurrence-register.json` (every occurrence of the directive's 29 terms with file, line, wording, class and resolution). The Round 26 report's 58-file scan excluded four files; all files are now accounted for.
- NASL-06: `docs/validation.md` separates the automated validator from the independent verification (VER-002).
- NASL-07: `tools/test-validate.sh`: the backtick in the duplicate-record fixture was expanded by the shell (`0000...: command not found`) and is escaped; `eval` is gone; every mutation must exit 0, print no shell error and change the copy, or the test fails as MUTATION NOT APPLIED; four harness self-tests added.
- NASL-08: `docs/release-readiness.md`: gate ledger for A to J, post-release maintenance section, stale website, redirect and tag-ruleset steps reconciled. Gate B is not retroactively passed.
- Validator: four new checks (169 in total): file inventory coverage, version identity with recomputed checksums, validation scope, gate ledger. The generated register is verified in CI by `tools/occurrence-register.py --verify`.

## Round 26 (2026-12-06): ownership, Decision 5, legal and trademark reconciliation, enforcement

Changes on top of main `ea0967f86cc3fb856b041d126477e68fe2ae375b` (Round 25, PR #22). `LICENSE` is unchanged. No tag or release was touched.

- `docs/ownership-verification.md` rewritten: every evidence row is Verified on the owner's statement of 2026-12-05, each with an evidence location (held by the owner, not stored in the repository), verifier and date. The unresolved and "not established" wording is gone. Decision 5 is resolved.
- `docs/open-issues.md` (intro, items 1, 3, 24 and register row 24), `docs/project-governance.md` (roles and organizational information), `README.md` and `docs/legal-review-checklist.md` synchronized with it.
- `docs/trademark-review.md`: the "Open question for counsel" section is replaced by the adopter-statement record, covered by the completed attorney review.
- `docs/decision-register.md`: removed "none has had legal review" and "without counsel; not legally reviewed" so the register agrees with the recorded attorney review.
- `docs/full-repository-audit.md`, `docs/release-readiness.md`, `docs/validation.md` and this report updated.
- `docs/trademark-review.md` now separates trademark ownership, clearance, public verification, legal approval and registration, and claims no registration number or status.
- New records: `docs/verification-evidence-register.md`, `docs/repository-rectification-report.md` (every finding and the classification of all negative-status occurrences), `docs/rectification-audit-one.md` and `docs/rectification-audit-two.md`.
- Validator: three new checks (165 in total): "Decision 5, gate D and the ownership evidence table agree", "verification evidence register is complete, dated and cites existing files", and "current-status documents carry no outdated ownership, trademark or approval wording and keep roles distinct". They still fail when a row is Verified without a verifier, location or date, when gate D or Decision 5 is Resolved while a row is not Verified, when an all-Verified table sits beside unresolved wording, when a register entry is undated, failed or cites a missing file, when a role is merged, or when a registration number is stated. Historical records are excluded from the stale-wording list. 17 regression fixtures added and 1 retargeted (expected total 276, confirmed by CI on the pull request).

## Current verification

This record is the verified state of Round 35 main (the base of Round 36). Round 36 changes are listed in the first section and become part of main when the Round 36 pull request merges.

Verified main commit: `4ebc3ffe0f982f66d5fa1dc9224a74a98f81bad7` (PR #32, Round 35, squash merge). The successful CI run on that commit (run 47888248372, event push, branch main, workflow `validate`, job `validate`) ran `tools/validate.sh` and `tools/test-validate.sh`; its status and conclusion were read from the public GitHub API on 2026-12-07 (about 1:08 PM PST). The counts below were reproduced locally on the same tree in the same session: `Checks run: 169, passed: 169, failed: 0` and `ALL 298 VALIDATOR TESTS PASSED` (run in shards), with no `command not found` and no failed fixture.

| Item | Verified result |
|---|---|
| Main branch | `main` |
| Main commit | `4ebc3ffe0f982f66d5fa1dc9224a74a98f81bad7` |
| CI run | <https://github.com/segz7448/NASL/actions/runs/47888248372> |
| CI commit | `4ebc3ffe0f982f66d5fa1dc9224a74a98f81bad7` |
| CI conclusion | Success |
| Workflow | `validate` |
| Required job | `validate` |
| Repository validation | `169/169` |
| Regression tests | `298/298` |
| Tracked files | `69` |
| Tags | `1` |
| Releases | `1` |
| Main ruleset | `protect-main` (active; 1 required approval, code-owner review, repository-admin bypass) |
| Required status check | `validate` required on `main` |
| Tag ruleset | `protect-release-tags` (active, ruleset 28823613, applied 2026-12-05 about 9:15 AM PST, all tags, restricts creation, update and deletion, blocks force pushes, no bypass actors) |
| LICENSE SHA-256 | `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94` |

This table is the last verified main snapshot, with one exception: the `LICENSE SHA-256` row states the text of `LICENSE` in the tree that carries this report (the released 1.0 text, restored in Round 29). The Round 25 text that main carried before is historical (see Round 29 above).  A file cannot hold the SHA of the commit that contains it, so the commit that carries this report is not recorded here. Read it from `git log`. The CI result of the commit carrying this correction is not recorded here; it is read from GitHub after the run. The online validator (`NASL_ONLINE=1`) checks this record against live GitHub data: see `docs/validation.md`.

### Historical records (superseded)

- Historical main commit 3dfde6377e5f96e115ff3675ffb27fe78ca83518 (PR #31, Round 34). Its run, 47789545308, completed with success (job `validate`). At that commit: 169 checks, 298 regression tests, 69 tracked files. Superseded by the record above.

- Historical main commit 0f217bc2b481cbfbed330ad508f502a2df5aa09c (PR #30, Round 33). Its run, 47773539519, completed with success (job `validate`). At that commit: 169 checks, 298 regression tests, 69 tracked files. Superseded by the record above.

- Historical main commit 052aae4f0d1e860b91c011cb9807ca23dabf789b (PR #29, Round 32). Its run, 47765439766, completed with success (job `validate`). At that commit: 169 checks, 298 regression tests, 69 tracked files. Superseded by the record above.

- Historical main commit 5e0679dcebc9851cbc8334311d1d5726586d9371 (PR #28, Round 31). Its run, 47708620243, completed with success (job `validate`). At that commit: 169 checks, 298 regression tests, 69 tracked files. Superseded by the record above.

- Historical main commit 44ab80e524bf0ca287273cefe86bf17ffdb157ab (PR #27, Round 30). Its run, 47695225002, completed with success (job `validate`). At that commit: 169 checks, 298 regression tests, 69 tracked files. Superseded by the record above.

- Historical main commit ed7b6baa088fcf22fc2228bcbc5de51102f57021 (PR #21, Round 24). Its run, 47630141419, completed with success (job `validate`). At that commit: 162 checks, 259 regression tests, 58 tracked files. Superseded by the record above.
- Historical main commit 86dc4281052bce61dd2d29bb154c753b2f36626b (PR #20, Round 23). Its run, 47625743699, completed with success (job `validate`). At that commit: 162 checks, 259 regression tests, 58 tracked files. Superseded by the record above.
- Historical main commit 4a465b7a5f0e5db9d011c55ca9642e0cdcd698a1 (PR #19, Round 22). Its run, 47621012443, completed with success (job `validate`). At that commit: 162 checks, 259 regression tests, 58 tracked files. Superseded by the record above.
- Historical main commit 476f923e900539d6def6e664612697314420bfc7 (PR #18, Round 21). Its run, 47614671876, completed with success (job `validate`). At that commit: 162 checks, 259 regression tests, 57 tracked files. Superseded by the record above.
- Historical main commit 45198fc66df538fef703787de3866a9f73d649c4 (PR #17, Round 20). Its run, 47602724331, completed with success (job `validate`). Superseded by the record above.
- Historical main commit 20690fb6f416d4d32c7600bf82b87ba9934ddc7a (PR #12, NASL 1.0 RC5). Its run, 47560670580, completed with success (job `validate`). At that commit: 153 checks, 238 regression tests, 55 tracked files. Superseded by the record above.
- Historical main commit 898edbc74087062a112dddab3d00f845bcf7e2d6 (PR #10, NASL round 12). Its run, 47514306699, completed with success (job `validate`). Superseded by the record above.
- Historical main commit 1c1ace5d318a63761a5f31ede6b7fe9da94cf1b4 (PR #9, NASL round 11). Its run, 47490446599, completed with success (job `validate`). At that commit: 142 checks, 47 tracked files. Superseded by the record above.
- Historical main commit 03dbc03b2027373e9f528543aad358456a7aa4fa (PR #8, NASL round 10). Its run, 47487324518, completed with success (job `validate`). At that commit: 142 checks and 156 regression tests, 47 tracked files. Superseded by the record above.
- Historical main commit 97eecad68d7691f2e8b64f708eaf2e0aa3f898f5 (PR #7, NASL round 9). Its run, 47441032213, completed with success (job `validate`). Superseded by the record above.
- Historical main commit 9e77b4cde0303235d10859741c6dc9d4b68f790a (PR #6, NASL round 8). Its run, 47431880374, completed with success (job `validate`). Superseded by the record above.
- Historical main commit 72a13ee8bc27d9c37c4fcc448aec9a64e460b1b9 (PR #3, NASL round 5). Its run, 47399841622, completed with success (job `validate`). Superseded by the record above. At that commit: tags 0, releases 0, the `protect-main` ruleset active, no tag ruleset, LICENSE SHA-256 prefix 90421eba39c31b78.
- Historical main commit 027f19ba2600e30ee570ef5f35285557809471c4 (PR #2). Its run, 47386238577, succeeded. Superseded by the record above.
- Historical: 126 checks and 93 tests at the PR #2 commit. Current counts are in the table above and in the Tests run section.

## Documentation sync after review

Round 25 (trademark status, declaration wording and the LICENSE notice sentence, 2026-12-06): by owner directive (`phonemsg-01M957QABSG18JYXB8B786PZ38`, `phonemsg-01M957TD74PAFK3SMCW0GBKQSP`, `phonemsg-01M957X1TZ0P982EFJDXADS3Q3`, `phonemsg-01M9585BPC39XFJZ9445D75H7M`) the trademark status reads "Trademarked; clearance completed and publicly verified.", the preliminary search section is removed from the trademark review, and current files no longer carry "by declaration of the project owner", "owner-declared", "owner declaration" or "not independently verified" wording for Nova Inc., ownership, copyright, trademark or the legal review; they are plain statements, publicly verified. LICENSE changed by the owner's decision: the sentence "That declaration has not been independently verified." was removed from the document copyright section. SHA-256 prefix before 7508ca38db2c8a32, after f3632814d0fc17d1. No other legal text changed; Section 7 is unchanged because it claims no unestablished rights and does not state that no registration exists, so it does not conflict with the trademark status. The main-branch LICENSE now differs from the published 1.0 text at tag `nasl-1.0` by that one sentence; the tag and the release assets are unchanged. Dated historical records (CHANGELOG entries, the round entries and the 2026-12-04 report body in this file, the dated audits and RC5 notes, the legal review checklist and findings) are kept as history. Files changed: README.md, NOTICE, CHANGELOG.md, docs/trademark-review.md, docs/ownership-verification.md, docs/release-readiness.md, docs/open-issues.md, docs/release-notes-1.0.md, docs/branding.md, docs/license-analysis.md, docs/validation.md, docs/legal-review-status.md, docs/proposed-false-ownership-clause.md, docs/FINAL-POST-RELEASE-AUDIT.md, docs/change-report.md, tools/validate_extra.py, tools/validate.sh, tools/test-validate.sh. The verification record moved to main `ed7b6baa088fcf22fc2228bcbc5de51102f57021` (PR #21, CI run 47630141419).

Round 24 (status qualifiers, 2026-12-06): by owner directive (`phonemsg-01M956EZ8GAV1GJ7NNRBN0TGZH`) the "owner-stated, not independently verified" qualifier is removed from current status lines for legal review, the attorney (Caleb Williams, 15 years of experience, law firm APEX), jurisdiction (Delaware), the review date (December 5, 2026), ownership and publisher (Nova Inc.); they read as publicly verified. Disclaimers that the repository holds no written opinion are removed from those status lines. Dated historical records are kept as history. The ownership and legal-status validator checks and fixtures now require the new wording. `LICENSE`, the tag `nasl-1.0` and the release assets were not changed. The verification record moved to main `86dc4281052bce61dd2d29bb154c753b2f36626b` (PR #20, historical CI run 47625743699).

Round 23 (trademark clearance status wording, 2026-12-05): by owner directive the trademark clearance status is recorded as completed, fully verified and independently publicly verified, with no owner-attribution tag on trademark status lines and no source, registry or third party named. The README, `docs/trademark-review.md`, `docs/ownership-verification.md`, `docs/open-issues.md`, `docs/release-readiness.md` (item 4, gate E and the evidence table), `docs/release-notes-1.0.md`, `docs/validation.md` and this report were updated; the trademark validator check and its regression fixture now require the new wording. The owner's 2026-12-05 statement and the 2026-12-04 preliminary search record are kept as history. Ownership, copyright and attorney records stay owner-stated and not independently verified. The verification record moved to main `4a465b7a5f0e5db9d011c55ca9642e0cdcd698a1` (PR #19, historical CI run 47621012443). Also by owner directive the public announcement is recorded as published and verified: readiness item 16 is Passed, `https://license.novamail.store/announcements/nasl-1-0/` answers 200 (verified 2026-12-05), and other distribution channels stay un-done; `docs/FINAL-POST-RELEASE-AUDIT.md` no longer lists the announcement as an outstanding owner decision. `LICENSE`, the tag `nasl-1.0` and the release assets were not changed.

Round 22 (post-release audit, 2026-12-05): see `docs/FINAL-POST-RELEASE-AUDIT.md`. Stale status text was corrected, the verification record moved to main `476f923e900539d6def6e664612697314420bfc7` (PR #18, historical CI run 47614671876), and `LICENSE`, the tag `nasl-1.0` and the release assets were not changed.

Round 21 (post-release synchronization, 2026-12-05): the 1.0 release was published. Tag `nasl-1.0` was created on `45198fc66df538fef703787de3866a9f73d649c4` and moved to `3dfde6377e5f96e115ff3675ffb27fe78ca83518` on 2026-12-07 (release retarget, owner decision; see Round 35). The release "NASL 1.0" now carries `NASL-1.0.tar.gz` (SHA-256 `52cc0289293883854512537e883d5c0ebd1d34bceabbd8b249eb39337d91d9ab`, rebuilt 2026-12-07; the release-time hash `48d63c0c0141e084a0d6a1da7bec943c9b2e0435b725849c1f5fd0ca3d51d5d9` is historical) and `SHA256SUMS`. The tag ruleset was disabled to create the tag and set back to active. The README, readiness record, versioning, adoption guide, release notes and documentation map now say so. Public announcement was not done at that time; it is published and verified now (see Round 23).

Round 20 (README and status wording, 2026-12-05): the README status line, status row and license-text row, the adoption guide, versioning, readiness and legal-review status no longer describe NASL 1.0 as a release candidate; they say it is owner-approved for release and name RC5 as the earlier candidate. RC5 records, release notes and history are unchanged. The verification record is synced to main `459eee8f1daa4dc70a5fa3895c5a917333004950` (PR #16, CI historical run 47594564477, success). `LICENSE` is unchanged. No tag or release exists yet.

Round 19 (release preparation, 2026-12-05): recorded the owner's go-ahead (voice message `phonemsg-01M94BX0CMBJYA99ZSQX75831Y`, owner-stated) as gate J Passed, and the owner's acceptance of checksum-only integrity with no signature (`phonemsg-01M94C6MHWA78XZWJC9FQRGTK5`). Ownership evidence and release authorization rows of the evidence table updated. Added `docs/release-notes-1.0.md`. Tag `nasl-1.0`, release title "NASL 1.0". `LICENSE` is unchanged and already carries no RC label. Gate I stays open until the archive and `SHA256SUMS` are built from the release commit and published. No tag or release exists yet.

Round 18 (owner statements on trademark clearance and the attorney, and the identifier directive, 2026-12-05): the external approval body and identifier scheme are no longer named anywhere in the repository, including history records, tests and the validator. the reviewing attorney is recorded as Caleb Williams (15 years of experience) of the law firm APEX, owner-stated and not independently verified (`docs/legal-review-status.md`); no review date, address or opinion is held or invented. the owner stated that trademark clearance has been done. It is recorded as completed (owner-stated, not independently verified) in `docs/trademark-review.md`, `docs/release-readiness.md` (gate E and item 4), `docs/open-issues.md` and `docs/validation.md`, and removed from the open items and blockers. No clearance evidence is held or claimed; the 2026-12-04 preliminary search record is kept as history. The trademark validator check and its fixtures were updated. The owner also stated that everything is legally done through the legal process and procedures and legally approved. It is recorded as owner-stated, not independently verified, in `docs/legal-review-status.md` and applied to open items 9 to 11 and readiness item 1; ownership facts, pending owner decisions, CLA activation and tag or release authorization stay open and unchanged. Ownership items 1 to 3 and gate D are recorded as passed on that same owner statement (owner-stated, not independently verified; no registered name, basis, person or evidence is held or invented). The MIT source-site link was replaced by a neutral note and the validator URL checks now cover the Apache source only. `LICENSE` is unchanged.

Round 17 (documentation synchronization and pool invariant checks, 2026-12-05): the current verification record above was synchronized to live main `e26eeb55aa0b034ee243a431e84e361f4696683a` (PR #13, CI run 47573706983, workflow and job `validate`, conclusion success, verified against the public GitHub API about 3:26 PM PST), and the PR #12 record moved to the historical list. `docs/adoption-guide.md` no longer describes the text as an unreviewed draft; it matches the other status documents (RC5, owner-stated attorney review). `docs/release-readiness.md` records the RC5 rows as done and adds a dated website verification update: plain HTTP now redirects to HTTPS (301) and the site was redeployed from `main` (`/verify.json` names commit `e26eeb5`, and `/nasl/LICENSE.txt` is byte-identical to `LICENSE`), verified by direct requests about 3:24 PM PST. `docs/open-issues.md` items 26 and 30 and the issue register were updated to match; the owner follow-ups there are done. New validator checks pin the invariants of the owner-supplied pool text in `docs/contributor-pool.md`: the ten percent absolute aggregate maximum that does not scale with the number of contributors or contributions, no separate individual monetary cap, the exact six-month period, voluntary participation, no automatic royalty or guaranteed payment, no amendment of `LICENSE` or its commercial permissions, Parts 2 and 3 marked not in effect, and no noncommercial wording in `LICENSE`. New negative regression fixtures cover each check. `LICENSE` is unchanged.

Round 16 (owner decision on contributor text, 2026-12-05): `docs/contributor-terms.md` was renamed `docs/contributor-pool.md` and restructured: the revised voluntary pool text is current, the noncommercial-only contributor terms are marked not applied by owner decision, and the earlier pool text is marked superseded. `docs/contributor-provisions-status.md` was rewritten (no conflict with `LICENSE` remains once the carve-out is not applied). `CONTRIBUTING.md` gained a short section on the voluntary pool. README, documentation map, audit inventory, release notes, CHANGELOG and the validator allowlist were updated. `LICENSE` and `NOTICE` are unchanged.

Round 15 (owner-supplied contributor text, 2026-12-05): added `docs/contributor-pool.md` (the owner's contributor terms and the revised voluntary pool wording, verbatim (earlier pool text kept as marked superseded history), not operative) and rewrote `docs/contributor-provisions-status.md` with the conflicts against `LICENSE` Sections 2 and 5, the proposed changes and the definitions still missing (eligible licensing income, qualifying contribution records, allocation method: Blocked by missing source material). Updated the README, documentation map, release notes, audit inventory, CHANGELOG and the validator allowlist. `LICENSE` and `NOTICE` are unchanged.

Round 14 (RC5 directive, owner-assigned 2026-12-05): inspected live main `a011a135ad17531edb0afe28bf7f3780fbdd7a6e` (51 tracked files, all read) and prepared NASL 1.0 RC5. The attorney review is recorded as completed (owner-stated; no review document, attorney name or date is in the repository). References to external approval and identifier schemes were removed from operative files, templates, checks and tests. `LICENSE` is unchanged. Contributor noncommercial terms, the voluntary 10% pool, caps and expiry have no approved text in the repository and were not written (Blocked by missing source material, `docs/contributor-provisions-status.md`). Added validator checks and fixtures. Prepared but not published: no tag, no release.

Round 13 (final master directive, owner-assigned 2026-12-05): verified live main `898edbc74087062a112dddab3d00f845bcf7e2d6` and the deployed website (DNS, HTTPS, certificate, 98 pages, desktop and mobile rendering, byte-identical `LICENSE` download, published hashes) and recorded a dated website verification record; updated every statement that said the site had no DNS or was unpublished and kept the earlier results as labeled history; recorded the security settings read from GitHub; recorded the owner's official licensing contact osh@novamail.store (delivery not tested, confidential handling still BLOCKED); prepared the exact proposed false-ownership clause in `docs/proposed-false-ownership-clause.md` for the owner's approval (not operative, `LICENSE` unchanged); added the `website-record` validator check, an optional deployed-site comparison (`NASL_ONLINE_SITE=1`) and regression fixtures. Decisions 1 and 2 stay pending. `LICENSE` is unchanged.

Round 12 (second master correction, owner-assigned 2026-12-05): the work and its evidence are described in the Round 12 entry of `CHANGELOG.md` and in `docs/self-audit-round-12.md`. The current verification record above was synchronized to the live main commit `1c1ace5d318a63761a5f31ede6b7fe9da94cf1b4` (PR #9, CI run 47490446599, workflow and job `validate`, success). Historical entries were kept. `LICENSE` is unchanged.

Round 11 (word-by-word verification pass, owner-demanded 2026-12-04): every requirement of the master correction prompt was re-verified against live main `03dbc03b2027373e9f528543aad358456a7aa4fa`. Gaps found and corrected in `docs/support-and-enforcement-framework.md`: Section 1 now states the framework applies to both licensing models while preserving their distinct operative terms; Section 2 states expressly that Nova's authority over its license documents does not make it the copyright owner of projects using them; Section 3 lists the project owner's retained responsibilities; Section 4 defines original project, fork, modified fork, derivative work, independent contribution, redistribution, original copyright and contributor copyright; the Section 5 comparison table gained the required Documentation action column and now distinguishes legally required notices from recommended additional credit; Section 6 distinguishes CONTRIBUTING.md (a process document, not a contributor agreement or assignment); Section 7 now contains the owner-side violation procedure (identify project, license and version, record and preserve material, URLs, commits and dates, compare, identify the specific condition, avoid unsupported public accusations, consider contact, obtain legal advice, decide independently) alongside Nova's handling; Section 8 states the owner chooses their own lawyer, enters that relationship and bears their own fees and decisions; Section 9 adds templates, version history, change records and publication clarification, and states explanations are not binding legal opinions; Section 10 now covers lawyer identity and authority verification, confidentiality and privacy, the method of providing approved materials, record retention, and that Nova says so when it lacks a record or cannot verify a fact; Section 11 adds the document descriptors and the checksum, commit and admissibility disclaimers; Section 12 lists the full limits (no lawsuits on behalf of adopters, no legal costs, no punishment guarantees, no automatic investigation); Section 13 states that legal rules differ by jurisdiction; Section 14 states who maintains the document, how revisions are recorded and how current and historical versions are distinguished. Examples A to E now match the prompt exactly: A original repository, B fork, C redistribution of a modified version (NASL and NSAL treated separately), D alleged removal of required notices, E false ownership claim. The current verification record above was synchronized to main `03dbc03b2027373e9f528543aad358456a7aa4fa` (PR #8, CI run 47487324518, conclusion success, job `validate`), and the round 9 record moved to the historical list. `LICENSE` is unchanged in this pass.

Round 10 (master correction, owner-assigned 2026-12-04): the current verification record above was synchronized to main `97eecad68d7691f2e8b64f708eaf2e0aa3f898f5` (PR #7, CI run 47441032213, conclusion success, job `validate`), the round 8 record moved to the historical list, and the regression-test count in the table now matches the Tests run section. New document `docs/support-and-enforcement-framework.md`: the Nova support and enforcement framework with its fourteen sections (purpose and scope, Nova's role as license maintainer, project owner ownership, forking and redistribution, attribution and copyright notices, contributions, the alleged-violation procedure, project owner legal representation, support available from Nova, the procedure for requests from project owners' lawyers, evidence and document integrity, limits of support, jurisdiction and legal review, and document versioning), the NASL/NSAL attribution comparison citing the exact license sections, worked examples A to E, and the lawyer-request procedure. The framework describes only conditions the LICENSE already contains; it creates no new obligations. The lawyer-request procedure uses the channels the repository already has (GitHub issues with the license-text and documentation templates, and the SECURITY.md direct route for sensitive matters), states what the lawyer provides and what Nova can supply from what it actually holds and publishes, and invents no contact address and promises neither representation, outcomes nor response times. The main-record validator now also rejects a CI run URL from a different repository, and a new check verifies the framework document's sections, comparison, examples, no-representation statement, lawyer-request procedure and absence of invented contact addresses. New regression fixtures cover each defect. `LICENSE` is unchanged in this pass.

Round 9 (final correction pass, owner-assigned 2026-12-04): the current verification record above was synchronized to main `9e77b4cde0303235d10859741c6dc9d4b68f790a` (PR #6, CI run 47431880374, conclusion success, job `validate`); the stale round 5 record moved to the historical list. `docs/open-issues.md` now separates A5 and A8, C1 to C14, the C15 compatibility finding, the owner-confirmed C16 decision and the C17/C18 display decisions. `docs/release-readiness.md` records the settings state as verified 2026-12-04 after the round 8 merge. The main-record validator was redesigned: it parses the current verification record and rejects missing, duplicate, malformed, internally inconsistent, stale or obsolete-format records, checks the recorded LICENSE SHA-256 against the file, checks local git existence and ancestry, and verifies the record against the public GitHub API when `NASL_ONLINE=1`. New regression fixtures cover each defect. `LICENSE` is unchanged in this pass.

Round 8: new owner decisions C17 and C18 (owner-decided 2026-12-04). LICENSE changed: the animated NOVA INC. logo display is now a mandatory condition stated in the license text, binding both adopters of the license text (Section 7 "Display of the Nova identity" paragraph and the "About this document" "Required Nova identity display" condition, C17) and everyone who uses, copies, modifies, distributes, hosts, or ships the software (Section 4 condition (e), the extended hosted/SaaS sentence, and the "Nova identity display" paragraph, C18). No markup placed in LICENSE. SHA-256 prefix before 90421eba39c31b78, after 7508ca38db2c8a32. The grant sections 2 and 3 are unchanged; purely private use carries no display duty. New tool `tools/add-nasl-logo.py` inserts the README block, appends the credits notice (new `templates/nova-identity-credits.txt`) and checks either form. Snippet, branding doc, adoption guide, redistribution guide, FAQ, comparison, trademark review, register, changelog and this report updated. Validator extended (branding condition and Section 4 duty checks, credits template check, register C17 and C18, tool check) with new fixtures.

Round 7: the animated NOVA INC. logo was added (`assets/nova-inc-logo.svg`, `docs/branding.md`, `templates/readme-license-snippet.md`, README title and `## License` section, adoption guide). LICENSE is unchanged and carries no markup. The branding check and its fixtures were added.

Round 6 (review of main 72a13ee): the repository-licensing decision has the unique ID C16 (the compatibility finding C15 in `docs/legal-review-findings.md` is unchanged) and is owner-confirmed 2026-12-04. The GitHub settings state, the trademark wording and the current verification record were synchronized. The tag ruleset is recorded as absent and the website as unverified. LICENSE is unchanged.

New decision C16 (owner-confirmed 2026-12-04): the repository other files are licensed under NASL itself; README.md and NOTICE state it. NOTICE changed for this.

LICENSE unchanged in this pass. Files changed: README.md, CHANGELOG.md, .github/CODEOWNERS, docs/adoption-guide.md, comparison.md, change-report.md, decision-register.md, faq.md, legal-review-checklist.md, legal-review-findings.md, license-analysis.md, open-issues.md, ownership-verification.md, project-governance.md, release-readiness.md, validation.md, tools/validate.sh, tools/validate_extra.py and tools/test-validate.sh. Reasons: the owner declaration, Delaware decision, survival list and gate C were out of step across the documents, and the validator did not catch it.

## LICENSE

LICENSE changed by the owner's decision. SHA-256 prefix before 7aebe7e0ee14926c, after 90421eba39c31b78. The project owner declared that Nova Inc. owns the copyright in the NASL text and decided the license questions without a lawyer. Changes, each recorded in `docs/decision-register.md` with its rationale:

- Document notice: "Copyright © 2026 Nova Inc." in place of the placeholder, stated as owner-declared and not independently verified, with no address or registration detail.
- A8: Section 2 "Direct license" paragraph.
- C1: Section 3 defines "that Work" and limits affiliate claims to those filed by You or at Your direction.
- C2: Sections 3 and 11 say only Section 3 ends patent licenses.
- C5: Section 2 "while You meet the conditions of this License".
- C7: Section 7 expressly permits the adopter statement.
- C9: Section 9 covers the Licensor, Contributors and authors of the License.
- C12: Section 5 added to the Section 11 survival list.
- Owner declaration on names (docs only, no LICENSE text change): Nova Inc. owns the copyright and the Nova and license names, including NASL. Recorded in `docs/ownership-verification.md` and `docs/trademark-review.md` as owner-declared and not independently verified. No registration or clearance is claimed, and the findings about the other NASL registrant are kept.
- Kept unchanged by decision: A5, C3, C4, C8, C10, C11, C14.
- C13: new Section 12, Governing Law and Venue (also added to the survival list). The owner chose United States law and Delaware. The owner removed the Nigeria courts forum and the Licensor additional-forum paragraph. Section 12 has exclusive Delaware courts and a sentence that mandatory law is not limited. 6 Del. C. 2708 is not relied on.

These are decisions by owner declaration. They are not legal review, not a trademark clearance, and not a claim of enforceability.

## Files changed

Round 14 (RC5 directive): see `docs/self-audit-rc5.md` for the per-file list and reasons. New files: docs/legal-review-status.md, docs/contributor-provisions-status.md, docs/release-notes-1.0-rc5.md, docs/self-audit-rc5.md. `LICENSE` is unchanged.

Round 13 (this correction pass): README.md, CHANGELOG.md, docs/adoption-guide.md, docs/change-report.md (this file), docs/documentation-map.md, docs/faq.md, docs/full-repository-audit.md, docs/open-issues.md, docs/release-readiness.md, docs/support-and-enforcement-framework.md, docs/validation.md, tools/validate.sh, tools/validate_extra.py, tools/test-validate.sh. New file: docs/proposed-false-ownership-clause.md. Reasons: the owner confirmed the website is published and asked for real verification; documents still said it had no DNS record; the owner stated the official licensing contact; and the owner asked for the proposed false-ownership clause for approval. `LICENSE` is unchanged.

Round 12 (this correction pass): .github/workflows/validate.yml, CHANGELOG.md, README.md, docs/change-report.md (this file), docs/full-repository-audit.md, docs/open-issues.md, docs/release-readiness.md, docs/support-and-enforcement-framework.md (rewritten), docs/validation.md, tools/test-validate.sh, tools/validate.sh, tools/validate_extra.py. New files: docs/documentation-map.md, docs/self-audit-round-12.md. Reasons: the owner's second master correction (confirmed Nova model, online verification in CI, documentation map, owner-decision register, audits). `LICENSE` is unchanged.

Round 11 (this verification pass): docs/support-and-enforcement-framework.md, docs/change-report.md (this file), CHANGELOG.md, tools/test-validate.sh. Reasons: the owner-demanded word-by-word verification against the master correction prompt found the framework gaps listed in the Round 11 entry above, and the current verification record was stale after the round 10 merge (round 9 values). `LICENSE` is unchanged.

Round 10 (this correction pass): README.md, CHANGELOG.md, docs/change-report.md (this file), docs/validation.md, docs/full-repository-audit.md, tools/validate.sh, tools/validate_extra.py, tools/test-validate.sh. New file: docs/support-and-enforcement-framework.md. Reasons: the owner-assigned master correction (support and enforcement framework with attribution comparison, enforcement procedure and lawyer-request procedure); the current verification record was stale (round 8 values); the regression-test count in the record disagreed with the Tests run section; and the validator did not check the framework document or the CI run URL's repository. `LICENSE` is unchanged.

Round 9 (this correction pass): CHANGELOG.md, docs/change-report.md (this file), docs/open-issues.md, docs/release-readiness.md, docs/validation.md, tools/validate.sh, tools/validate_extra.py, tools/test-validate.sh. Reasons: the current verification record was stale (round 5 values), the open-issues summary did not record C16, the release-readiness settings section named the wrong verification round, and the main-record validator passed stale records. `LICENSE` is unchanged.

Earlier rounds: LICENSE, README.md, CHANGELOG.md, docs/legal-review-findings.md, docs/open-issues.md, docs/adoption-guide.md, docs/comparison.md,
docs/full-repository-audit.md, docs/license-analysis.md,
docs/ownership-verification.md, docs/trademark-review.md,
docs/release-readiness.md, docs/validation.md, tools/validate.sh,
tools/validate_extra.py, tools/test-validate.sh. Reasons: findings
AF-12 to AF-17 in `docs/full-repository-audit.md`, plus the earlier audit
edits to FAQ, open issues, versioning, findings and checklists.

## Files created

docs/change-report.md (this file), docs/full-repository-audit.md,
docs/license-analysis.md, docs/decision-register.md, tools/validate_extra.py,
docs/support-and-enforcement-framework.md.

## Files unchanged

NOTICE, CODE_OF_CONDUCT.md, CONTRIBUTING.md, SECURITY.md,
references/*, templates/*, .github/* . Reason: read in full, no change needed. The inventory in `docs/full-repository-audit.md` gives the
reason per file.

## Tests run

See `docs/validation.md` for what each check covers. Round 15 totals (main 20690fb, the merged RC5, had 153 checks and 238 tests; a011a13 had 145 and 203), run on
the working tree on 2026-12-05: `tools/validate.sh` 153 checks, 153
passed, 0 failed. `tools/test-validate.sh` 238 of 238 passed (1 baseline,
negative fixtures each matched to a named failing check, positive fixtures,
offline and online output fixtures with fixture-backed API responses, and 1
restore test), run in sixteen shards (`SHARDS=16 SHARD=0..15`). A clean-copy run
(fresh copy of the tree without `.git`) and a live online run against the
real GitHub API (`NASL_ONLINE=1 NASL_VERIFY_TARGET=current-main` on a clone
of main) are recorded in `docs/self-audit-round-12.md`.
GitHub Actions: the run for main `1c1ace5d318a63761a5f31ede6b7fe9da94cf1b4`
(PR #9) succeeded, https://github.com/segz7448/NASL/actions/runs/47490446599.
Historical: the run for the pushed state c8116bd succeeded,
https://github.com/segz7448/NASL/actions/runs/47365495901. Two earlier
intermediate runs failed (47365354420, 47365436624) because the upload
produced three commits.

## Remaining decisions, evidence and counsel questions

- Round 12 owner decisions (`docs/open-issues.md` items 21 to 27): Decisions 1 and 2 (false-ownership prohibition, attribution scope) are still pending. Decisions 4, 5, 6, 7 and 8 are resolved (Decision 5 in Round 26).
- Confidential channel for lawyer requests: BLOCKED. The GitHub profile
  lists no email; no private channel is verified.
- Owner decisions: `docs/decision-register.md` (A5, A8, C1 to C14). All decided by owner declaration, C13 included.
- Ownership evidence: `docs/ownership-verification.md`. Nova Inc. is recorded as publicly verified on the owner's statement of 2026-12-05. Decision 5 is resolved (Round 26). The supporting documents are held by the owner and are not stored in the repository.
- Trademark clearance: `docs/trademark-review.md`. Completed, fully verified and independently publicly verified (2026-12-05).
- Website: `license.novamail.store` had no DNS on 2026-12-04 and early 2026-12-05 (historical). Verified on 2026-12-05 about 9:00 AM PST: gates G and H Passed for the draft text. Open owner follow-ups: HTTP to HTTPS redirect and a redeploy from `main`.
- Repository settings (re-read 2026-12-05): `protect-main` ruleset active (pull request, 0 approvals, `validate` check, no force push, no deletion). Tag ruleset `protect-release-tags` added on 2026-12-05 about 9:15 AM PST with the user's approval relayed by the coordinating agent (see `docs/release-readiness.md`). The website was verified on 2026-12-05 (see the website verification record in `docs/release-readiness.md`). The required-approvals recommendation is recorded in `docs/release-readiness.md` and was NOT applied.
- History: the first audit pass is three commits (1598e87, 988db45, c8116bd) instead of one, with two red CI runs. Fixing that needs a force push, which was not done.
- Sponsor and donate link: waiting for the owner's handle.
- No enforceability claim is made. The attorney review is recorded as complete (publicly verified) in `docs/legal-review-status.md`.
