# Final post-release audit (NASL 1.0)

Audit date: 2026-12-05 (about 10:30 PM to 10:50 PM PST, Round 22).
Repository: https://github.com/segz7448/NASL
Scope: NASL only. NSAL was not touched or inspected, and nothing here changes its text.

This report is an engineering audit. It is not legal review, and it does not reopen the legal review. The owner states the attorney review was completed and approved on 2026-12-05 (publicly verified; the opinion itself is a confidential record held by the owner and is not stored in the repository).

## Release facts

| Item | Verified value |
| --- | --- |
| Published tag | `nasl-1.0` |
| Tag target | `45198fc66df538fef703787de3866a9f73d649c4` at the audit date (checked with `git ls-remote` after the release and again at about 10:38 PM PST: unchanged). Superseded 2026-12-07: the tag was retargeted to `3dfde6377e5f96e115ff3675ffb27fe78ca83518` by owner decision |
| Release page | https://github.com/segz7448/NASL/releases/tag/nasl-1.0 |
| Assets | `NASL-1.0.tar.gz` (171323 bytes) and `SHA256SUMS` (165 bytes) |
| Archive SHA-256 | `48d63c0c0141e084a0d6a1da7bec943c9b2e0435b725849c1f5fd0ca3d51d5d9` at the audit date (a fresh download matched the local build and `SHA256SUMS`). Superseded 2026-12-07: the rebuilt archive hashes to `52cc0289293883854512537e883d5c0ebd1d34bceabbd8b249eb39337d91d9ab` (fresh download matched) |
| LICENSE SHA-256 | `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94` at tag `nasl-1.0` and on the website (2026-12-05 records); on the main branch: `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3` after the Round 25 sentence removal (historical, 2026-12-06) and `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94` again after the owner's decision to preserve NASL 1.0 (Round 29) |
| Main audited | `476f923e900539d6def6e664612697314420bfc7` (PR #18, Round 21). Historical CI run 47614671876 on that commit: success |
| Only commit after the release | `476f923` (documentation, tests; no LICENSE change) |

The final main SHA after this audit's pull request cannot be written into this file, because a file cannot hold the hash of the commit that contains it. The merge commit and its CI run are recorded in the closeout message and in the next verification record.

## Inventory

- Tracked files: 58 (57 at main 476f923 plus this report).
- Folders holding tracked files: 8 (`.github`, `.github/ISSUE_TEMPLATE`, `.github/workflows`, `assets`, `docs`, `references`, `templates`, `tools`), plus the repository root.
- Files in the matrix below: 58.
- Files corrected in rounds 21 and 22: 20.
- Files retained as historical records: 8.

### Inspection depth

- All 58 files: stale-language search for 30 status patterns, a relative link and anchor check (no broken links), the validator, and a case-insensitive search for the forbidden certification and registry names (0 hits).
- Full reads in this round: every file edited, the workflow, the logo script, the templates, the PR and issue templates, `NOTICE`, `CONTRIBUTING.md`, `SECURITY.md`, the pool documents, `legal-review-status.md`, `open-issues.md` (decision rows), the release-readiness records.
- Files not re-read line by line in this round: the large historical and reference documents (`docs/support-and-enforcement-framework.md`, `docs/license-analysis.md`, `docs/legal-review-findings.md`, `docs/full-repository-audit.md` outside its inventory, `tools/validate_extra.py`, `tools/validate.sh`, `tools/test-validate.sh`, `references/*`, `assets/*`). They were read in full in Round 14 (all tracked files) and are covered by the validators and CI. This audit does not claim a line-by-line read of them today.

## Legal integrity (checked)

- `LICENSE` is byte-identical to the file at `nasl-1.0` (sha256 above). The tag was not moved and no asset was replaced.
- Commercial and non-commercial permissions (Section 2) and contribution licensing (Section 5) are unchanged. No payment term was added.
- Contributor pool: `docs/contributor-pool.md` is a separate voluntary document. Its boundaries are unchanged from the owner-approved text in that file (aggregate maximum, no individual cap, sharing period, voluntary, no royalty, no copyright transfer, no change to the license grant). Nothing was added to or removed from them. No definition, formula or percentage was added.
- NASL stays distinct from NSAL. The one NSAL reference (a historical comparison column) is labeled historical.
- No certification claim: `docs/release-notes-1.0.md` says NASL holds no certification from an outside body. The GitHub description and topics name no certification body.

## Outstanding owner decisions (not defects)

- Decision 1 (the proposed false-ownership clause, `docs/proposed-false-ownership-clause.md`) stays open as the owner stated.
- Decision 2 (attribution scope) stays open as the owner stated.
- Decision 5 (independent ownership evidence) stays open as the owner stated. The release was authorized without it.
- Pool definitions: eligible licensing income, contribution eligibility and size, allocation formula, establishment procedure, administration, record keeping, deductions, and the meaning of "rights holder".
- Confidential channel for lawyer requests (`osh@novamail.store` delivery not tested).
- A bar admission or place of licence for the attorney is not stated and not recorded.

## Security findings

- Workflow `validate.yml`: permissions `contents: read` and `actions: read`; `actions/checkout` pinned to a commit SHA; `persist-credentials: false`; no `pull_request_target`; no secrets except the workflow's own read-only token; no write steps. No change needed.
- Validators read repository files only and take no external input in shell commands. No injection path found in the files read this round.
- Scripts are mode 100644 and are run as `bash tools/...` by the workflow and the docs. This is documented and works. Not changed.
- Branch protection (read earlier today): `protect-main` active with the `validate` check and no force push or deletion; `protect-release-tags` active (all tags, no bypass). The tag ruleset was briefly set to Disabled by the owner-authorized release step and set back to Active the same night.
- Known limit (historical, as of the audit; superseded 2026-12-06): 0 required approvals and code-owner review off. Since 2026-12-06 `protect-main` requires 1 approval and code-owner review with a repository-admin bypass; a single maintainer still cannot approve their own pull request, so no independent approval exists yet (`docs/release-readiness.md`).

## Website verification (read-only, about 10:32 PM PST)

- `/`, `/nasl/`, `/nsal/`, `/announcements/`, `/verify.json`, `/sitemap.xml` answered 200. All 117 sitemap URLs answered 200.
- `http://license.novamail.store/nasl/` answers 301.
- `/nasl/LICENSE.txt`: 30754 bytes, sha256 `7508ca38...ef9bab94`, equal to `LICENSE` at the tag.
- `/verify.json` lists NASL commit `45198fc66df538fef703787de3866a9f73d649c4` (superseded 2026-12-07: `/verify.json` now lists `3dfde6377e5f96e115ff3675ffb27fe78ca83518`).
- The announcements page carries a release announcement for both licenses. Readiness item 16 (public announcement) is recorded as published and verified by the owner (2026-12-05): `/announcements/nasl-1-0/` answers 200.
- Finding: the `/nasl/` mirror page still shows the pre-release README (it says the tag and release do not exist). It must be rebuilt from main after this round merges. Not verified after a rebuild.
- Finding: the site does not link `NASL-1.0.tar.gz`. It is a GitHub release asset only.
- Not checked in this audit: certificate details, desktop and mobile rendering.

## Repository metadata

The repository description described the project as a draft, with a certification-body statement and "no legal review yet". It was replaced in the repository settings with: "Nova All-purpose Software License (NASL), Version 1.0. Released. Official text and release: license.novamail.store". The homepage field is https://license.novamail.store. Topics: none set. The social preview was not inspected.

## Tests

Run on a clean clone of main plus the Round 22 changes, in the workspace (Linux, bash, Python 3.10):

- `bash tools/validate.sh`: 162 checks, 162 passed, 0 failed.
- `bash tools/test-validate.sh` run as 16 shards (`SHARDS=16 SHARD=0..15`): every shard reported all 259 validator tests passed.
- Link check: no broken relative links or anchors.
- CI: run 47614671876 on `476f923` success. The run for the final merge commit is recorded in the closeout.

During this round one regression test (a release gate passed without evidence) had to be rewritten to match the new gate wording. It was fixed and rerun.

## Known limitations

- The pool definitions remain open owner decisions. The attorney review, ownership and the trademark status are recorded as publicly verified.
- Website rendering and certificate details were not re-checked in this round.
- The mirror on the website lags the repository until it is rebuilt.

## Final project status

RELEASED WITH DOCUMENTED OWNER DECISIONS STILL OPEN.

## File audit matrix

| File path | File type | Purpose | Status | Audit result | Findings | Correction | Tests |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `.github/CODEOWNERS` | Configuration | Review ownership | Current | Passed | Read; owner account only. Historical: not enforced at the audit (0 required approvals). Enforced since 2026-12-06 with an admin bypass, and the sole owner is the PR author (release-readiness) | none | `tools/validate.sh` (162 checks) and CI |
| `.github/ISSUE_TEMPLATE/documentation.md` | Markdown | Issue template | Current | Passed | Read | none | read |
| `.github/ISSUE_TEMPLATE/license-text.md` | Markdown | Issue template | Current | Passed | Read | none | read |
| `.github/PULL_REQUEST_TEMPLATE.md` | Markdown | PR checklist | Current | Passed | Scanned; no stale status | none | read |
| `.github/workflows/validate.yml` | Workflow | CI workflow (job validate) | Current | Passed | Permissions contents read and actions read; actions/checkout pinned to a commit SHA; persist-credentials false; no pull_request_target; no secrets beyond the read-only workflow token; runs validate.sh online then test-validate.sh offline | none | Historical CI run 47614671876 success on 476f923 |
| `CHANGELOG.md` | Markdown | Version history | Current top section, historical entries | Corrected | Intro said nothing on the page is an official release; entries labeled draft or not released are historical | Intro now states the release and that entries below the 1.0 section are historical; Round 21 and 22 entries added | `tools/validate.sh` (162 checks) and CI |
| `CODE_OF_CONDUCT.md` | Markdown | Conduct policy | Current | Passed | Scanned (stale-language search and link check; read in full in earlier rounds); no status wording | none | `tools/validate.sh` (162 checks) and CI |
| `CONTRIBUTING.md` | Markdown | Contribution rules | Current | Corrected | Said NASL 1.0 is a draft, not tagged or released | Now says released (tag nasl-1.0); contribution licensing text unchanged | `tools/validate.sh` (162 checks) and CI |
| `LICENSE` | Legal text | The NASL 1.0 license text (legal authority) | Current, legally operative | Passed | Byte-identical to LICENSE at tag `nasl-1.0` (sha256 7508ca38...) until 2026-12-06; on the main branch one sentence removed by owner directive (Round 25) | none | sha256 compare to tag; validate.sh LICENSE checks |
| `NOTICE` | Text | Drafting references and repository licensing notice | Current | Passed | No stale status wording | none | `tools/validate.sh` (162 checks) and CI |
| `README.md` | Markdown | Project front page and status | Current | Corrected | Stale: drafting row said complete for the current draft; adoption step said do not treat the draft as final until announced; RC5 notes labeled as prepared; 'Required before an official release' heading; pool definitions labeled Blocked; attorney review had no date; trademark row said clearance not done (owner-stated done) | Rewritten to released state (rounds 21 and 22); heading renamed Release requirements; RC5 row marked historical; definitions labeled open owner decisions; review date added as owner-stated | `tools/validate.sh` (162 checks) and CI |
| `SECURITY.md` | Markdown | Security reporting | Current | Corrected | Said the project is a draft | Removed the draft qualifier | `tools/validate.sh` (162 checks) and CI |
| `assets/nova-inc-logo.svg` | Image | Nova identity logo required by LICENSE Section 4 | Current | Passed | Referenced by the LICENSE raw URL; unchanged | none | validate.sh logo checks |
| `docs/FINAL-POST-RELEASE-AUDIT.md` | Markdown | This report | Current | New | n/a | Created in round 22 | `tools/validate.sh` (162 checks) and CI |
| `docs/adoption-guide.md` | Markdown | How to adopt NASL | Current | Corrected | Round 21 changed the status line to released; no further stale text found in round 22 | Round 21 edit | `tools/validate.sh` (162 checks) and CI |
| `docs/branding.md` | Markdown | Nova identity display guidance | Current | Passed | Scanned (stale-language search and link check; read in full in earlier rounds); no stale status | none | `tools/validate.sh` (162 checks) and CI |
| `docs/change-report.md` | Markdown | Verification record and per-round change history | Current record, historical rounds | Corrected | Record pointed at main 45198fc; tag and release counts were 0 | Record moved to main 476f923, run 47614671876, tags 1, releases 1, tracked files 57; Round 22 entry | `tools/validate.sh` (162 checks) and CI (record checked against live main) |
| `docs/comparison.md` | Markdown | Comparison with other licenses | Current | Passed | No stale status; no interchangeability claim | none | `tools/validate.sh` (162 checks) and CI |
| `docs/contributor-pool.md` | Markdown | Owner-supplied voluntary pool text, separate from LICENSE | Current (Part 1); Parts 2 and 3 historical | Corrected | Owner-approved boundaries intact (aggregate maximum, no individual cap, sharing period, voluntary, no copyright transfer). Definitions labeled Blocked | Label changed to open owner decisions; no definition invented | validate.sh pool checks |
| `docs/contributor-provisions-status.md` | Markdown | How the pool relates to LICENSE | Current | Corrected | Title said RC5; section 4 said Blocked by missing source material | Retitled; section 4 is Open owner decisions: definitions not supplied; validator needle updated | `tools/validate.sh` (162 checks) and CI |
| `docs/decision-register.md` | Markdown | Owner decisions | Current | Passed | Scanned; no stale status | none | `tools/validate.sh` (162 checks) and CI |
| `docs/documentation-map.md` | Markdown | Index of documents | Current | Corrected | RC5 notes labeled as prepared; 1.0 notes labeled prepared | Marked RC5 notes historical; added the final audit entry | `tools/validate.sh` (162 checks) and CI |
| `docs/faq.md` | Markdown | FAQ | Current | Passed | Scanned for stale-status patterns; none | none | `tools/validate.sh` (162 checks) and CI |
| `docs/full-repository-audit.md` | Markdown | First full audit (2026-12-04) and inventory | Historical, with a current inventory table | Corrected | Inventory notes for the 1.0 and RC5 notes were stale | Two inventory notes updated; new report row added | `tools/validate.sh` (162 checks) and CI (inventory equals tracked files) |
| `docs/legal-review-checklist.md` | Markdown | Pre-review checklist | Historical | Passed | Historical note present; not a pending requirement | none | `tools/validate.sh` (162 checks) and CI |
| `docs/legal-review-findings.md` | Markdown | Pre-review findings | Historical | Passed | Historical note present | none | `tools/validate.sh` (162 checks) and CI |
| `docs/legal-review-status.md` | Markdown | Legal review status (publicly verified) | Current | Corrected | No completion date or jurisdiction recorded | Added completion date 2026-12-05 and Delaware governing law and courts (publicly verified); no new review requirement | `tools/validate.sh` (162 checks) and CI |
| `docs/license-analysis.md` | Markdown | Pre-review license analysis | Historical | Passed | Historical note present | none | `tools/validate.sh` (162 checks) and CI |
| `docs/open-issues.md` | Markdown | Open owner decisions and issue table | Current | Corrected | Decision 8 said release authorization not given and Blocked; 'draft text' impact wording; confidential handling labeled Blocked | Decision 8 Resolved (owner-stated); impact wording updated; confidential handling labeled an open owner decision. Decisions 1, 2 and 5 left open as the owner stated | `tools/validate.sh` (162 checks) and CI |
| `docs/ownership-verification.md` | Markdown | Ownership evidence record | Current | Corrected | Said release stays blocked while evidence is missing | Now states the owner authorized the release and the missing evidence is open Decision 5, not a blocker | `tools/validate.sh` (162 checks) and CI |
| `docs/patent-policy.md` | Markdown | Patent policy summary | Current | Passed | No stale status | none | `tools/validate.sh` (162 checks) and CI |
| `docs/project-governance.md` | Markdown | Governance | Current | Passed | No stale status | none | `tools/validate.sh` (162 checks) and CI |
| `docs/proposed-false-ownership-clause.md` | Markdown | Proposal, not operative | Proposal | Corrected | Said 1.0 is an unreleased draft | Now states 1.0 is released and the clause would need a new version | `tools/validate.sh` (162 checks) and CI |
| `docs/redistribution-guide.md` | Markdown | Redistribution guide | Current | Passed | No stale status | none | `tools/validate.sh` (162 checks) and CI |
| `docs/release-notes-1.0-rc5.md` | Markdown | RC5 release notes | Historical | Passed | States Prepared but not published; RC5 was never published as a release | none (kept as written; README and map label it historical) | `tools/validate.sh` (162 checks) and CI |
| `docs/release-notes-1.0.md` | Markdown | NASL 1.0 release notes | Current | Corrected | Said prepared, not yet published | Status says published, tag, commit and assets (round 21) | `tools/validate.sh` (162 checks) and CI |
| `docs/release-readiness.md` | Markdown | Release gates, settings and website records | Current record, historical sections | Corrected | Website sections labeled current were about commit 898edbc and e26eeb5; gate and item states | New post-release website record at about 10:30 PM; older website sections labeled historical; gates A and I Passed; item 5 date | `tools/validate.sh` (162 checks) and CI |
| `docs/self-audit-rc5.md` | Markdown | RC5 self-audit | Historical | Passed | Historical | none | `tools/validate.sh` (162 checks) and CI |
| `docs/self-audit-round-12.md` | Markdown | Round 12 self-audit | Historical | Passed | Historical | none | `tools/validate.sh` (162 checks) and CI |
| `docs/self-audit-round-13.md` | Markdown | Round 13 self-audit | Historical | Passed | Historical | none | `tools/validate.sh` (162 checks) and CI |
| `docs/support-and-enforcement-framework.md` | Markdown | Support and enforcement framework | Current, with one historical comparison column | Corrected | Comparison table named NSAL 1.0 RC4 terms as if current | Labeled the NSAL column as a historical comparison; NSAL's published text controls; NSAL not touched | `tools/validate.sh` (162 checks) and CI |
| `docs/trademark-review.md` | Markdown | Trademark review record | Current | Passed | Trademarked; clearance completed and publicly verified | none | `tools/validate.sh` (162 checks) and CI |
| `docs/validation.md` | Markdown | What the validator proves | Current | Passed | Check count 162 matches validate.sh | none | `tools/validate.sh` (162 checks) and CI |
| `docs/versioning.md` | Markdown | Version lifecycle | Current | Corrected | Current status said owner-approved for release | States released with tag and commit | `tools/validate.sh` (162 checks) and CI |
| `references/Apache-2.0.txt` | Text | Verbatim reference text | Current reference | Passed | Checksum matches SOURCES.md | none | validate.sh reference checks |
| `references/MIT.txt` | Text | Verbatim reference text | Current reference | Passed | Checksum matches SOURCES.md | none | validate.sh reference checks |
| `references/SOURCES.md` | Markdown | Sources and checksums of the references | Current | Passed | Checksums verified | none | validate.sh reference checks |
| `templates/README.md` | Markdown | Template index | Current | Passed | Read | none | `tools/validate.sh` (162 checks) and CI |
| `templates/header-double-dash.txt` | Text | Source header template | Current | Passed | Read by validator for identity text | none | validate.sh template checks |
| `templates/header-hash.txt` | Text | Source header template | Current | Passed | same | none | validate.sh template checks |
| `templates/header-slash-star.txt` | Text | Source header template | Current | Passed | same | none | validate.sh template checks |
| `templates/header-xml.txt` | Text | Source header template | Current | Passed | same | none | validate.sh template checks |
| `templates/nova-identity-credits.txt` | Text | Credits notice template | Current | Passed | Read | none | validate.sh template checks |
| `templates/readme-license-snippet.md` | Markdown | README snippet | Current | Passed | Read | none | validate.sh template checks |
| `tools/add-nasl-logo.py` | Python script | Insert or verify the logo block | Current | Passed | Read in full; reads and writes only the named file; never edits LICENSE; no network | none | exercised in test-validate.sh |
| `tools/test-validate.sh` | Shell script | Validator regression tests | Current | Corrected | Fixtures held the old main commit and run | Fixtures moved to the new live main and run | 16 shards pass |
| `tools/validate.sh` | Shell script | Repository validator | Current | Passed | Read in earlier rounds; unchanged in this round | none | 162 checks pass |
| `tools/validate_extra.py` | Python script | Validator checks (Python) | Current | Corrected | Needle 'Blocked by missing source material' required by a check | Needle changed to 'Open owner decisions' | 162 checks pass |
