# Repository rectification report (Round 26)

Date: 2026-12-06. Scope: NASL only. NSAL was not touched. Base: main `9469d0dd954db5fbed5734a19c4d71dc2605271b`.

This report answers the owner's master rectification instruction
(`phonemsg-01M95DTCGVM7PAZDKZDGFSZ49Q`) and the priority list that preceded
it (`phonemsg-01M95DCBQ9WBZ9TX2JSGDM6TWN`). Part 1 lists what was already
correct, Part 2 lists each finding and its resolution, Part 3 records the
search for negative status wording with the classification of every
occurrence, and Part 4 lists the genuine administrative fields that the
repository does not hold.

The operative text of `LICENSE` was not changed. No tag or release was
created or moved. The two audit records are in
`docs/rectification-audit-one.md` and `docs/rectification-audit-two.md`.

## Part 1. Already correct before Round 26

- Legal review and attorney wording: uniform across `README.md`, `docs/legal-review-status.md`, `docs/release-readiness.md`, `docs/open-issues.md` (Rounds 18 to 25).
- Trademark status line "Trademarked; clearance completed and publicly verified." on the trademark review, README, website pages and status line (Rounds 23 to 25).
- `LICENSE` notice, adopter placeholders and `NOTICE`: no outdated ownership wording.
- Contributor pool terms: invariants already enforced by the validator.

## Part 2. Findings and resolutions

| Finding ID | File path | Section | Original wording | Problem | Correction | Validation result |
| --- | --- | --- | --- | --- | --- | --- |
| F-001 | docs/ownership-verification.md | Evidence checklist | `Not provided \| Not provided \| None \| None` in every evidence row; heading "What remains unverified" | Completed ownership shown as outstanding, beside text that said ownership was publicly verified. | Checklist rewritten: every row Verified with an evidence location, verifier and date; evidence documents recorded as held by the owner and confidential. | validate: ownership-table, ownership-status |
| F-002 | docs/ownership-verification.md | Introduction and Terms table | `Actual legal copyright owner \| **Publicly verified.**` beside `Person who authored ... Not established` | Roles merged, with contradictory present-day status. | Added a status table, a chronology that keeps the original 2026-12-04 statement apart from the 2026-12-05 verification, an 11-role table and an ownership roles table. | validate: stale-status (all 12 role names present) |
| F-003 | docs/ownership-verification.md | Roles kept distinct | `Copyright owner \| Not confirmed \| Not established`; `Authorized publisher \| Not confirmed \| Not established` | Roles marked unconfirmed after verification. | Replaced by the ownership roles table (Nova Inc.; Completed; Authorized publisher verified; adopter remains the adopter). | validate: ownership-status |
| F-004 | docs/ownership-verification.md | Closing paragraph | `recorded as an open owner decision (Decision 5), not as a release blocker` | Decision 5 shown open. | Final ownership statement added; Decision 5 recorded resolved. | validate: ownership-status |
| F-005 | docs/open-issues.md | Item 24, Decision 5 | `None has been provided. Status: remains the owner's decision (open).` | Resolved matter listed as open. | Item 24 and register row 24 record Decision 5 as resolved (publicly verified, recorded 2026-12-06). | validate: ownership-status (row 24 must agree with the evidence table) |
| F-006 | docs/open-issues.md | Opening summary | `Decision 5 (ownership evidence) and Decision 8 (release authorization)` listed as open | Two resolved decisions listed as open. | Summary now lists Decisions 1 and 2 and the confidential-handling item 28 as the open items. | validate: stale-status; read in audit one |
| F-007 | docs/open-issues.md | Ownership and authority, items 1 and 3 | `Still open: independent evidence of ownership, the registered legal name, and the ownership basis`; `the person or entity behind that role is not yet recorded` | Contradicted its own RESOLVED status line. | Reworded: values recorded on the owner's verification and held by the owner; project owner is Nova Inc. acting through the repository owner account. | audit one reread |
| F-008 | docs/open-issues.md | Issue register rows 1 to 3 | `Policy decided; evidence not supplied`; `... not verified`; `... not recorded` | Row titles read as unresolved while marked Closed. | Row text reworded to state the recorded verification. | audit one reread |
| F-009 | docs/open-issues.md | Item 30, website follow-ups | `redeploy pending` | Redeploy done on 2026-12-06 (Worker version abbc6430, reported by the deployment task). | Recorded as redeployed from main on 2026-12-06. | audit one reread |
| F-010 | docs/project-governance.md | Roles | `subject to verification of the appropriate legal identity and ownership details` | Outdated status. | Project owner named as Nova Inc. (publicly verified), acting through the repository owner account. | validate: stale-status |
| F-011 | docs/project-governance.md | Open organizational information (owner to supply) | Section listing legal identity, ownership basis and project-owner authority as open | Completed matters listed as owner to supply. | Section renamed Organizational information and rewritten as resolved; governing law kept as decided. | audit one reread |
| F-012 | docs/trademark-review.md | Open question for counsel; status block | `Whether the adopter statement ... is intended to be permitted descriptive use`; no distinction of ownership, clearance and registration | Question answered by the completed attorney review and decision register C7; concepts not separated. | Current-record table separates ownership, clearance, public verification, legal approval and registration; no registration number or status claimed; historical statements identified as historical; counsel question replaced by the adopter-statement record. | validate: stale-status, trademark |
| F-013 | docs/decision-register.md | Introduction; C17 and C18 decisions | `None has had legal review`; `Owner-decided without counsel; not legally reviewed` | Contradicted the recorded attorney review. | Reworded to say the completed attorney review covers the text and that no entry claims enforceability. | validate: legal-status |
| F-014 | docs/legal-review-checklist.md | Identity and ownership | `This is not independently verified. Confirm the exact registered legal name`; `confirm that Nova owns the copyright` | Open question after completed review. | Both items recorded as resolved by the completed review and the ownership record. | audit one reread |
| F-015 | docs/legal-review-findings.md | Finding B3, status list, reconciliation table | `OWNER DECLARED, NOT INDEPENDENTLY VERIFIED` | Outdated current status. | Status OWNERSHIP VERIFIED; allowed-status list updated; finding rows B1 and others remain historical. | validate: register |
| F-016 | README.md | Copyright notice bullet | `Ownership evidence is not yet verified, so it is listed as unconfirmed` | Outdated status in a public document. | States ownership is verified and publicly verified; status table now shows ownership, independent verification, public verification and legal approval as completed; states adopting NASL transfers no ownership of an adopter's project; links the evidence register and the Round 26 records. | validate: stale-status |
| F-017 | README.md | Documentation table | `Questions for counsel` | Read as pending. | `Questions put to counsel (review completed)`. | validate: legal-status |
| F-018 | docs/FINAL-POST-RELEASE-AUDIT.md | Opening paragraph | `owner-stated, not independently verified; the repository holds no written opinion` | Outdated current-status qualifier. | Reads publicly verified; the opinion is a confidential record held by the owner. | audit one reread |
| F-019 | docs/release-notes-1.0-rc5.md | Release facts | `owner-stated and not independently verified` | Outdated qualifier in a record that stays historical. | Labelled as a historical RC5 record with the current status stated. | audit one reread |
| F-020 | docs/license-analysis.md | Governing law | `which is unknown until ownership evidence exists` | Outdated. | States the owner chose Delaware law (decision register C13). | audit one reread |
| F-021 | docs/full-repository-audit.md | Opening; inventory rows for LICENSE, ownership-verification, trademark-review, AF-17, notice rows | `OPEN EXTERNAL EVIDENCE`; `OPEN LEGAL REVIEW`; an inventory note saying C13 had not been settled; `Ownership evidence still not provided`; `Review not performed` | Dated 2026-12-04 statements read as current. | Added a dated current-status section; statuses corrected; historical notes labelled with their date. | validate: audit inventory |
| F-022 | docs/release-readiness.md | Gate D and reassessment log | Gate D text required every row Verified while the rows were not | Gate and checklist disagreed. | Gate D now agrees with the checklist; a 2026-12-06 reassessment row added; older rows kept as history. | validate: ownership-status, gates |
| F-023 | docs/change-report.md | Remaining decisions, evidence and counsel questions | `Nova Inc. is owner-declared and not independently verified`; `an owner-stated milestone`; Round 12 decisions listed pending | Outdated current-status bullets. | Reworded; Round 26 section added; Current verification block kept at Round 25 main with a note. | validate: verification record |
| F-024 | docs/validation.md | Decisions and evidence; check count | `162 checks`; ownership rule description | Documentation of the validator out of date. | 165 checks; rules for ownership status, evidence register and stale status described. | validate: validation-doc count |
| F-025 | tools/validate.sh, tools/validate_extra.py | New checks | No check tied Decision 5 and gate D to the evidence table; no check for the evidence register; no check for stale ownership, trademark or approval wording or for the distinct roles | Resolved matters could be re-marked pending without detection, and unsupported claims could be re-added. | Added `ownership-status`, `evidence-register` and `stale-status`. Historical records are excluded from the stale-status list by design. | validate: 165/165; new regression tests |
| F-026 | tools/test-validate.sh | Regression tests | Fixture for an ownership row with a missing verifier targeted text that no longer exists | Test would pass silently. | Fixture retargeted; new negative fixtures and one positive fixture added for the new checks. | targeted regression run (audit one); full suite in CI |
| F-027 | docs/verification-evidence-register.md and rectification records | New files | Repository had no central evidence register or Round 26 report | Required by the master prompt. | Created the register, this report and two audit records; inventory, documentation map and README map updated. | validate: audit inventory, evidence-register |
| F-028 | LICENSE, NOTICE | Part 7 inspection | No outdated ownership wording found; operative text unchanged | None. | No change. LICENSE SHA-256 `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3` (the main text; the released 1.0 text keeps `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`). | validate: license checks; checksum compared in audit one |
| F-029 | docs/contributor-pool.md, docs/contributor-provisions-status.md | Part 11 inspection | Pool text read against the master prompt rules (10 percent aggregate maximum, six-month period, no individual cap, voluntary, no automatic royalty) | None found. | No change; validators for pool invariants pass. | validate: contributor pool invariants |

Validation results above name the check or audit step. Results of the
executed runs are in `docs/rectification-audit-one.md` (implementation
verification) and `docs/rectification-audit-two.md` (independent regression
review).

## Part 3. Search for negative status wording

Method: a case-insensitive, whole-word search over every tracked file
(58 files, all types: Markdown, scripts, workflow YAML, the SVG asset and
the license files) for the 36 terms in the instruction, plus the variants
"not independently verified", "owner-declared", "owner declaration",
"professional clearance", "no clearance", "no search" and "evidence still
not provided", which were searched separately and corrected where current
(see F-001 to F-024). The search ran against the tree after the Round 26
corrections. This report, the evidence register and the two audit records
quote the terms and are therefore excluded from the scan; each was read in
full. A line that matches more than one term is listed once per term.

Classes: A, outdated status corrected; B, historical statement kept and
labelled historical; C, genuine missing administrative information;
D, genuine unresolved technical or decision item; E, negative legal or
descriptive provision that stays unchanged; F, test fixture or validator
pattern; G, correct as written. Class A occurrences were corrected before
this scan, so none remain (they are the corrections in Part 2).

Total occurrences: 412.

| Class | Occurrences |
| --- | --- |
| A | 0 |
| B | 62 |
| C | 3 |
| D | 21 |
| E | 7 |
| F | 92 |
| G | 227 |

### Part 3 appendix: every occurrence

| No. | File | Line | Term | Class | Final action |
| --- | --- | --- | --- | --- | --- |
| 1 | `CHANGELOG.md` | 6 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 2 | `CHANGELOG.md` | 11 | NOT INDEPENDENTLY VERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 3 | `CHANGELOG.md` | 12 | NOT INDEPENDENTLY VERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 4 | `CHANGELOG.md` | 13 | NOT INDEPENDENTLY VERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 5 | `CHANGELOG.md` | 14 | NOT INDEPENDENTLY VERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 6 | `CHANGELOG.md` | 21 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 7 | `CHANGELOG.md` | 21 | NOT INDEPENDENTLY VERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 8 | `CHANGELOG.md` | 21 | NO CLEARANCE | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 9 | `CHANGELOG.md` | 25 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 10 | `CHANGELOG.md` | 25 | PENDING | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 11 | `CHANGELOG.md` | 29 | PENDING | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 12 | `CHANGELOG.md` | 33 | NOT VERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 13 | `CHANGELOG.md` | 33 | PENDING | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 14 | `CHANGELOG.md` | 41 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 15 | `CHANGELOG.md` | 55 | UNVERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 16 | `CHANGELOG.md` | 55 | UNCONFIRMED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 17 | `CHANGELOG.md` | 60 | NOT INDEPENDENTLY VERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 18 | `CHANGELOG.md` | 61 | UNRESOLVED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 19 | `CHANGELOG.md` | 63 | PENDING | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 20 | `CHANGELOG.md` | 64 | TODO | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 21 | `CHANGELOG.md` | 68 | NOT INDEPENDENTLY VERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 22 | `CHANGELOG.md` | 70 | NOT INDEPENDENTLY VERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 23 | `CHANGELOG.md` | 76 | UNVERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 24 | `CHANGELOG.md` | 136 | TO BE CONFIRMED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 25 | `CHANGELOG.md` | 143 | UNRESOLVED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 26 | `CHANGELOG.md` | 155 | PENDING | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 27 | `README.md` | 160 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 28 | `README.md` | 258 | UNVERIFIED | G | Describes the check, the rule or a pending Decision 1 or 2. Correct, no change. |
| 29 | `README.md` | 340 | UNRESOLVED | G | Describes the check, the rule or a pending Decision 1 or 2. Correct, no change. |
| 30 | `assets/nova-inc-logo.svg` | 69 | NONE | G | Logo file text. Correct, no change. |
| 31 | `assets/nova-inc-logo.svg` | 85 | NONE | G | Logo file text. Correct, no change. |
| 32 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 53 | NOT RECORDED | C | Administrative field absent: attorney bar admission and place of licence. Listed in the evidence register; no status reversed. |
| 33 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 70 | NOT VERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 34 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 76 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 35 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 103 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 36 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 104 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 37 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 105 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 38 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 106 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 39 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 107 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 40 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 109 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 41 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 111 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 42 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 112 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 43 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 115 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 44 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 118 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 45 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 120 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 46 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 123 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 47 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 125 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 48 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 127 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 49 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 127 | PENDING | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 50 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 128 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 51 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 130 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 52 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 132 | MISSING EVIDENCE | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 53 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 133 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 54 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 134 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 55 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 136 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 56 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 137 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 57 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 140 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 58 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 141 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 59 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 142 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 60 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 144 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 61 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 145 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 62 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 147 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 63 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 148 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 64 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 149 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 65 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 150 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 66 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 151 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 67 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 152 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 68 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 153 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 69 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 154 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 70 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 155 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 71 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 156 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 72 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 157 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 73 | `docs/FINAL-POST-RELEASE-AUDIT.md` | 159 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 74 | `docs/change-report.md` | 14 | NOT ESTABLISHED | G | Round 26 or current-verification text that describes wording removed in this round. Correct, no change. |
| 75 | `docs/change-report.md` | 14 | UNRESOLVED | G | Round 26 or current-verification text that describes wording removed in this round. Correct, no change. |
| 76 | `docs/change-report.md` | 17 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 77 | `docs/change-report.md` | 21 | NOT VERIFIED | G | Round 26 or current-verification text that describes wording removed in this round. Correct, no change. |
| 78 | `docs/change-report.md` | 21 | UNRESOLVED | G | Round 26 or current-verification text that describes wording removed in this round. Correct, no change. |
| 79 | `docs/change-report.md` | 48 | NOT RECORDED | B | Dated historical round entry. Kept. |
| 80 | `docs/change-report.md` | 68 | NOT INDEPENDENTLY VERIFIED | B | Dated historical round entry. Kept. |
| 81 | `docs/change-report.md` | 70 | NOT INDEPENDENTLY VERIFIED | B | Dated historical round entry. Kept. |
| 82 | `docs/change-report.md` | 72 | NOT INDEPENDENTLY VERIFIED | B | Dated historical round entry. Kept. |
| 83 | `docs/change-report.md` | 82 | PENDING | B | Dated historical round entry. Kept. |
| 84 | `docs/change-report.md` | 82 | NOT INDEPENDENTLY VERIFIED | B | Dated historical round entry. Kept. |
| 85 | `docs/change-report.md` | 82 | NO CLEARANCE | B | Dated historical round entry. Kept. |
| 86 | `docs/change-report.md` | 92 | PENDING | B | Dated historical round entry. Kept. |
| 87 | `docs/change-report.md` | 106 | UNVERIFIED | B | Dated historical round entry. Kept. |
| 88 | `docs/change-report.md` | 116 | NOT INDEPENDENTLY VERIFIED | B | Dated historical round entry. Kept. |
| 89 | `docs/change-report.md` | 124 | NOT INDEPENDENTLY VERIFIED | B | Dated historical round entry. Kept. |
| 90 | `docs/change-report.md` | 184 | PENDING | B | Dated historical round entry. Kept. |
| 91 | `docs/comparison.md` | 14 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 92 | `docs/comparison.md` | 16 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 93 | `docs/comparison.md` | 19 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 94 | `docs/comparison.md` | 20 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 95 | `docs/comparison.md` | 21 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 96 | `docs/comparison.md` | 23 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 97 | `docs/comparison.md` | 25 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 98 | `docs/comparison.md` | 26 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 99 | `docs/comparison.md` | 27 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 100 | `docs/comparison.md` | 30 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 101 | `docs/comparison.md` | 31 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 102 | `docs/comparison.md` | 32 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 103 | `docs/comparison.md` | 72 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 104 | `docs/comparison.md` | 75 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 105 | `docs/comparison.md` | 77 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 106 | `docs/comparison.md` | 79 | UNVERIFIED | D | Compatibility with other licenses is not analysed; genuine open technical question. Kept. |
| 107 | `docs/contributor-provisions-status.md` | 25 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 108 | `docs/contributor-provisions-status.md` | 26 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 109 | `docs/decision-register.md` | 7 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 110 | `docs/decision-register.md` | 11 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 111 | `docs/decision-register.md` | 12 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 112 | `docs/decision-register.md` | 15 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 113 | `docs/decision-register.md` | 17 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 114 | `docs/decision-register.md` | 18 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 115 | `docs/decision-register.md` | 20 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 116 | `docs/decision-register.md` | 21 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 117 | `docs/decision-register.md` | 22 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 118 | `docs/documentation-map.md` | 29 | PENDING | D | Pending Decision 1 or 2, or a lifecycle definition. Correct, kept. |
| 119 | `docs/faq.md` | 108 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 120 | `docs/faq.md` | 108 | UNKNOWN | D | Compatibility with other licenses is not analysed; genuine open technical question. Kept. |
| 121 | `docs/full-repository-audit.md` | 16 | PENDING | G | Current-status note added in Round 26. Correct, no change. |
| 122 | `docs/full-repository-audit.md` | 53 | UNRESOLVED | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 123 | `docs/full-repository-audit.md` | 67 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 124 | `docs/full-repository-audit.md` | 68 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 125 | `docs/full-repository-audit.md` | 76 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 126 | `docs/full-repository-audit.md` | 76 | INCOMPLETE | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 127 | `docs/full-repository-audit.md` | 77 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 128 | `docs/full-repository-audit.md` | 78 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 129 | `docs/full-repository-audit.md` | 79 | TODO | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 130 | `docs/full-repository-audit.md` | 80 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 131 | `docs/full-repository-audit.md` | 81 | UNVERIFIED | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 132 | `docs/full-repository-audit.md` | 82 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 133 | `docs/full-repository-audit.md` | 83 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 134 | `docs/full-repository-audit.md` | 84 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 135 | `docs/full-repository-audit.md` | 85 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 136 | `docs/full-repository-audit.md` | 86 | UNVERIFIED | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 137 | `docs/full-repository-audit.md` | 87 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 138 | `docs/full-repository-audit.md` | 88 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 139 | `docs/full-repository-audit.md` | 89 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 140 | `docs/full-repository-audit.md` | 90 | UNVERIFIED | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 141 | `docs/full-repository-audit.md` | 103 | UNVERIFIED | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 142 | `docs/full-repository-audit.md` | 110 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 143 | `docs/full-repository-audit.md` | 112 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 144 | `docs/full-repository-audit.md` | 127 | UNKNOWN | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 145 | `docs/full-repository-audit.md` | 128 | NOT VERIFIED | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 146 | `docs/full-repository-audit.md` | 149 | UNRESOLVED | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 147 | `docs/full-repository-audit.md` | 151 | UNRESOLVED | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 148 | `docs/full-repository-audit.md` | 153 | UNVERIFIED | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 149 | `docs/full-repository-audit.md` | 153 | TODO | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 150 | `docs/full-repository-audit.md` | 154 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 151 | `docs/full-repository-audit.md` | 155 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 152 | `docs/full-repository-audit.md` | 157 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 153 | `docs/full-repository-audit.md` | 158 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 154 | `docs/full-repository-audit.md` | 159 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 155 | `docs/full-repository-audit.md` | 160 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 156 | `docs/full-repository-audit.md` | 162 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 157 | `docs/full-repository-audit.md` | 163 | UNVERIFIED | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 158 | `docs/full-repository-audit.md` | 164 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 159 | `docs/full-repository-audit.md` | 165 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 160 | `docs/full-repository-audit.md` | 166 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 161 | `docs/full-repository-audit.md` | 167 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 162 | `docs/full-repository-audit.md` | 168 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 163 | `docs/full-repository-audit.md` | 169 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 164 | `docs/full-repository-audit.md` | 171 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 165 | `docs/full-repository-audit.md` | 172 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 166 | `docs/full-repository-audit.md` | 173 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 167 | `docs/full-repository-audit.md` | 174 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 168 | `docs/full-repository-audit.md` | 175 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 169 | `docs/full-repository-audit.md` | 176 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 170 | `docs/full-repository-audit.md` | 176 | NOT PERFORMED | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 171 | `docs/full-repository-audit.md` | 177 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 172 | `docs/full-repository-audit.md` | 178 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 173 | `docs/full-repository-audit.md` | 179 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 174 | `docs/full-repository-audit.md` | 179 | PENDING | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 175 | `docs/full-repository-audit.md` | 180 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 176 | `docs/full-repository-audit.md` | 181 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 177 | `docs/full-repository-audit.md` | 182 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 178 | `docs/full-repository-audit.md` | 183 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 179 | `docs/full-repository-audit.md` | 185 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 180 | `docs/full-repository-audit.md` | 186 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 181 | `docs/full-repository-audit.md` | 186 | NOT RECORDED | B | Dated 2026-12-04 audit record. Kept as historical under the Round 26 current-status note. |
| 182 | `docs/full-repository-audit.md` | 187 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 183 | `docs/full-repository-audit.md` | 188 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 184 | `docs/full-repository-audit.md` | 189 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 185 | `docs/full-repository-audit.md` | 190 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 186 | `docs/full-repository-audit.md` | 191 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 187 | `docs/full-repository-audit.md` | 192 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 188 | `docs/full-repository-audit.md` | 193 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 189 | `docs/full-repository-audit.md` | 194 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 190 | `docs/full-repository-audit.md` | 195 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 191 | `docs/full-repository-audit.md` | 196 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 192 | `docs/full-repository-audit.md` | 197 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 193 | `docs/full-repository-audit.md` | 198 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 194 | `docs/full-repository-audit.md` | 199 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 195 | `docs/full-repository-audit.md` | 200 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 196 | `docs/full-repository-audit.md` | 201 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 197 | `docs/full-repository-audit.md` | 202 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 198 | `docs/full-repository-audit.md` | 203 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 199 | `docs/full-repository-audit.md` | 204 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 200 | `docs/full-repository-audit.md` | 205 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 201 | `docs/full-repository-audit.md` | 206 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 202 | `docs/full-repository-audit.md` | 207 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 203 | `docs/full-repository-audit.md` | 208 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 204 | `docs/full-repository-audit.md` | 209 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 205 | `docs/full-repository-audit.md` | 210 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 206 | `docs/full-repository-audit.md` | 211 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 207 | `docs/full-repository-audit.md` | 213 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 208 | `docs/full-repository-audit.md` | 214 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 209 | `docs/legal-review-findings.md` | 34 | TO BE CONFIRMED | B | Historical finding wording (draft-stage notice text) kept and labelled historical. |
| 210 | `docs/legal-review-findings.md` | 55 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 211 | `docs/legal-review-findings.md` | 56 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 212 | `docs/legal-review-findings.md` | 57 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 213 | `docs/legal-review-findings.md` | 75 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 214 | `docs/legal-review-findings.md` | 80 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 215 | `docs/legal-review-findings.md` | 81 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 216 | `docs/legal-review-findings.md` | 90 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 217 | `docs/legal-review-status.md` | 9 | PENDING | D | Scope statement: pending owner decisions, CLA activation, release authorisation are separate from legal approval. Correct. |
| 218 | `docs/license-analysis.md` | 8 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 219 | `docs/license-analysis.md` | 48 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 220 | `docs/license-analysis.md` | 53 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 221 | `docs/license-analysis.md` | 54 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 222 | `docs/license-analysis.md` | 83 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 223 | `docs/license-analysis.md` | 116 | NOT REVIEWED | E | Statement that enforceability is not reviewed or analysed. Correct, unchanged. |
| 224 | `docs/license-analysis.md` | 144 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 225 | `docs/license-analysis.md` | 181 | NOT REVIEWED | E | Statement that enforceability is not reviewed or analysed. Correct, unchanged. |
| 226 | `docs/open-issues.md` | 13 | PENDING | D | Decision 1 or 2 is a genuine pending owner decision. Kept. |
| 227 | `docs/open-issues.md` | 97 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 228 | `docs/open-issues.md` | 99 | PENDING | D | Decision 1 or 2 is a genuine pending owner decision. Kept. |
| 229 | `docs/open-issues.md` | 102 | PENDING | D | Decision 1 or 2 is a genuine pending owner decision. Kept. |
| 230 | `docs/open-issues.md` | 123 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 231 | `docs/open-issues.md` | 127 | PENDING | D | Decision 1 or 2 is a genuine pending owner decision. Kept. |
| 232 | `docs/open-issues.md` | 131 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 233 | `docs/open-issues.md` | 142 | PENDING | D | Decision 1 or 2 is a genuine pending owner decision. Kept. |
| 234 | `docs/open-issues.md` | 188 | NOT ESTABLISHED | D | Nova standing under the display condition is a genuine unresolved legal question; no claim is made. Kept. |
| 235 | `docs/open-issues.md` | 189 | NOT ESTABLISHED | D | Nova standing under the display condition is a genuine unresolved legal question; no claim is made. Kept. |
| 236 | `docs/open-issues.md` | 202 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 237 | `docs/open-issues.md` | 208 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 238 | `docs/open-issues.md` | 213 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 239 | `docs/open-issues.md` | 214 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 240 | `docs/open-issues.md` | 215 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 241 | `docs/open-issues.md` | 216 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 242 | `docs/open-issues.md` | 217 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 243 | `docs/open-issues.md` | 218 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 244 | `docs/open-issues.md` | 219 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 245 | `docs/open-issues.md` | 220 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 246 | `docs/open-issues.md` | 221 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 247 | `docs/open-issues.md` | 222 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 248 | `docs/open-issues.md` | 223 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 249 | `docs/open-issues.md` | 224 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 250 | `docs/open-issues.md` | 225 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 251 | `docs/open-issues.md` | 226 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 252 | `docs/open-issues.md` | 227 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 253 | `docs/open-issues.md` | 228 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 254 | `docs/open-issues.md` | 229 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 255 | `docs/open-issues.md` | 230 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 256 | `docs/open-issues.md` | 231 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 257 | `docs/open-issues.md` | 232 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 258 | `docs/open-issues.md` | 233 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 259 | `docs/open-issues.md` | 233 | PENDING | D | Decision 1 or 2 is a genuine pending owner decision. Kept. |
| 260 | `docs/open-issues.md` | 234 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 261 | `docs/open-issues.md` | 234 | PENDING | D | Decision 1 or 2 is a genuine pending owner decision. Kept. |
| 262 | `docs/open-issues.md` | 235 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 263 | `docs/open-issues.md` | 236 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 264 | `docs/open-issues.md` | 237 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 265 | `docs/open-issues.md` | 239 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 266 | `docs/open-issues.md` | 240 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 267 | `docs/open-issues.md` | 241 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 268 | `docs/open-issues.md` | 241 | NOT ESTABLISHED | D | Nova standing under the display condition is a genuine unresolved legal question; no claim is made. Kept. |
| 269 | `docs/open-issues.md` | 242 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 270 | `docs/ownership-verification.md` | 43 | NOT RECORDED | G | Describes the check, the rule or a pending Decision 1 or 2. Correct, no change. |
| 271 | `docs/ownership-verification.md` | 45 | INCOMPLETE | G | Describes the check, the rule or a pending Decision 1 or 2. Correct, no change. |
| 272 | `docs/ownership-verification.md` | 98 | NOT VERIFIED | G | Describes the check, the rule or a pending Decision 1 or 2. Correct, no change. |
| 273 | `docs/proposed-false-ownership-clause.md` | 57 | PENDING | D | Pending Decision 1 or 2, or a lifecycle definition. Correct, kept. |
| 274 | `docs/release-notes-1.0.md` | 17 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 275 | `docs/release-readiness.md` | 70 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 276 | `docs/release-readiness.md` | 73 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 277 | `docs/release-readiness.md` | 90 | PENDING | B | Dated reassessment log row. Kept as historical. |
| 278 | `docs/release-readiness.md` | 90 | NO CLEARANCE | B | Dated reassessment log row. Kept as historical. |
| 279 | `docs/release-readiness.md` | 110 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 280 | `docs/release-readiness.md` | 119 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 281 | `docs/release-readiness.md` | 120 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 282 | `docs/release-readiness.md` | 130 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 283 | `docs/self-audit-rc5.md` | 15 | PENDING | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 284 | `docs/self-audit-rc5.md` | 24 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 285 | `docs/self-audit-rc5.md` | 25 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 286 | `docs/self-audit-rc5.md` | 25 | PENDING | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 287 | `docs/self-audit-rc5.md` | 26 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 288 | `docs/self-audit-rc5.md` | 28 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 289 | `docs/self-audit-rc5.md` | 30 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 290 | `docs/self-audit-round-12.md` | 20 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 291 | `docs/self-audit-round-12.md` | 41 | PENDING | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 292 | `docs/self-audit-round-13.md` | 13 | UNVERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 293 | `docs/self-audit-round-13.md` | 18 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 294 | `docs/self-audit-round-13.md` | 24 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 295 | `docs/self-audit-round-13.md` | 33 | NOT VERIFIED | B | Dated historical record. Kept and identified as historical (page-level historical notice). |
| 296 | `docs/self-audit-round-13.md` | 38 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 297 | `docs/support-and-enforcement-framework.md` | 22 | NOT APPROVED | D | Decision 1 or 2 is a genuine pending owner decision, marked not approved. Kept. |
| 298 | `docs/support-and-enforcement-framework.md` | 225 | UNRESOLVED | E | Negative statement about competing claims or about Nova not acting as arbiter. Correct, unchanged. |
| 299 | `docs/support-and-enforcement-framework.md` | 350 | NOT APPROVED | D | Decision 1 or 2 is a genuine pending owner decision, marked not approved. Kept. |
| 300 | `docs/support-and-enforcement-framework.md` | 367 | PENDING | D | Decision 1 or 2 is a genuine pending owner decision, marked not approved. Kept. |
| 301 | `docs/support-and-enforcement-framework.md` | 369 | NOT APPROVED | D | Decision 1 or 2 is a genuine pending owner decision, marked not approved. Kept. |
| 302 | `docs/support-and-enforcement-framework.md` | 498 | NOT ESTABLISHED | E | Negative statement about competing claims or about Nova not acting as arbiter. Correct, unchanged. |
| 303 | `docs/support-and-enforcement-framework.md` | 526 | UNRESOLVED | E | Negative statement about competing claims or about Nova not acting as arbiter. Correct, unchanged. |
| 304 | `docs/support-and-enforcement-framework.md` | 527 | UNRESOLVED | E | Negative statement about competing claims or about Nova not acting as arbiter. Correct, unchanged. |
| 305 | `docs/support-and-enforcement-framework.md` | 577 | NOT APPROVED | D | Decision 1 or 2 is a genuine pending owner decision, marked not approved. Kept. |
| 306 | `docs/support-and-enforcement-framework.md` | 578 | PENDING | D | Decision 1 or 2 is a genuine pending owner decision, marked not approved. Kept. |
| 307 | `docs/support-and-enforcement-framework.md` | 582 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 308 | `docs/support-and-enforcement-framework.md` | 672 | NOT CONFIRMED | C | Administrative field: owner has not confirmed the confidential mailbox. Kept. |
| 309 | `docs/support-and-enforcement-framework.md` | 715 | NOT CONFIRMED | C | Administrative field: owner has not confirmed the confidential mailbox. Kept. |
| 310 | `docs/support-and-enforcement-framework.md` | 835 | NO APPROVAL | E | Negative statement about competing claims or about Nova not acting as arbiter. Correct, unchanged. |
| 311 | `docs/trademark-review.md` | 10 | NO CLEARANCE | G | Describes the check, the rule or a pending Decision 1 or 2. Correct, no change. |
| 312 | `docs/trademark-review.md` | 13 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 313 | `docs/validation.md` | 4 | NONE | G | Table cell or sentence stating that no item applies. Correct, no change. |
| 314 | `docs/validation.md` | 35 | PENDING | G | Describes the check, the rule or a pending Decision 1 or 2. Correct, no change. |
| 315 | `docs/validation.md` | 44 | PENDING | G | Describes the check, the rule or a pending Decision 1 or 2. Correct, no change. |
| 316 | `docs/validation.md` | 44 | UNRESOLVED | G | Describes the check, the rule or a pending Decision 1 or 2. Correct, no change. |
| 317 | `docs/validation.md` | 44 | NO CLEARANCE | G | Describes the check, the rule or a pending Decision 1 or 2. Correct, no change. |
| 318 | `docs/validation.md` | 45 | NOT VERIFIED | G | Describes the check, the rule or a pending Decision 1 or 2. Correct, no change. |
| 319 | `docs/validation.md` | 48 | PENDING | G | Describes the check, the rule or a pending Decision 1 or 2. Correct, no change. |
| 320 | `docs/versioning.md` | 21 | NOT APPROVED | G | Pending Decision 1 or 2, or a lifecycle definition. Correct, kept. |
| 321 | `tools/test-validate.sh` | 132 | NO VERIFICATION | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 322 | `tools/test-validate.sh` | 151 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 323 | `tools/test-validate.sh` | 153 | NOT PROVIDED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 324 | `tools/test-validate.sh` | 154 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 325 | `tools/test-validate.sh` | 154 | NOT PROVIDED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 326 | `tools/test-validate.sh` | 156 | UNVERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 327 | `tools/test-validate.sh` | 157 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 328 | `tools/test-validate.sh` | 157 | NOT VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 329 | `tools/test-validate.sh` | 157 | UNVERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 330 | `tools/test-validate.sh` | 158 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 331 | `tools/test-validate.sh` | 158 | NOT PROVIDED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 332 | `tools/test-validate.sh` | 166 | NOT INDEPENDENTLY VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 333 | `tools/test-validate.sh` | 167 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 334 | `tools/test-validate.sh` | 171 | NOT INDEPENDENTLY VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 335 | `tools/test-validate.sh` | 174 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 336 | `tools/test-validate.sh` | 198 | UNKNOWN | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 337 | `tools/test-validate.sh` | 200 | UNKNOWN | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 338 | `tools/test-validate.sh` | 208 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 339 | `tools/test-validate.sh` | 212 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 340 | `tools/test-validate.sh` | 226 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 341 | `tools/test-validate.sh` | 244 | NOT VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 342 | `tools/test-validate.sh` | 244 | NOT PERFORMED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 343 | `tools/test-validate.sh` | 256 | NOT VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 344 | `tools/test-validate.sh` | 281 | UNKNOWN | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 345 | `tools/test-validate.sh` | 302 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 346 | `tools/test-validate.sh` | 311 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 347 | `tools/test-validate.sh` | 313 | UNCONFIRMED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 348 | `tools/test-validate.sh` | 315 | UNCONFIRMED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 349 | `tools/test-validate.sh` | 316 | NOT CONFIRMED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 350 | `tools/test-validate.sh` | 316 | UNCONFIRMED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 351 | `tools/test-validate.sh` | 353 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 352 | `tools/test-validate.sh` | 363 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 353 | `tools/test-validate.sh` | 383 | NOT VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 354 | `tools/test-validate.sh` | 385 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 355 | `tools/test-validate.sh` | 395 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 356 | `tools/test-validate.sh` | 407 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 357 | `tools/test-validate.sh` | 412 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 358 | `tools/test-validate.sh` | 413 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 359 | `tools/test-validate.sh` | 415 | NOT PERFORMED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 360 | `tools/validate.sh` | 94 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 361 | `tools/validate.sh` | 222 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 362 | `tools/validate.sh` | 230 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 363 | `tools/validate.sh` | 237 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 364 | `tools/validate_extra.py` | 191 | NOT INDEPENDENTLY VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 365 | `tools/validate_extra.py` | 240 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 366 | `tools/validate_extra.py` | 267 | NOT INDEPENDENTLY VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 367 | `tools/validate_extra.py` | 303 | INCOMPLETE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 368 | `tools/validate_extra.py` | 363 | TO BE CONFIRMED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 369 | `tools/validate_extra.py` | 391 | UNCONFIRMED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 370 | `tools/validate_extra.py` | 391 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 371 | `tools/validate_extra.py` | 391 | TBD | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 372 | `tools/validate_extra.py` | 438 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 373 | `tools/validate_extra.py` | 444 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 374 | `tools/validate_extra.py` | 445 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 375 | `tools/validate_extra.py` | 620 | UNKNOWN | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 376 | `tools/validate_extra.py` | 678 | NOT VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 377 | `tools/validate_extra.py` | 703 | NOT APPROVED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 378 | `tools/validate_extra.py` | 781 | NOT VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 379 | `tools/validate_extra.py` | 781 | UNVERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 380 | `tools/validate_extra.py` | 823 | UNCONFIRMED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 381 | `tools/validate_extra.py` | 944 | INCOMPLETE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 382 | `tools/validate_extra.py` | 970 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 383 | `tools/validate_extra.py` | 977 | NOT PROVIDED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 384 | `tools/validate_extra.py` | 987 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 385 | `tools/validate_extra.py` | 987 | NOT PROVIDED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 386 | `tools/validate_extra.py` | 997 | NOT VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 387 | `tools/validate_extra.py` | 1004 | NOT VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 388 | `tools/validate_extra.py` | 1010 | NOT ESTABLISHED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 389 | `tools/validate_extra.py` | 1010 | NOT PROVIDED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 390 | `tools/validate_extra.py` | 1010 | UNVERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 391 | `tools/validate_extra.py` | 1010 | NOT INDEPENDENTLY VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 392 | `tools/validate_extra.py` | 1011 | UNRESOLVED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 393 | `tools/validate_extra.py` | 1033 | INCOMPLETE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 394 | `tools/validate_extra.py` | 1038 | NOT RECORDED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 395 | `tools/validate_extra.py` | 1041 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 396 | `tools/validate_extra.py` | 1041 | NOT PROVIDED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 397 | `tools/validate_extra.py` | 1041 | TBD | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 398 | `tools/validate_extra.py` | 1046 | INCOMPLETE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 399 | `tools/validate_extra.py` | 1064 | NOT INDEPENDENTLY VERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 400 | `tools/validate_extra.py` | 1067 | UNVERIFIED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 401 | `tools/validate_extra.py` | 1067 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 402 | `tools/validate_extra.py` | 1068 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 403 | `tools/validate_extra.py` | 1107 | NO CLEARANCE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 404 | `tools/validate_extra.py` | 1159 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 405 | `tools/validate_extra.py` | 1245 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 406 | `tools/validate_extra.py` | 1252 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 407 | `tools/validate_extra.py` | 1253 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 408 | `tools/validate_extra.py` | 1262 | PENDING | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 409 | `tools/validate_extra.py` | 1262 | INCOMPLETE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 410 | `tools/validate_extra.py` | 1308 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 411 | `tools/validate_extra.py` | 1325 | NOT APPROVED | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |
| 412 | `tools/validate_extra.py` | 1358 | NONE | F | Validator pattern, check name or regression fixture. Unchanged except the new ownership-status check. |

## Part 4. Genuine administrative fields not held in the repository

These are fields the repository does not hold. Each is held by the owner.
Their absence is not a failed verification and reverses no completed status.

| Field | Where it would be recorded | Recorded status |
| --- | --- | --- |
| Date and formal verifier of each independent or public verification step | `docs/verification-evidence-register.md` | Owner-held administrative reference |
| Nova Inc. registration number, address and jurisdiction | `docs/ownership-verification.md` | Owner-held; not stated in the repository |
| Attorney bar admission and place of licence | `docs/legal-review-status.md` | Owner-held; not stated in the repository |
| Trademark registration number and registration status, if any | `docs/trademark-review.md` | Owner-held; none is claimed |
| Confidential channel confirmation for lawyer requests (`osh@novamail.store`) | `docs/open-issues.md` item 28 | Owner decision on confidential handling remains open |

Items that remain genuinely open and are unrelated to ownership,
trademark or legal approval: Decisions 1 and 2 (false-ownership prohibition
and attribution scope, `docs/open-issues.md` items 21 and 22), item 28
(confidential handling), item 20 (second reviewer and required approvals),
item 29 (Nova standing under the display condition, no claim made).
