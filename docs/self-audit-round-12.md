# Round 12 self-audit (NASL)

Scope: NASL only. NSAL was not touched or inspected. Status words: VERIFIED, PASSED, PARTIAL, BLOCKED, FAILED, NOT STARTED, NOT APPLICABLE. Nothing here is legal review.

Candidate: the round 12 change set, based on main `1c1ace5d318a63761a5f31ede6b7fe9da94cf1b4`. Publication needs the owner's approval.

## Audit 1 (first pass, after implementation and testing)

Findings and corrections found while testing:

| Finding | Evidence | Correction | Status |
| --- | --- | --- | --- |
| A framework fixture did not detect a re-added "Nova notifies the alleged violator" sentence (validator regex too narrow) | Shard 1 reported NOT DETECTED | Regex in `cmd_support_framework` widened; fixture rerun | PASSED |
| A documentation-map fixture expected the wrong check name | Shard 1 reported WRONG REASON | Fixture now expects "all relative Markdown links" | PASSED |

Changed files were reopened and compared with the prompt: framework rewrite, documentation map, open-issues register (items 21 to 29), release-readiness, validator, workflow, tests, change report, CHANGELOG, README, validation.md, full-repository-audit.md. `LICENSE` sha256 is 7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94, identical to main (VERIFIED). Unchanged files (NOTICE, SECURITY.md, CONTRIBUTING.md, CODE_OF_CONDUCT.md, templates, references) were not edited; no defect recorded against them.

Tests: `tools/validate.sh` 145 of 145 passed. `tools/test-validate.sh` 203 of 203 passed in 8 shards (one shard failed twice before the two corrections above, then all 8 passed).

Legal impact: none. No license text changed. Release impact: none; gates unchanged.

## Audit 2 (independent pass, trying to disprove completion claims)

| Attempt to disprove | Result |
| --- | --- |
| Stale SHA hidden in a document | Old SHAs (c8116bd, 97eecad, 03dbc03) appear only in labeled historical entries |
| RC3 described as current | No RC3 reference in any Markdown file |
| Workflow silently offline | Workflow sets NASL_ONLINE "1" and NASL_VERIFY_TARGET ci; permissions contents read and actions read; the test step stays offline by design |
| Validator accepts a stale record | Run against a clone of the old main (record 03dbc03) with the live API: it FAILED with "recorded main commit 03dbc03 is not the current GitHub main head". The current tree passes with NASL_VERIFY_TARGET=current-main (145 of 145) |
| Invented contact | No email address in the framework or the map |
| Implied Nova legal service | Required and forbidden phrases are enforced by `cmd_support_framework` with negative fixtures |
| Accidental license change | `git diff -- LICENSE` is empty; hash matches |
| NSAL touched | No NSAL path in the diff |
| Inventory complete | 47 tracked files at base plus 2 new files; inventory check passes |
| Settings | Re-read live: ruleset `protect-main` active; no tag ruleset (historical, a tag ruleset was added in round 13). Recommendations recorded, NOT applied |

Audit 2 found no further defect beyond those in Audit 1. Limits: the online `ci` target was exercised by fixtures, and the live run covered only `current-main`. A GitHub run of the new workflow can only exist after publication (NOT STARTED).

## Open items (not engineering)

Decisions 1, 2, 4, 5, 6, 7, 8 are pending with the owner. The confidential channel is BLOCKED (no email on the GitHub profile). The sponsor handle is pending. `license.novamail.store` has no DNS (BLOCKED, gates G and H open).
