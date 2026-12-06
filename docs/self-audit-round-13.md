# Round 13 self-audit (NASL)

Scope: NASL only. NSAL was not touched or inspected. Status words: VERIFIED, PASSED, PARTIAL, BLOCKED, FAILED, NOT STARTED, NOT APPLICABLE. Nothing here is legal review or approval.

Candidate: the round 13 change set on top of main `898edbc74087062a112dddab3d00f845bcf7e2d6`. Publication needs the owner's approval.

## Audit 1 (first pass, after implementation and testing)

Defects found while testing, each corrected and rerun:

| Finding | Evidence | Correction | Status |
| --- | --- | --- | --- |
| `docs/full-repository-audit.md` still said the website was unverified in two table cells, so the new website check failed | `validate.sh` 146 of 147, two reports | Both cells relabeled historical, current state stated | PASSED |
| Test fixtures still used the round 12 main SHA and run id | Four shards reported NOT DETECTED, WRONG OUTPUT or FALSE POSITIVE | Constants in `tools/test-validate.sh` set to `898edbc` and run 47514306699 | PASSED |
| Gate fixture changed gate G, which is now legitimately Passed | One shard reported NOT DETECTED | Fixture now raises gate E (trademark clearance) without evidence | PASSED |
| Changelog fixture renamed "Round 12", which is no longer the latest round | One shard reported NOT DETECTED | Fixture renames "Round 13" | PASSED |
| `docs/release-readiness.md` gate A still cited the old main commit and run | Found on reread | Updated to `898edbc` and run 47514306699 | PASSED |
| The tag ruleset was applied, so the record and validator that required "no tag ruleset" were wrong | Reread after the live change | Record, release-readiness, open-issues and validator now require `protect-release-tags` as active; one new fixture rejects a record that claims none | PASSED |

Changed files were reopened and compared with the directive: README, adoption guide, FAQ, framework, documentation map, open-issues, release-readiness, change report, CHANGELOG, full-repository-audit, validation.md, validator, tests, the proposed clause, this file.

Tests: `tools/validate.sh` 148 of 148 passed. `tools/test-validate.sh` 216 of 216 passed in 8 shards (earlier shards failed before the corrections above, then all 8 passed on the final tree).

Legal impact: none. `LICENSE` was not changed. Release impact: none. Gates D, E, F, I and J are not passed.

## Audit 2 (independent pass, trying to disprove completion claims)

| Attempt to disprove | Result |
| --- | --- |
| LICENSE changed | `git diff -- LICENSE` is empty. SHA-256 is `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94` |
| NSAL touched | No NSAL path in `git status` |
| Stale main SHA or run shown as current | `1c1ace5` and run 47490446599 appear only in entries labeled historical |
| Unlabeled "no DNS" or "not verified" wording | The validator website check passes. A fixture covers the stale case |
| Claim of external approval, identifier registration, legal review or Nova ownership | A search of all Markdown found only negations and checklist wording |
| Invented contact | The only address is `osh@novamail.store`, stated by the owner. Delivery not tested. Confidential handling is BLOCKED |
| Operative LICENSE clause slipped in | The clause is only in `docs/proposed-false-ownership-clause.md`, marked NOT OPERATIVE |
| Website claims not backed by a test | The website record rows cite checks run on 2026-12-05. Plain HTTP and mirror freshness are PARTIAL, not Passed |
| Tag or release created | None exists. The release archive is a prepared file, not a release |
| Tag ruleset claim | Read back from the saved ruleset page: creation, update, deletion and force-push blocking checked, bypass list empty |

Limits: the live site check ran once. The tag ruleset change was made through the GitHub web interface with the user's approval relayed by the coordinating agent. Audit 2 found no defect beyond those in Audit 1.

## Open items (not engineering)

Owner decisions 1, 2, 4, 5, 6 and 8, confidential handling of the contact, plain HTTP redirect, site redeploy from main, second reviewer, Dependabot and private vulnerability reporting settings, sponsor handle.
