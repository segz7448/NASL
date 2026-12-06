# Rectification audit two: independent regression review (Round 26)

Date: 2026-12-06. Scope: NASL only. This audit starts from the resulting
repository state and does not rely on the findings list of audit one. It is
recorded separately and is not legal review.

## Checks and results

| Check | Method | Result |
| --- | --- | --- |
| Repository-wide search repeated | Re-ran the case-insensitive search over all 58 tracked files from a fresh scan, then compared the occurrence classes with those recorded in the rectification report | 412 occurrences, none in class A; classes agree with the report |
| Ownership document read from beginning to end | Read `docs/ownership-verification.md` in full: status table, chronology, ownership record, 11-role table, evidence checklist (14 rows), roles table, final statement | No sentence says ownership is both confirmed and unconfirmed. The checklist, roles table and final statement agree |
| Previously identified contradictions | Searched current documents for the old wording of F-001 to F-024 | None found in current documents. Dated records keep historical wording |
| LICENSE and NOTICE re-read | Compared SHA-256 and `git diff` against main | `LICENSE` `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3` unchanged; `NOTICE` unchanged |
| Completed legal or ownership process reopened | Searched current-status documents for pending, unconfirmed and unverified wording about ownership, trademark and attorney review | None. The `stale-status` and `legal-status` checks pass |
| Historical record falsely rewritten | Compared historical files with main by `git diff --numstat` | `CHANGELOG.md` gains one new line and loses none. `docs/FINAL-POST-RELEASE-AUDIT.md` and `docs/release-notes-1.0-rc5.md` each change one sentence, which is a status qualifier now labelled with its date; self-audit records are unchanged |
| Operative terms changed unintentionally | Checked that `LICENSE` is byte-identical and that the contributor pool, patent, termination, cure, warranty, liability and governing-law validators pass | No change |
| Adopter placeholders | `placeholder` check; `[YEAR] [COPYRIGHT HOLDER]` still present and described as the adopter's | Passes |
| NASL and NSAL separation | `no-nsal` check; no NSAL file was read for edits and none changed | Passes |
| Validator run on the final tree | `bash tools/validate.sh` | 165 of 165 passed |

## Findings of this audit

None that require a correction. Two points are recorded for the owner:

1. The date on which each independent or public verification step was carried
   out, and the verifier's formal name, are not in the repository. The
   evidence register lists them as administrative references held by the
   owner. They do not reverse any completed status.
2. The full regression suite is certified by CI on the pull request, not by
   this audit.
