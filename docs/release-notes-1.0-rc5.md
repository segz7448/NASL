# NASL 1.0 RC5 release notes

Status: **Prepared but not published.** No tag, no release and no public artifact exists for RC5.

NASL 1.0 RC5 is a release candidate of the repository and its documentation. The license text itself is Version 1.0 and carries no RC label.

## What RC5 contains

- `LICENSE`: unchanged from the text on main `a011a135ad17531edb0afe28bf7f3780fbdd7a6e`. SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`. The legal provisions are preserved.
- Legal review: recorded as completed and passed, as a project milestone stated by the owner (`legal-review-status.md`). The owner names the attorney as Caleb Williams (15 years of experience) of the law firm APEX, (historical RC5 record; current status is completed and publicly verified, see `docs/legal-review-status.md`). The review document is a confidential record held by the owner and is not stored in the repository.
- External approval and identifier schemes: removed from the documents, templates, checks and tests, by owner decision. They are not a requirement and not a condition of release readiness.
- Contributor provisions: `LICENSE` is unchanged. Owner decision (2026-12-05): NASL keeps its existing license and contribution model, so contributions stay under NASL including its commercial permissions, and no noncommercial-only carve-out was applied. The owner's revised voluntary pool text (a 10% aggregate maximum, no individual monetary cap, a six-month sharing period) is recorded verbatim in `contributor-pool.md` as a separate document that overrides nothing in `LICENSE`. Eligible licensing income, the allocation method, the qualifying contribution records and the distribution rules are not defined and were not supplied. Status: Blocked by missing source material for those definitions.
- Validation: `tools/validate.sh` and `tools/test-validate.sh`, extended for the legal-review record, the identifier removal, the RC5 labels and the contributor-text guard.
- Website: https://license.novamail.store mirrors the repository. It was verified against NASL `a011a13` on 2026-12-05. RC5 pages reach the site only after the owner approves a redeploy from the merged commit.

## Artifacts

The release archive is a gzip tarball of the tracked files of the RC5 commit, made with `git archive`. Its name carries the commit id: `NASL-1.0-RC5-<commit>.tar.gz`. Its digest is written to a `SHA256SUMS` file next to it (algorithm SHA-256). A file cannot hold the digest of an archive that contains it, so the archive digest is not stored in the repository. It is reported with the archive. The canonical `LICENSE` file is also available at `https://license.novamail.store/nasl/LICENSE.txt` and is compared byte for byte with the repository file.

## What is not done

- No tag and no GitHub release. A tag ruleset (`protect-release-tags`) blocks tag creation until the owner changes it.
- Ownership evidence and trademark clearance are separate owner items in `release-readiness.md`.
- The contributor items in `contributor-provisions-status.md`.
- Website refresh for RC5 pages.
