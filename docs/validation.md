# Validation

This document says what the automated checks in the repository prove and
what they cannot. None of it is legal approval. Passing CI is not legal
approval, and the legal review status is recorded in `docs/legal-review-status.md`, not by the checks.

## 1. What runs

- `tools/validate.sh` runs 169 checks. It calls `tools/validate_extra.py`
  for the wording checks that need more than a one-line `grep`.
- `tools/test-validate.sh` runs regression tests for the validator. For
  each deliberate defect (a negative fixture) it copies the repository to
  a temporary directory, applies the defect, and requires
  `tools/validate.sh` to fail with the check that is meant to catch it,
  so an unrelated failure cannot make a test pass. Positive fixtures are
  valid variations (a reflowed license, negated status sentences, a
  question about lawyer review, a new valid document) that must be
  accepted, which guards against false positives. It also checks that the untouched copy passes and that restoring
  correct content passes again. The real working tree is never changed.
- The GitHub Actions workflow `.github/workflows/validate.yml` runs both
  on every push and pull request.

## 2. What the checks cover

| Area | Checks |
| --- | --- |
| Required files | Every required document, template, workflow, and tool exists and is non-empty. |
| License identity | Official name, Version 1.0, 12 numbered sections with expected titles, the adoption appendix. |
| Licensor, owner, contributions | Section 1 defines "Copyright Owner" and keeps Licensor and Contributor roles separate from ownership. Sections 2, 5, and 6 contain the specific limiting statements (rights owned or authorized, no assumption that every submitter owns, no assignment unless a signed writing says so, authorized Licensor acquires no ownership). The older defective sentences are absent. |
| Document copyright | The notice naming Nova Inc., "All rights reserved", the protection statement, the verbatim reproduction permission, the no-alteration statement, and the statement that reproduction permission is not permission to modify licensed software. |
| Ownership handling | The owner is exactly Nova Inc. and is described as publicly verified in every status document; no invented address, registration number or entity detail. The validator checks that the documents agree with each other. It performs no ownership, legal or independent verification itself, and it neither proves nor disproves that an independent verification took place: that verification is recorded as completed in `docs/verification-evidence-register.md` (VER-002) and `docs/ownership-verification.md`. |
| One license | No dual-license wording, no competing root license, no NASL wording inside the reference files. |
| References | SHA-256 checksums match `references/SOURCES.md`; reference files have the canonical identity and source URLs. The texts were also compared by hand with their published sources (see section 4). |
| Versions and status | NASL version is 1.0 everywhere; the changelog names it; no unsupported claim of enforceability, trademark clearance, universal compatibility, official release, or a live website. |
| Legal review record | `docs/legal-review-status.md` records the attorney review as completed, publicly verified, names the attorney exactly as the owner supplied (Caleb Williams, law firm APEX, publicly verified), invents no date, address or opinion and claims no review by the checks; no current-status document calls it pending. |
| Identifiers removed | The external approval body and identifier scheme removed by owner decision are named nowhere in the repository: no file, path, history record, test or fixture contains them. The check builds its patterns from fragments so it does not name them either. |
| RC5 labels | README, changelog, readiness, versioning and release notes name RC5; `LICENSE` carries no RC label; nothing calls RC5 published, final or stable. |
| Contributor guard | No income-sharing or noncommercial contributor text appears outside the status record; the gap is recorded. |
| Contributor pool invariants | The owner-supplied pool text keeps its structure (Part 1 current, Parts 2 and 3 marked not in effect, separate from `LICENSE`) and its terms: the ten percent absolute aggregate maximum that never scales with the number of contributors, contributions or project size, no separate individual monetary cap, the exact six-month period, voluntary participation at the Licensor's or rights holder's sole discretion, no automatic royalty, guaranteed payment, recurring obligation or ownership interest, and no amendment of `LICENSE`. `LICENSE` carries no noncommercial wording. |
| Links | Every relative Markdown link and anchor resolves; the README links to every required document. |
| Templates | The four header templates match the Appendix notice. |
| Branding | The logo is a valid animated SVG with no scripts or external references; the README carries it under the title and under `## License`; `LICENSE` states the mandatory display condition (C17) and the Section 4 display duty (C18) with the raw URL and carries no markup; `NOTICE` and `references/` carry no logo at all; the snippet, the credits template and the adoption guide present the display as required and non-removable; no document implies a trademark registration; `tools/add-nasl-logo.py --check` confirms this README carries the block. |
| Workflow | Triggers on push and pull request, read-only permissions (contents and actions, no write), runs the validator with `NASL_ONLINE=1` and the regression tests, uses only the workflow's read-only token (never a secret), uses a maintained (Node 24) checkout pinned to a full commit SHA, and hides no failures. |
| Decisions and evidence | The decision register has one complete row for each decision, the register and findings survival lists match `LICENSE`, no document calls a decided item pending, and documents agree with the section count. No finding is marked closed. The ownership evidence table has its columns and no row is Verified without a verifier, an evidence location and a date. Decision 5 in `docs/open-issues.md` and gate D must agree with the table: both may read Resolved or Passed only when every row is Verified, and an all-Verified table may not sit beside unresolved wording or an Open Decision 5. The verification evidence register has its columns, one dated, completed row per verification with an evidence reference, and cites only existing files. Current-status documents carry no outdated ownership, trademark or approval wording, keep the eleven ownership roles distinct, and state no registration number. Release gates A to J are present and each is Open or Passed with named evidence. Gate C must agree with the register: Passed when every entry is decided. The trademark review records Trademarked; clearance completed and publicly verified, carries no search record, and claims no clearance evidence. |
| Verification record | The current verification record in `docs/change-report.md` is unique, well formed and internally consistent: the verified main commit, the CI run and the CI commit agree, the run is marked successful, the recorded LICENSE SHA-256 matches the file, historical records are labelled and kept separate, the changelog and this report record the same latest round, and the recorded commit exists in local git history as an ancestor of HEAD. With `NASL_ONLINE=1` the record is also verified against live GitHub data: the run must belong to this repository, to the recorded commit and to `main`; the workflow must be `validate` and the job `validate` must have succeeded; the recorded commit must be on live main's history and not stale (target `ci`: main equals the recorded commit, or is exactly one commit ahead and that commit is the one under test; target `current-main`: main equals the recorded commit; target `candidate:<sha>`: the recorded commit is the named release candidate). An online request that cannot reach GitHub, hits a rate limit or a permission failure, or gets malformed data fails; it never falls back to offline. Without `NASL_ONLINE=1` only offline consistency is checked, and the check prints that live GitHub state was NOT verified. Duplicate or conflicting rows, a missing section, a missing Workflow row and a record from another repository are rejected. |
| Inventory | `docs/full-repository-audit.md` lists exactly the files in the repository, each with a valid status, and states the starting SHA and audit date. |
| NSAL and placeholders | `LICENSE` has no NSAL or source-available wording. The adopter placeholder appears exactly twice in `LICENSE`. The owner placeholder no longer appears there; only historical records may quote it. |
| Support framework | The support and enforcement framework document has all fourteen required sections, the NASL/NSAL attribution comparison citing the license sections, the five worked examples, the ownership illustration, the support request template, the Classification column, the labels that separate license conditions from guidance, the pending owner decisions, no promise that Nova investigates, contacts alleged violators or enforces for adopters, the statement that Nova does not provide legal representation, the practical lawyer-request procedure through the repository's issue templates and the SECURITY.md route, and no invented contact address. |
| Documentation map | `docs/documentation-map.md` lists every required guide, procedure and example, the README links it, and its links and anchors resolve. |
| Website record | `docs/release-readiness.md` has a dated website verification record with the real `LICENSE` SHA-256, a full main commit, every required row with an allowed status, and no document presents the old no-DNS state as current. With `NASL_ONLINE_SITE=1` it also downloads the deployed license and compares it byte for byte. That online step is not part of the default CI run, so a license amendment can merge before the site copy is updated. Run it before a release. |
| Documentation | This file states the real number of checks. |

## 3. What the checks cannot prove

- Legal correctness, enforceability in any jurisdiction, or adequacy of
  any clause.
- That a sentence means what the project intends. The checks match
  wording and structure. A clause can contain the expected words and
  still be wrong in legal effect.
- That Nova owns the copyright in the NASL text, or what Nova's exact
  registered legal name is.
- That trademarks are clear.
- That a CI run reflects legal approval. It does not.

Matters that need manual review are tracked in
`docs/legal-review-findings.md`, `docs/legal-review-checklist.md`, and
`docs/open-issues.md`.

## 4. Manual and external checks

- MIT and Apache 2.0 reference texts were compared with the canonical
  sources: the Apache text matched apache.org byte for byte (same
  SHA-256); the MIT text matches the text published at the URL in
  `references/SOURCES.md`, differing only in typographic quote characters.
- The website `https://license.novamail.store` is the official licensing
  website designated by the owner on 2026-12-05. The default validator run
  does not test the network. A manual check on 2026-12-05 verified DNS, HTTPS,
  the certificate, the pages and a byte-identical `LICENSE` download (record
  in `docs/release-readiness.md`, gates G and H). Historical: a check on
  2026-12-04 found no DNS record. `NASL_ONLINE_SITE=1 bash tools/validate.sh`
  repeats the download comparison.
- The workflow's checkout action was verified against the action's
  published release (v7.0.1, Node 24) before pinning its commit.

## 5. Legal review

Not part of the automated checks. The owner states the attorney review is complete and passed (`docs/legal-review-status.md`). The checks only confirm that the record exists and that no document contradicts it.

## Automated validation versus independent verification (Round 27)

These are different things and the repository keeps them apart.

| Question | Answer | Where recorded |
| --- | --- | --- |
| Was ownership independently verified? | Yes, recorded as completed (VER-002). The verifier's identity and the verification steps are confidential and held by the owner. | `docs/verification-evidence-register.md`, `docs/ownership-verification.md` |
| Is there public verification information? | The statuses are published in the repository as publicly verified. The underlying public source references are held by the owner and are not stated in the repository. | `docs/verification-evidence-register.md` |
| Did `tools/validate.sh` or CI do that verification? | No. They check wording, structure, checksums and agreement between documents. | this file |
| Does a green run prove ownership, legal approval or trademark status? | No. A green run proves only that the documents are consistent with each other and with the checks listed above. | this file |
| Does the validator deny that an independent verification occurred? | No. It has no way to observe one. A document must not say that "no independent verification exists" because of what the validator can or cannot do. | this file |

Limits of the automated checks: they cannot see confidential evidence, cannot
confirm an external fact (an attorney's review, a trademark filing, a deployed
site) unless a check reads the live source and says so, and cannot decide any
matter that needs a human legal judgment.
