# Round 27 correction report (NASL)

Date: 2026-12-06. Scope: NASL only. NSAL was not touched. Historical base of Round 27: main `ea0967f86cc3fb856b041d126477e68fe2ae375b` (PR #23, CI run 47643500306, success, read from the GitHub API). Tag `nasl-1.0` read from the remote (at the report date; superseded 2026-12-07, retargeted to `3dfde6377e5f96e115ff3675ffb27fe78ca83518`): `45198fc66df538fef703787de3866a9f73d649c4`, unchanged.

Source: the owner's master correction directive (`phonemsg-01M9617MEQ75QVTCZZCAYV5GDW`).

## Baseline facts read before editing

| Fact | Value |
| --- | --- |
| Tracked files | 62 (fresh clone, `git ls-files`) |
| Tags | `nasl-1.0` only |
| `LICENSE` on main, SHA-256 | `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3` |
| `LICENSE` at `nasl-1.0`, SHA-256 | `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94` |
| Byte difference | One sentence, the "has not been independently verified" sentence in the document copyright notice. `diff` shows no other difference. Removed in Round 25 (PR #22). |
| Release | "NASL 1.0", assets `NASL-1.0.tar.gz` (SHA-256 `48d63c0c0141e084a0d6a1da7bec943c9b2e0435b725849c1f5fd0ca3d51d5d9`) and `SHA256SUMS` (`874995a46354e66052f21c023b5254e628c637b82e84122c0d995351d3fd382b`), read from the GitHub API at the report date. Superseded 2026-12-07: rebuilt assets hash to `52cc0289293883854512537e883d5c0ebd1d34bceabbd8b249eb39337d91d9ab` and `77beea1779b59e7fa217249466f2ddea7120a2512c5c0705a7a35d1cffec78f0` |
| Validation | `tools/validate.sh` 165/165 locally on main. |
| Regression run | The Round 26 push run passed in CI (about 10 minutes). The Round 26 report's 276 count is that run's; the run log was not re-read here. |

## Findings

| ID | Result | Where |
| --- | --- | --- |
| NASL-01 | Corrected in the repository. Version identity is stated, checksums are recomputed by the validator. The choice between restoring the released text, giving `main` a new version through review and release, or keeping an unversioned working copy is an OPEN OWNER DECISION (item 31). The legal review is not extended to the removed sentence. | `docs/versioning.md`, `docs/open-issues.md`, `README.md`, `docs/release-readiness.md` |
| NASL-02 | The pull request did not edit the release body. The dated note was applied afterwards, 2026-12-06 17:53 UTC (Round 28); the original body is kept as history. | `docs/release-body-post-release-note.md` |
| NASL-03 | Corrected and verified live (2026-12-06 16:03 UTC, all endpoints 200, `LICENSE.txt` equals `main`, plain HTTP 301). The deployment identifier (Worker 412c4182) is the deploying task's report, not independently readable. | `docs/release-readiness.md` |
| NASL-04 | Corrected. NASL 1.0 is state 6. The draft and approval wording for 1.0 is gone. | `docs/versioning.md` |
| NASL-05 | Corrected. Every file is in the inventory and every occurrence of the 29 terms is in a machine-readable register with a class. The Round 26 scan excluded four files; this one excludes none from the register. | `docs/file-inventory.md`, `docs/occurrence-register.md`, `docs/occurrence-register.json` |
| NASL-06 | Corrected. | `docs/validation.md` |
| NASL-07 | Corrected. Cause: an unescaped backtick pair inside a double-quoted fixture string, which the test script's own shell ran as a command. `eval` removed. Mutations are proven applied. | `tools/test-validate.sh` |
| NASL-08 | Corrected. Gate B is not retroactively passed. | `docs/release-readiness.md` |
| Part 5 | One stale statement found and fixed (`docs/project-governance.md` said open items were listed at its end). No other current-document contradiction found by the rules and the line review. | `docs/occurrence-register.json` |

## Genuine open matters (kept open)

Decisions 1 and 2 (items 21, 22), item 20 (second reviewer and required approvals), item 28 (confidential handling), item 31 (version identity), and the administrative references held by the owner (registration details, bar admission, trademark registration, verification dates and verifier names). None is invented.

## What this round did not do

The Round 27 pull request made no tag, release, release asset, release body, ruleset or website change (the release-body note was applied afterwards, Round 28). No legal review was performed or implied.
