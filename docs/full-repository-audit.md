# Full repository audit

This is the project's own audit of this repository. It is not legal
review and it claims no legal approval. Statuses used: VERIFIED,
CORRECTED, OPEN OWNER DECISION, OPEN LEGAL REVIEW, OPEN EXTERNAL
EVIDENCE, NOT APPLICABLE. Nothing is marked closed that still has an
open question.

- Starting SHA: f20e9c8ec2d1ed16f5b78bdabdef74a9acd0c877 (branch `main`, matches `origin/main`, clean tree)
- Audit date: 2026-12-04
- Method: fresh clone, every tracked file read in full, validators run before and after editing, live network checks for the website and trademark sources.
- Commit state at the time of the audit (historical): the audit changes existed only in the working tree. The current state is in the section "Repository state after the audit was committed".

## Current status (updated 2026-12-06, Round 26)

The sections below are the dated record of the 2026-12-04 audit. Where they say "open" for ownership evidence, trademark clearance, legal review or owner decisions, they describe that date. Current status: ownership is recorded as publicly verified and Decision 5 is resolved (`docs/ownership-verification.md`); the trademark status is "Trademarked; clearance completed and publicly verified" (`docs/trademark-review.md`); the attorney review is recorded as complete (`docs/legal-review-status.md`). Still pending owner decisions: Decisions 1 and 2 and the confidential-handling question (`docs/open-issues.md`).

## Contents

- [Repository state after the audit was committed](#repository-state-after-the-audit-was-committed)
- [Baseline before editing](#baseline-before-editing)
- [Hidden files, symlinks and execute bits](#hidden-files-symlinks-and-execute-bits)
- [Findings](#findings)
- [CI and security review](#ci-and-security-review)
- [Website check](#website-check)
- [Directories and special material](#directories-and-special-material)
- [File history inspection](#file-history-inspection)
- [Website check detail (Part 5.2)](#website-check-detail-part-52)
- [Results after editing](#results-after-editing)
- [File inventory](#file-inventory)

## Repository state after the audit was committed

Verified on 2026-12-04 against the remote repository.

| Item | Value |
| --- | --- |
| Audit starting commit | f20e9c8ec2d1ed16f5b78bdabdef74a9acd0c877 (unchanged from the record above) |
| Audit commit | c8116bd86f2292e5660f773505ca288e8935f1f7 |
| Commits that carried the audit | 1598e87, 988db45, c8116bd (the upload was split by folder) |
| Current branch | main |
| Commit status | Committed |
| Push status | Pushed. `origin/main` and the GitHub branches API both report c8116bd86f2292e5660f773505ca288e8935f1f7 |
| CI run | 47365495901 |
| CI conclusion | success (status completed) |
| CI URL | https://github.com/segz7448/NASL/actions/runs/47365495901 |
| Run belongs to the commit | Yes. The run's head SHA is c8116bd86f2292e5660f773505ca288e8935f1f7 on branch main |
| Earlier runs | 47365354420 and 47365436624 failed on the partial states 1598e87 and 988db45 |
| LICENSE changed by the audit commits | No. `git diff f20e9c8 c8116bd -- LICENSE` is empty |
| Tag or release created | No. The tags API and the releases API both returned zero entries |
| What CI tested | `tools/validate.sh` and `tools/test-validate.sh` at that commit. It is not legal review |
| Later work | Changes made after c8116bd are described in `docs/change-report.md` and are not part of this commit |
| Unresolved | Ownership evidence, trademark clearance, owner decisions, legal review, website verification (see `docs/open-issues.md`) |

## Baseline before editing

| Test | Result |
| --- | --- |
| validate.sh at f20e9c8 | 105 checks, 105 passed, 0 failed |
| test-validate.sh at f20e9c8 | 36 of 36 passed |
| GitHub Actions on f20e9c8 | success, run 47352532528 |
| Tracked files | 37, all mode 100644 (current count after the audit commits and the compliance pass is in the inventory below) |

## Hidden files, symlinks and execute bits

- Hidden paths: `.github/` only (CODEOWNERS, two issue templates, PR template, workflow). No other dotfiles; `.git` is not tracked.
- Symlinks: none.
- Execute bits: none. All tracked files (37 at baseline, 41 now) are mode 100644, including `tools/validate.sh` and `tools/test-validate.sh`. The workflow and the docs call them as `bash tools/...`, so this does not break anything. The earlier web-based push cannot set the bit, so any future push method that keeps modes would be a separate choice.

## Findings

| ID | Finding | Status | Evidence | Next step |
| --- | --- | --- | --- | --- |
| AF-01 | `license.novamail.store` had no DNS record on 2026-12-04 (historical). | RESOLVED 2026-12-05 | Verified on 2026-12-05: DNS, HTTPS, certificate, 98 pages, byte-identical `LICENSE` download. See the website verification record in `docs/release-readiness.md`. | Owner follow-ups: HTTP to HTTPS redirect, redeploy from `main`. |
| AF-02 | A preliminary search found third-party NASL marks (another owner, other goods). | OPEN LEGAL REVIEW | `docs/trademark-review.md`. | Professional clearance. |
| AF-03 | Validator false negatives and false positives found and corrected: the workflow check accepted commented-out or disabled steps; the invented-entity pattern covered only a few suffixes; the claim patterns missed several wordings (website live, lawyer-reviewed, name cleared); nothing rejected NSAL wording in `LICENSE`, a malformed owner placeholder, an incomplete third-party statement, a missing Section 7 or 11 statement, a decision register with gaps, an ownership row marked Verified without a verifier, a release gate passed without evidence, or an inventory that omits a file. Old tests only proved that some check failed, not which. | CORRECTED | `tools/validate.sh`, `tools/validate_extra.py`, `tools/test-validate.sh`. | None. |
| AF-04 | Shell portability: `sha256sum` and `sed -i` are GNU forms. | CORRECTED | `validate.sh` now falls back to `shasum -a 256`. `test-validate.sh` states and checks that it needs GNU sed. | None. |
| AF-05 | No file has the execute bit. | VERIFIED | Calls use `bash`. | None. |
| AF-06 | `CODEOWNERS` names one account and has a TODO. Branch protection and required reviews could not be checked: the GitHub API returned 401 without admin credentials and the rulesets endpoint returned an empty list. | OPEN EXTERNAL EVIDENCE | API responses on 2026-12-04. Later the settings pages were read while signed in as the owner: no rulesets, no branch protection rule, no tag rule (see `docs/release-readiness.md`). | Owner to add protection. A second reviewer for `LICENSE` is recommended. Nothing was changed. |
| AF-07 | Workflow integrity. | VERIFIED | Pinned checkout, read-only token, both validators run, failures not hidden. A green run is not legal approval. | None. |
| AF-08 | `docs/comparison.md` says NASL has no published URL yet, while README links the website. | CORRECTED | Reworded in the compliance pass to point to `docs/release-readiness.md`, gate G. | Website itself still unverified. |
| AF-09 | `LICENSE` re-read against every finding. No defect demonstrated that justifies changing operative text, and the open questions need owner and counsel decisions, so none was changed in the audit. A later owner declaration changed `LICENSE` on purpose (see `docs/change-report.md`). | VERIFIED | `LICENSE` SHA-256 prefix 7aebe7e0ee14926c before and after (see results). | Open drafting questions stay in `docs/decision-register.md`. |
| AF-10 | GitHub reports the repository license as "Other" (historical finding). | VERIFIED | GitHub API (historical). Identifier statements were removed from the README in RC5. | None. |
| AF-11 | README says the company site responded when last checked. | VERIFIED | `novamail.store` resolved and answered HTTP 200 on 2026-12-04. | None. |
| AF-12 | The required final change report was missing from the repository. | CORRECTED | `docs/change-report.md` created and registered in the validator. | None. |
| AF-13 | Historical (2026-12-04, superseded by the 2026-12-05 verification): README and docs called the website "official" with no sign that publication is unverified (prompt Part 5.2). | CORRECTED | README, adoption guide and FAQ-adjacent text then said the address was only intended (historical wording) and pointed to gate G. Website check table added. | Owner decision: the owner earlier asked for no "not live" wording. See the change report. |
| AF-14 | README lacked quick summary, canonical-license pointer, comparison pointer and required-before-release section (Part 5.1). | CORRECTED | Sections added and checked against `LICENSE` text. | None. |
| AF-15 | Inventory lacked "needs correction" and "correct and unchanged" columns, directory, duplicate and history sections, and its file count was stale (Part 2). | CORRECTED | Columns and sections added. Validator requires 9 cells per row. | None. |
| AF-16 | Validator gaps: section order, commercial restriction wording, least-privilege workflow, reference source URLs, silent YAML skip. | CORRECTED | Five new checks, each with a negative fixture. | None. |
| AF-17 | Comparison lacked material-differences and unverified-compatibility sections (Part 5.4). Ownership checklist lacked contractor, rights and marks rows and a roles table (Part 4). Trademark record lacked category table (Part 7). | CORRECTED | Sections added. | Ownership evidence: historical note at 2026-12-04; ownership is now verified (see Current status). |
| AF-12 | The earlier push by web upload produced three failed intermediate CI runs before the final green run. | VERIFIED | Runs 47352169821, 47352387352, 47352491101 failed; 47352532528 succeeded. | Use one commit for a future push. |

## CI and security review

- `CODEOWNERS`: `*`, `/LICENSE` and `/docs/` map to `@segz7448`. It takes effect only if code owner review is required in branch protection. That setting was not verifiable.
- Pull request template: asks whether the PR touches legal text and where owner approval was given. Advisory.
- Issue templates: two, both present and valid.
- Workflow: runs on every push and pull request, token limited to `contents: read`, no secrets used.
- Recommendation: add a second reviewer for `LICENSE` changes, require pull request review and the `validate` check on `main`. These are owner actions. This audit changed no repository setting and does not claim any protection exists.

## Website check

On 2026-12-04 at 7:11 AM PST: a DNS lookup for `license.novamail.store` returned no record (the resolver returned status 3, name not found, with the zone's SOA from Cloudflare nameservers). `curl` could not resolve the host. The apex `novamail.store` resolved and returned HTTP 200. HTTPS, certificate, content, version and the downloadable `LICENSE` for the license subdomain could not be checked. The site is therefore unverified. The README keeps the plain link at the owner's instruction and makes no claim about it. Release gates G and H stay open.

Update, 2026-12-05 about 9:00 AM PST (current): the owner designated the site the official licensing website, and it was verified. DNS resolved, HTTPS answered with a valid certificate, all 98 sitemap URLs answered 200, `/nasl/LICENSE.txt` was byte-identical to `LICENSE` at `898edbc` (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`), and desktop and mobile rendering were checked. The full record is the website verification record in `docs/release-readiness.md`. The 2026-12-04 result above is historical.

## Directories and special material

- Directories: `.github/` (with `ISSUE_TEMPLATE/`), `docs/`, `references/`, `templates/`, `tools/`.
- Symlinks: none. Executables: none by mode (scripts are run with `bash`). Generated files: none tracked. Archives: none.
- Duplicated material: `references/MIT.txt` and `references/Apache-2.0.txt` are unchanged third-party reference copies, not competing licenses. The four `templates/header-*` files repeat one notice in four comment styles on purpose. No other duplicates.
- Obsolete material: none found. Earlier drafts exist only in git history.
- Working tree: clean at the start of each pass.

## File history inspection

`main` is the baseline f20e9c8 plus three commits: 1598e87, 988db45 and c8116bd, which came from the three-folder upload described in `docs/change-report.md`. The two intermediate commits had failing CI runs (47365354420 and 47365436624) because the repository was in a partial state. History was not rewritten. A single-commit history would need a force push, which has not been done and needs the owner's approval. This audit file does not hide that.

## Website check detail (Part 5.2)

| Item | Result on 2026-12-04 (historical, superseded by the 2026-12-05 record in `docs/release-readiness.md`) |
| --- | --- |
| DNS for license.novamail.store | No record (status 3, name not found) |
| HTTPS and certificate | Not checkable, no DNS |
| Content, canonical text, version | Not checkable |
| Downloadable LICENSE | Not checkable |
| Matches the repository | Unknown |
| Falsely suggests release or approval | Historical, 2026-12-04: the README labeled the address as only intended, with publication not verified. No other text in the repository described the site as published, released or approved. Since 2026-12-05 the site is designated and verified |

## Results after editing

All numbers below come from commands run in this audit on 2026-12-04 against a clean export of the tree (no `.git` directory).

| Test | Result |
| --- | --- |
| Run of validate.sh (audit commit c8116bd) | 119 checks, 119 passed, 0 failed (105 existing checks kept, 14 added). The compliance pass has its own totals in `docs/change-report.md` |
| Run of test-validate.sh (audit commit c8116bd) | 76 of 76 passed: 1 baseline, 67 negative fixtures (each must fail on its named check), 7 positive fixtures (must be accepted), 1 restore test. Compliance-pass totals: `docs/change-report.md` |
| Relative links and anchors | Covered by the validator (`all relative Markdown links and anchors resolve`) |
| Workflow YAML | Parsed with PyYAML when installed, otherwise a structural fallback runs and says so |
| Export run | Both scripts run again from a copy of the tree without `.git` (see the report) |
| LICENSE text | Unchanged. SHA-256 prefix before 7aebe7e0ee14926c, after 7aebe7e0ee14926c |
| CI at the time of the audit (historical) | CI had not run on the audit changes while they were in the working tree. The run for the later commit is recorded in "Repository state after the audit was committed" |

The validators check consistency and wording. They do not give legal approval and do not pass any release gate.


## File inventory

Columns: file, purpose, inspected, status, needs correction, correct and should remain unchanged, finding ID, evidence, unresolved question.

| File | Purpose | Inspected | Status | Needs correction? | Correct and unchanged? | Finding | Evidence | Unresolved |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `.github/CODEOWNERS` | Review ownership of repo paths | Yes | VERIFIED | No | Yes | AF-06 | Lists one account (@segz7448); contains a TODO(owner) comment. Not proof of enforcement. | Second reviewer and branch protection unverified. |
| `.github/ISSUE_TEMPLATE/documentation.md` | Docs issue form | Yes | VERIFIED | No | Yes | none | Read in full; front matter valid. | none |
| `.github/ISSUE_TEMPLATE/license-text.md` | License text defect form | Yes | VERIFIED | No | Yes | none | Read in full; asks section, problem, worrying reading. | none |
| `.github/PULL_REQUEST_TEMPLATE.md` | PR checklist incl. legal-text flag | Yes | VERIFIED | No | Yes | AF-06 | Read in full; asks where owner approval was given for LICENSE changes. | Checklist is advisory, not enforced. |
| `.github/workflows/validate.yml` | CI: runs both validators | Yes | VERIFIED | No | Yes | AF-07 | Read in full. Triggers push and pull_request, contents: read, checkout pinned to a full SHA, no continue-on-error. CI green at f20e9c8. Round 12: now sets NASL_ONLINE=1 for the validation step, adds read-only actions permission, token only via github.token. | None. |
| `CHANGELOG.md` | Version history | Yes | CORRECTED | Corrected in this audit | No, changed | AF-03 | Historical entries kept; audit entry added. Round 12 entry added; round 11 entry labelled historical. | none |
| `CODE_OF_CONDUCT.md` | Conduct rules | Yes | VERIFIED | No | Yes | none | Read in full. | none |
| `CONTRIBUTING.md` | How to contribute | Yes | VERIFIED | No | Yes | none | Read in full; consistent with Sections 5 and 6. | none |
| `LICENSE` | Controlling license text | Yes | VERIFIED | No | Yes | AF-09 | Read in full; sections 1 to 11 at the audit, Appendix and document notice present. Text not changed in the audit. Changed afterwards by owner declaration (see `docs/change-report.md`). | Ownership recorded as publicly verified (see ownership-verification.md). Decisions are in decision-register.md; C13 was decided later (Delaware, see decision-register.md). |
| `NOTICE` | Attribution for drafting foundations | Yes | VERIFIED | No | Yes | none | Read in full. | Counsel to confirm attribution adequacy. |
| `README.md` | Landing page | Yes | CORRECTED | Corrected in this audit | No, changed | AF-01 | Examples and defect-reporting sections added. Website link was labelled as intended, publication unverified (historical, compliance pass). Round 13: website designated and verified on 2026-12-05, contact recorded. Round 12: framework description corrected, documentation map linked. | Website verified 2026-12-05 (gates G and H). |
| `SECURITY.md` | Reporting policy | Yes | VERIFIED | No | Yes | none | Read in full. | none |
| `assets/nova-inc-logo.svg` | Animated NOVA INC. logo | Yes | VERIFIED | No | Yes | none | Added by the owner's request. Well-formed XML, no scripts, no external references. Render checked locally. Carries a c2pa metadata block exactly as supplied. | No trademark claim. |
| `docs/branding.md` | Logo use and adopter snippet | Yes | VERIFIED | No | Yes | none | Created for the logo. Says the logo is not license text and implies no registration, clearance or endorsement. | none |
| `templates/readme-license-snippet.md` | Adopter README snippet | Yes | VERIFIED | No | Yes | none | Created for the logo. Copyable `## License` snippet. Required by C17. | none |
| `templates/nova-identity-credits.txt` | Nova identity credits notice | Yes | VERIFIED | No | Yes | none | Added for C18. Text-form logo and statement for About or Credits screens, docs and package pages. | none |
| `docs/adoption-guide.md` | How to adopt | Yes | CORRECTED | Corrected in this audit | No, changed | none | Worked examples added. | none |
| `docs/comparison.md` | Lineage from MIT and Apache | Yes | VERIFIED | No | Yes | AF-08 | Read the table and notes. One line says NASL has no published URL yet. | Reword once the website is verified. |
| `docs/change-report.md` | Final change report | Yes | CORRECTED | Corrected in this audit | No, changed | AF-12 | Created in the compliance pass. Round 12: current verification record moved to main 1c1ace5 and run 47490446599; Workflow row added; history kept. | none |
| `docs/decision-register.md` | Open decisions for owner and counsel | Yes | CORRECTED | Corrected in this audit | No, changed | none | Created in this audit. | All ten entries need owner and counsel. |
| `docs/documentation-map.md` | Where each guide, procedure and example is | Yes | VERIFIED | No | Yes | none | New in round 12. Every link and anchor resolves (checked by the link check). | none |
| `docs/release-body-post-release-note.md` | Post-release note appended to the release body | Yes | VERIFIED | Added in Round 27, applied to the release 2026-12-06 | No, new | none | Applied 2026-12-06 17:53 UTC and read back. | none |
| `docs/round-27-correction-report.md` | Round 27 correction report | Yes | VERIFIED | Added in Round 27 | No, new | none | Findings NASL-01 to NASL-08 and what stays open. | none |
| `docs/round-27-final-audit.md` | Round 27 final audit | Yes | VERIFIED | Added in Round 27 | No, new | none | Checks run, results and what was not verified. | none |
| `docs/file-inventory.md` | File inventory (generated) | Yes | VERIFIED | Added in Round 27 | No, new | none | Generated by tools/occurrence-register.py; every file with its scan treatment. | none |
| `docs/occurrence-register.md` | Occurrence register summary (generated) | Yes | VERIFIED | Added in Round 27 | No, new | none | Generated; class counts and genuine open matters. | none |
| `docs/occurrence-register.json` | Occurrence register (machine-readable, generated) | Yes | VERIFIED | Added in Round 27 | No, new | none | Generated; every occurrence with file, line, wording, class and resolution. | none |
| `tools/occurrence-register.py` | Inventory and occurrence register tool | Yes | VERIFIED | Added in Round 27 | No, new | none | Rule-based classification; --verify runs in CI. | none |
| `docs/faq.md` | FAQ | Yes | CORRECTED | Corrected in this audit | No, changed | none | Binary, dependency and defect answers added. | none |
| `docs/full-repository-audit.md` | This audit | Yes | CORRECTED | Corrected in this audit | No, changed | none | Created in this audit. | none |
| `docs/legal-review-checklist.md` | Questions for counsel | Yes | VERIFIED | No | Yes | none | Read in full. | Review not performed at 2026-12-04 (historical); the attorney review is now recorded as complete. |
| `docs/legal-review-findings.md` | Clause findings | Yes | CORRECTED | Corrected in this audit | No, changed | none | Reconciliation against the current LICENSE added; no finding closed. | none |
| `docs/license-analysis.md` | Worked explanations and options | Yes | CORRECTED | Corrected in this audit | No, changed | none | Created in this audit. | Recommendations need owner and counsel. |
| `docs/open-issues.md` | Open issues | Yes | CORRECTED | Corrected in this audit | No, changed | AF-01,AF-02 | Trademark item updated; audit items added. Round 12: opening summary rewritten; pending Decisions 1, 2, 4 to 8 and issue register added. | none |
| `docs/ownership-verification.md` | Ownership record | Yes | CORRECTED | Corrected in Round 26 | No, changed | none | Evidence checklist added in the audit; rewritten in Round 26 with every row Verified on the owner's statement. | none |
| `docs/patent-policy.md` | Plain-language Section 3 | Yes | VERIFIED | No | Yes | none | Matches Section 3 as read in this audit. | C1 and C2 open. |
| `docs/project-governance.md` | Governance | Yes | VERIFIED | No | Yes | none | Read in full. | Owner identity: historical note at 2026-12-04; Nova Inc. is now recorded. |
| `docs/redistribution-guide.md` | Plain-language Section 4 | Yes | VERIFIED | No | Yes | none | Matches Section 4. States recipients get rights from the original owners, which fits approach A in A8. | A8 open. |
| `docs/release-readiness.md` | Release checklist and gates | Yes | CORRECTED | Corrected in this audit | No, changed | AF-01 | Gates A to J added; DNS result recorded under gate G. Round 12: gate evidence rechecked, settings state re-read, assessment history and release evidence tables added. No gate changed to Passed. | All gates open. |
| `docs/proposed-false-ownership-clause.md` | Proposed false-ownership clause for owner approval (not operative) | Yes | VERIFIED | No | Yes | none | New in round 13. States it is not operative. `LICENSE` unchanged. | none |
| `docs/legal-review-status.md` | Attorney review recorded as completed (owner-stated) | Yes | VERIFIED | No | Yes | none | New in RC5. Says what is and is not recorded. | none |
| `docs/contributor-provisions-status.md` | The owner's decision that NASL keeps its license, and the pool definitions still missing | Yes | VERIFIED | No | Yes | none | New in RC5, rewritten in round 15. Definitions: Blocked by missing source material. | none |
| `docs/contributor-pool.md` | Owner-supplied voluntary pool text (current), with the not-applied contributor terms and the superseded pool text as history, verbatim | Yes | VERIFIED | No | Yes | none | New in round 15 (named contributor-terms.md then), renamed and restructured in round 16. Text recorded exactly as supplied; separate from `LICENSE`. | none |
| `docs/FINAL-POST-RELEASE-AUDIT.md` | Final post-release audit report and file matrix | Yes | VERIFIED | No | Yes | none | New in round 22. | none |
| `docs/release-notes-1.0.md` | NASL 1.0 release notes | Yes | VERIFIED | No | Yes | none | New in round 19. Published with the release (round 21 update). | none |
| `docs/release-notes-1.0-rc5.md` | RC5 release notes | Yes | VERIFIED | No | Yes | none | New in RC5. Historical: the RC5 candidate was never published as a release; NASL 1.0 superseded it. | none |
| `docs/self-audit-rc5.md` | RC5 audit 1 and audit 2 reports | Yes | VERIFIED | No | Yes | none | New in RC5. | none |
| `docs/self-audit-round-12.md` | Round 12 audit 1 and audit 2 reports | Yes | VERIFIED | No | Yes | none | New in round 12. | none |
| `docs/verification-evidence-register.md` | Verification evidence register | Yes | VERIFIED | No | Yes | none | New in Round 26. | none |
| `docs/repository-rectification-report.md` | Round 26 rectification report | Yes | VERIFIED | No | Yes | none | New in Round 26. | none |
| `docs/rectification-audit-one.md` | Round 26 audit one, implementation verification | Yes | VERIFIED | No | Yes | none | New in Round 26. | none |
| `docs/rectification-audit-two.md` | Round 26 audit two, independent regression review | Yes | VERIFIED | No | Yes | none | New in Round 26. | none |
| `docs/self-audit-round-13.md` | Round 13 audit 1 and audit 2 reports | Yes | VERIFIED | No | Yes | none | New in round 13. | none |
| `docs/support-and-enforcement-framework.md` | Nova support and enforcement framework | Yes | CORRECTED | Corrected in round 12 | No, changed | none | New framework document from the December 4 master correction (support, attribution, enforcement, lawyer requests). Round 12: rewritten to the owner-confirmed Nova model (Sections 2, 6, 7, 9, 10, illustration, examples, Classification column). | none |
| `docs/trademark-review.md` | Trademark record | Yes | CORRECTED | Corrected in Round 26 | No, changed | AF-02 | Search record removed; status reads Trademarked; clearance completed and publicly verified; counsel question replaced by the adopter-statement record (Round 26). | none |
| `docs/validation.md` | What validation proves | Yes | CORRECTED | Corrected in this audit | No, changed | AF-03 | Check counts and coverage updated. Round 12: check count and verification, workflow and framework rows updated. | none |
| `docs/versioning.md` | Version lifecycle | Yes | CORRECTED | Corrected in this audit | No, changed | none | One unclear sentence reworded. | none |
| `references/Apache-2.0.txt` | Unchanged Apache text | Yes | VERIFIED | No | Yes | none | SHA-256 cfc7749b... matches SOURCES.md and the apache.org copy. | none |
| `references/MIT.txt` | Unchanged MIT text | Yes | VERIFIED | No | Yes | none | SHA-256 21785883... matches SOURCES.md. | none |
| `references/SOURCES.md` | Source and checksum record | Yes | VERIFIED | No | Yes | none | Read in full. | none |
| `templates/README.md` | Template guide | Yes | VERIFIED | No | Yes | none | Read in full. | none |
| `templates/header-double-dash.txt` | Header template (double-dash) | Yes | VERIFIED | No | Yes | none | Matches the Appendix notice (checked by validator). | none |
| `templates/header-hash.txt` | Header template (hash) | Yes | VERIFIED | No | Yes | none | Matches the Appendix notice (checked by validator). | none |
| `templates/header-slash-star.txt` | Header template (slash-star) | Yes | VERIFIED | No | Yes | none | Matches the Appendix notice (checked by validator). | none |
| `templates/header-xml.txt` | Header template (xml) | Yes | VERIFIED | No | Yes | none | Matches the Appendix notice (checked by validator). | none |
| `tools/test-validate.sh` | Validator regression tests | Yes | CORRECTED | Corrected in this audit | No, changed | AF-03,AF-04 | Rebuilt with expected-failure matching and positive fixtures. Round 12: online verification, framework and documentation-map fixtures added. | none |
| `tools/validate.sh` | Repository validator | Yes | CORRECTED | Corrected in this audit | No, changed | AF-03,AF-04 | New checks added; portable SHA-256. Round 12: documentation-map check added, new files required. | Consistency only. |
| `tools/validate_extra.py` | Validator helper | Yes | CORRECTED | Corrected in this audit | No, changed | AF-03 | Broader claim, entity and workflow checks; new subcommands. Round 12: main-record validator redesigned (run, workflow, job, repository, branch, staleness, target modes); framework and documentation-map checks. | none |
| `tools/add-nasl-logo.py` | Adopter README logo inserter and checker | Yes | VERIFIED | No | Yes | none | Added for C17. Inserts the required logo block under a README license heading, idempotent; `--check` verifies presence. Exercised by `tools/validate.sh`. | none |
