# Round 27 final audit (NASL)

This audit records what was run on the Round 27 working tree before the pull request. It is a record of automated checks and live reads. It is not legal review and not independent verification.

## Base

| Item | Value |
|---|---|
| Historical base commit (Round 27) | `ea0967f86cc3fb856b041d126477e68fe2ae375b` (Round 26, PR #23) |
| Tag `nasl-1.0` | `45198fc66df538fef703787de3866a9f73d649c4`, read from the remote, not moved at the audit date (superseded 2026-12-07: retargeted to `3dfde6377e5f96e115ff3675ffb27fe78ca83518`) |
| Tracked files at base | 62 |
| Files in this tree | 69 (see `docs/file-inventory.md`, every file has a row and a treatment) |

## Checks run on the working tree

| Check | Result |
|---|---|
| `bash tools/validate.sh` | 169 checks, 169 passed, 0 failed |
| `python3 tools/occurrence-register.py --verify` | passes: generated files match the tree, 1380 occurrences, 0 unresolved |
| `bash tools/test-validate.sh`, run as 4 shards (`SHARDS=4`, `SHARD=0..3`) | each shard ended `ALL 296 VALIDATOR TESTS PASSED`; no `NOT DETECTED`, `WRONG REASON`, `FALSE POSITIVE`, `MUTATION NOT APPLIED`, `HARNESS BUG`, `command not found` or register failure in any shard log |

The shards split one numbered list of tests. Each shard runs the tests whose number matches its index, so together they run every test once. A single unsharded run was not done because it takes longer than one tool call allows.

## Harness changes verified by the run

- The shell error from line 216 (backticks inside an `eval` string) is gone. The all-zero hash fixture escapes the backticks and `eval` is not used.
- Every mutation runs through `apply_mutation`. It requires exit status 0, no "command not found" and a changed tree or fixture directory. The harness self-tests prove that a mutation that changes nothing, fails, or runs an unknown command is rejected.
- Fixtures that never applied their mutation were found by the stricter harness and corrected, not removed: the LICENSE reflow fixture (a reflow changes the pinned checksum, so it is now an expected failure), the non-ancestor commit fixture, the invented-version-number fixture (the sentence wraps across two lines), the changelog consistency fixture (retargeted to Round 27) and the new-document fixture (regenerates the inventory).

## What this audit did not verify

- The CI run for the Round 27 pull request. It is recorded in the pull request and in the final report after it runs.
- The Round 26 CI log was not re-read for its 165 and 276 counts.
- GitHub rulesets and the tag ruleset were not re-read in this run.
- The Worker deployment identifier is the deploying agent's report. Only the served bytes were checked publicly (`docs/release-readiness.md`).
- The `nasl-1.0` release body was not edited by the Round 27 pull request. The note in `docs/release-body-post-release-note.md` was applied afterwards (Round 28, 2026-12-06 17:53 UTC).
- Open owner decisions stay open: `docs/open-issues.md` items 20, 21, 22, 28 and 31.
