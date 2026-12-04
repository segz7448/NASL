# Validation

This document says what the automated checks in the repository prove and
what they cannot. None of it is legal approval. Passing CI is not legal
approval, and nothing here claims legal review has occurred.

## 1. What runs

- `tools/validate.sh` runs 105 checks. It calls `tools/validate_extra.py`
  for the wording checks that need more than a one-line `grep`.
- `tools/test-validate.sh` runs regression tests for the validator. For
  each deliberate defect it copies the repository to a temporary
  directory, applies the defect, and requires `tools/validate.sh` to
  fail. It also checks that the untouched copy passes and that restoring
  correct content passes again. The real working tree is never changed.
- The GitHub Actions workflow `.github/workflows/validate.yml` runs both
  on every push and pull request.

## 2. What the checks cover

| Area | Checks |
| --- | --- |
| Required files | Every required document, template, workflow, and tool exists and is non-empty. |
| License identity | Official name, Version 1.0, 11 numbered sections with expected titles, the adoption appendix. |
| Licensor, owner, contributions | Section 1 defines "Copyright Owner" and keeps Licensor and Contributor roles separate from ownership. Sections 2, 5, and 6 contain the specific limiting statements (rights owned or authorized, no assumption that every submitter owns, no assignment unless a signed writing says so, authorized Licensor acquires no ownership). The older defective sentences are absent. |
| Document copyright | The notice with the owner placeholder, "All rights reserved", the protection statement, the verbatim reproduction permission, the no-alteration statement, and the statement that reproduction permission is not permission to modify licensed software. |
| Ownership handling | No invented legal entity; the owner placeholder is kept; ownership is described as intended and unconfirmed in every status document; no document claims it is confirmed. |
| One license | No dual-license wording, no competing root license, no NASL wording inside the reference files. |
| References | SHA-256 checksums match `references/SOURCES.md`; reference files have the canonical identity and source URLs. The texts were also compared by hand with their published sources (see section 4). |
| Versions and status | NASL version is 1.0 everywhere; the changelog names it; no unsupported claim of legal approval, OSI approval, SPDX registration, universal compatibility, official release, or a live website. |
| Links | Every relative Markdown link and anchor resolves; the README links to every required document. |
| Templates | The four header templates match the Appendix notice. |
| Workflow | Triggers on push and pull request, read-only permissions, runs the validator and the regression tests, uses a maintained (Node 24) checkout pinned to a full commit SHA, and hides no failures. |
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
  SHA-256); the MIT text matches the OSI and SPDX wording, differing
  only in typographic quote characters, as published on the OSI page.
- The official website URL is stated as given by the project owner. The
  checks do not test that it is reachable.
- The workflow's checkout action was verified against the action's
  published release (v7.0.1, Node 24) before pinning its commit.

## 5. Legal review

Not performed. NASL 1.0 remains a draft.
