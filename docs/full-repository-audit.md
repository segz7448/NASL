# Full repository audit

This is the project's own audit of this repository. It is not legal
review and it claims no legal approval. Statuses used: VERIFIED,
CORRECTED, OPEN OWNER DECISION, OPEN LEGAL REVIEW, OPEN EXTERNAL
EVIDENCE, NOT APPLICABLE. Nothing is marked closed that still has an
open question.

- Starting SHA: f20e9c8ec2d1ed16f5b78bdabdef74a9acd0c877 (branch `main`, matches `origin/main`, clean tree)
- Audit date: 2026-12-04
- Method: fresh clone, every tracked file read in full, validators run before and after editing, live network checks for the website and trademark sources.
- Commit state: all audit changes are uncommitted and unpushed. No tag, release or setting was changed.

## Contents

- [Baseline before editing](#baseline-before-editing)
- [Hidden files, symlinks and execute bits](#hidden-files-symlinks-and-execute-bits)
- [Findings](#findings)
- [CI and security review](#ci-and-security-review)
- [Website check](#website-check)
- [Results after editing](#results-after-editing)
- [File inventory](#file-inventory)

## Baseline before editing

| Test | Result |
| --- | --- |
| validate.sh at f20e9c8 | 105 checks, 105 passed, 0 failed |
| test-validate.sh at f20e9c8 | 36 of 36 passed |
| GitHub Actions on f20e9c8 | success, run 47352532528 |
| Tracked files | 37, all mode 100644 |

## Hidden files, symlinks and execute bits

- Hidden paths: `.github/` only (CODEOWNERS, two issue templates, PR template, workflow). No other dotfiles; `.git` is not tracked.
- Symlinks: none.
- Execute bits: none. All 37 files are mode 100644, including `tools/validate.sh` and `tools/test-validate.sh`. The workflow and the docs call them as `bash tools/...`, so this does not break anything. The earlier web-based push cannot set the bit, so any future push method that keeps modes would be a separate choice.

## Findings

| ID | Finding | Status | Evidence | Next step |
| --- | --- | --- | --- | --- |
| AF-01 | `license.novamail.store` has no DNS record. | OPEN EXTERNAL EVIDENCE | See [Website check](#website-check). | Owner creates the record and publishes; then re-check gates G and H. |
| AF-02 | A preliminary search found third-party NASL marks (another owner, other goods). | OPEN LEGAL REVIEW | `docs/trademark-review.md`. | Professional clearance. |
| AF-03 | Validator false negatives and false positives found and corrected: the workflow check accepted commented-out or disabled steps; the invented-entity pattern covered only a few suffixes; the claim patterns missed several wordings (website live, lawyer-reviewed, name cleared); nothing rejected NSAL wording in `LICENSE`, a malformed owner placeholder, an incomplete third-party statement, a missing Section 7 or 11 statement, a decision register with gaps, an ownership row marked Verified without a verifier, a release gate passed without evidence, or an inventory that omits a file. Old tests only proved that some check failed, not which. | CORRECTED | `tools/validate.sh`, `tools/validate_extra.py`, `tools/test-validate.sh`. | None. |
| AF-04 | Shell portability: `sha256sum` and `sed -i` are GNU forms. | CORRECTED | `validate.sh` now falls back to `shasum -a 256`. `test-validate.sh` states and checks that it needs GNU sed. | None. |
| AF-05 | No file has the execute bit. | VERIFIED | Calls use `bash`. | None. |
| AF-06 | `CODEOWNERS` names one account and has a TODO. Branch protection and required reviews could not be checked: the GitHub API returned 401 without admin credentials and the rulesets endpoint returned an empty list. | OPEN EXTERNAL EVIDENCE | API responses on 2026-12-04. | Owner to check Settings, Branches and Rules. A second reviewer for `LICENSE` is recommended. Nothing was changed. |
| AF-07 | Workflow integrity. | VERIFIED | Pinned checkout, read-only token, both validators run, failures not hidden. A green run is not legal approval. | None. |
| AF-08 | `docs/comparison.md` says NASL has no published URL yet, while README links the website. | OPEN OWNER DECISION | Both read in full. | Reword when the website is verified. |
| AF-09 | `LICENSE` re-read against every finding. No defect demonstrated that justifies changing operative text, so none was changed. | VERIFIED | `LICENSE` hash before and after is identical (see results). | Open drafting questions stay in `docs/decision-register.md`. |
| AF-10 | GitHub reports the repository license as "Other", no SPDX id. | VERIFIED | GitHub API. Matches the README statement that there is no SPDX identifier. | None. |
| AF-11 | README says the company site responded when last checked. | VERIFIED | `novamail.store` resolved and answered HTTP 200 on 2026-12-04. | None. |
| AF-12 | The earlier push by web upload produced three failed intermediate CI runs before the final green run. | VERIFIED | Runs 47352169821, 47352387352, 47352491101 failed; 47352532528 succeeded. | Use one commit for a future push. |

## CI and security review

- `CODEOWNERS`: `*`, `/LICENSE` and `/docs/` map to `@segz7448`. It takes effect only if code owner review is required in branch protection. That setting was not verifiable.
- Pull request template: asks whether the PR touches legal text and where owner approval was given. Advisory.
- Issue templates: two, both present and valid.
- Workflow: runs on every push and pull request, token limited to `contents: read`, no secrets used.
- Recommendation: add a second reviewer for `LICENSE` changes, require pull request review and the `validate` check on `main`. These are owner actions. This audit changed no repository setting and does not claim any protection exists.

## Website check

On 2026-12-04 at 7:11 AM PST: a DNS lookup for `license.novamail.store` returned no record (the resolver returned status 3, name not found, with the zone's SOA from Cloudflare nameservers). `curl` could not resolve the host. The apex `novamail.store` resolved and returned HTTP 200. HTTPS, certificate, content, version and the downloadable `LICENSE` for the license subdomain could not be checked. The site is therefore unverified. The README keeps the plain link at the owner's instruction and makes no claim about it. Release gates G and H stay open.

## Results after editing

All numbers below come from commands run in this audit on 2026-12-04 against the working tree (uncommitted).

| Test | Result |
| --- | --- |
| Run of validate.sh | 119 checks, 119 passed, 0 failed (105 existing checks kept, 14 added) |
| Run of test-validate.sh | 76 of 76 passed: 1 baseline, 67 negative fixtures (each must fail on its named check), 7 positive fixtures (must be accepted), 1 restore test |
| Relative links and anchors | Covered by the validator (`all relative Markdown links and anchors resolve`) |
| Workflow YAML | Parsed with PyYAML in the validator when available |
| Export run | Both scripts run again from a copy of the tree without `.git` (see the report) |
| LICENSE text | Unchanged. SHA-256 prefix before 7aebe7e0ee14926c, after 7aebe7e0ee14926c |
| CI on the new commit | None. Nothing is committed or pushed. |

The validators check consistency and wording. They do not give legal approval and do not pass any release gate.


## File inventory

Columns: file, purpose, inspected, status, finding ID, evidence, unresolved question.

| File | Purpose | Inspected | Status | Finding | Evidence | Unresolved |
| --- | --- | --- | --- | --- | --- | --- |
| `.github/CODEOWNERS` | Review ownership of repo paths | Yes | VERIFIED | AF-06 | Lists one account (@segz7448); contains a TODO(owner) comment. Not proof of enforcement. | Second reviewer and branch protection unverified. |
| `.github/ISSUE_TEMPLATE/documentation.md` | Docs issue form | Yes | VERIFIED | none | Read in full; front matter valid. | none |
| `.github/ISSUE_TEMPLATE/license-text.md` | License text defect form | Yes | VERIFIED | none | Read in full; asks section, problem, worrying reading. | none |
| `.github/PULL_REQUEST_TEMPLATE.md` | PR checklist incl. legal-text flag | Yes | VERIFIED | AF-06 | Read in full; asks where owner approval was given for LICENSE changes. | Checklist is advisory, not enforced. |
| `.github/workflows/validate.yml` | CI: runs both validators | Yes | VERIFIED | AF-07 | Read in full. Triggers push and pull_request, contents: read, checkout pinned to a full SHA, no continue-on-error. CI green at f20e9c8. | None. |
| `CHANGELOG.md` | Version history | Yes | CORRECTED | AF-03 | Historical entries kept; audit entry added. | none |
| `CODE_OF_CONDUCT.md` | Conduct rules | Yes | VERIFIED | none | Read in full. | none |
| `CONTRIBUTING.md` | How to contribute | Yes | VERIFIED | none | Read in full; consistent with Sections 5 and 6. | none |
| `LICENSE` | Controlling license text | Yes | VERIFIED | AF-09 | Read in full; sections 1 to 11, Appendix and document notice present. Text not changed in this audit. | Owner placeholder remains (OPEN EXTERNAL EVIDENCE, see ownership-verification.md). Open drafting questions are in decision-register.md. |
| `NOTICE` | Attribution for drafting foundations | Yes | VERIFIED | none | Read in full. | Counsel to confirm attribution adequacy. |
| `README.md` | Landing page | Yes | CORRECTED | AF-01 | Examples and defect-reporting sections added. Website link kept plain at the owner's instruction. | Website unverified (gate G). |
| `SECURITY.md` | Reporting policy | Yes | VERIFIED | none | Read in full. | none |
| `docs/adoption-guide.md` | How to adopt | Yes | CORRECTED | none | Worked examples added. | none |
| `docs/comparison.md` | Lineage from MIT and Apache | Yes | VERIFIED | AF-08 | Read the table and notes. One line says NASL has no published URL yet. | Reword once the website is verified. |
| `docs/decision-register.md` | Open decisions for owner and counsel | Yes | CORRECTED | none | Created in this audit. | All ten entries need owner and counsel. |
| `docs/faq.md` | FAQ | Yes | CORRECTED | none | Binary, dependency and defect answers added. | none |
| `docs/full-repository-audit.md` | This audit | Yes | CORRECTED | none | Created in this audit. | none |
| `docs/legal-review-checklist.md` | Questions for counsel | Yes | VERIFIED | none | Read in full. | Review not performed. |
| `docs/legal-review-findings.md` | Clause findings | Yes | CORRECTED | none | Reconciliation against the current LICENSE added; no finding closed. | none |
| `docs/license-analysis.md` | Worked explanations and options | Yes | CORRECTED | none | Created in this audit. | Recommendations need owner and counsel. |
| `docs/open-issues.md` | Open issues | Yes | CORRECTED | AF-01,AF-02 | Trademark item updated; audit items added. | none |
| `docs/ownership-verification.md` | Ownership record | Yes | OPEN EXTERNAL EVIDENCE | none | Evidence checklist added; every row is open. | Needs the owner's evidence. |
| `docs/patent-policy.md` | Plain-language Section 3 | Yes | VERIFIED | none | Matches Section 3 as read in this audit. | C1 and C2 open. |
| `docs/project-governance.md` | Governance | Yes | VERIFIED | none | Read in full. | Owner identity not recorded. |
| `docs/redistribution-guide.md` | Plain-language Section 4 | Yes | VERIFIED | none | Matches Section 4. States recipients get rights from the original owners, which fits approach A in A8. | A8 open. |
| `docs/release-readiness.md` | Release checklist and gates | Yes | CORRECTED | AF-01 | Gates A to J added; DNS result recorded under gate G. | All gates open. |
| `docs/trademark-review.md` | Trademark record | Yes | OPEN LEGAL REVIEW | AF-02 | Preliminary search record added. | Official register search not performed; professional clearance needed. |
| `docs/validation.md` | What validation proves | Yes | CORRECTED | AF-03 | Check counts and coverage updated. | none |
| `docs/versioning.md` | Version lifecycle | Yes | CORRECTED | none | One unclear sentence reworded. | none |
| `references/Apache-2.0.txt` | Unchanged Apache text | Yes | VERIFIED | none | SHA-256 cfc7749b... matches SOURCES.md and the apache.org copy. | none |
| `references/MIT.txt` | Unchanged MIT text | Yes | VERIFIED | none | SHA-256 21785883... matches SOURCES.md. | none |
| `references/SOURCES.md` | Source and checksum record | Yes | VERIFIED | none | Read in full. | none |
| `templates/README.md` | Template guide | Yes | VERIFIED | none | Read in full. | none |
| `templates/header-double-dash.txt` | Header template (double-dash) | Yes | VERIFIED | none | Matches the Appendix notice (checked by validator). | none |
| `templates/header-hash.txt` | Header template (hash) | Yes | VERIFIED | none | Matches the Appendix notice (checked by validator). | none |
| `templates/header-slash-star.txt` | Header template (slash-star) | Yes | VERIFIED | none | Matches the Appendix notice (checked by validator). | none |
| `templates/header-xml.txt` | Header template (xml) | Yes | VERIFIED | none | Matches the Appendix notice (checked by validator). | none |
| `tools/test-validate.sh` | Validator regression tests | Yes | CORRECTED | AF-03,AF-04 | Rebuilt with expected-failure matching and positive fixtures. | none |
| `tools/validate.sh` | Repository validator | Yes | CORRECTED | AF-03,AF-04 | New checks added; portable SHA-256. | Consistency only. |
| `tools/validate_extra.py` | Validator helper | Yes | CORRECTED | AF-03 | Broader claim, entity and workflow checks; new subcommands. | none |
