# NASL 1.0 release notes

Status: **Published** on 2026-12-05. Tag `nasl-1.0` points to commit `3dfde6377e5f96e115ff3675ffb27fe78ca83518`. GitHub release "NASL 1.0": <https://github.com/segz7448/NASL/releases/tag/nasl-1.0>. Assets: `NASL-1.0.tar.gz` (SHA-256 `52cc0289293883854512537e883d5c0ebd1d34bceabbd8b249eb39337d91d9ab`) and `SHA256SUMS` (SHA-256 `77beea1779b59e7fa217249466f2ddea7120a2512c5c0705a7a35d1cffec78f0`). A fresh download matched the checksums on 2026-12-07.

Release retarget (2026-12-07): by the owner's decision of 2026-12-07 the tag `nasl-1.0` was moved from `45198fc66df538fef703787de3866a9f73d649c4` to `3dfde6377e5f96e115ff3675ffb27fe78ca83518` (current main) and the release assets were rebuilt from the new commit; the earlier commit and the earlier archive hash `48d63c0c0141e084a0d6a1da7bec943c9b2e0435b725849c1f5fd0ca3d51d5d9` are historical and superseded. The released `LICENSE` text is unchanged (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`). The tag ruleset `protect-release-tags` was disabled for the move and set back to Active.

NASL 1.0 is the Nova All-purpose Software License, Version 1.0. The RC5 documents are the candidates for this release (`release-notes-1.0-rc5.md`).

## What this release contains

- `LICENSE`: the official text of NASL 1.0. SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`. The text carries no release-candidate label and is unchanged from RC5.
- `README.md`, `CONTRIBUTING.md`, `CHANGELOG.md`, `NOTICE`, the adoption guide (`docs/adoption-guide.md`), the redistribution guide, the framework and the templates.
- The voluntary contributor pool document (`docs/contributor-pool.md`). The pool is voluntary and not part of `LICENSE`.
- Legal review: recorded as completed and legally approved (publicly verified, `docs/legal-review-status.md`). Attorney Caleb Williams (15 years of experience), law firm APEX, jurisdiction Delaware, review completed December 5, 2026.
- Trademarked; clearance completed and publicly verified. Ownership (publisher Nova Inc.): publicly verified.

## Integrity

The release archive `NASL-1.0.tar.gz` is a gzip tarball of the tracked files of the release commit, made with `git archive`. `SHA256SUMS` lists its SHA-256 digest and the digest of `LICENSE`. Integrity is checksum-only. The owner accepted publishing with checksums and no signature. No signature exists and none is claimed.

## What it is not

NASL 1.0 holds no certification or approval from any outside body. Nothing here says it is interchangeable with any other license. The contributor pool is not mandatory.

## Where to get it

The official text is `LICENSE` at the tagged commit and at https://license.novamail.store/nasl/LICENSE.txt.
