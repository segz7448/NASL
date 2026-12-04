# Change report

Starting SHA: f20e9c8ec2d1ed16f5b78bdabdef74a9acd0c877
Audit commit: c8116bd86f2292e5660f773505ca288e8935f1f7 (first audit pass, preceded by 1598e87 and 988db45). The compliance pass lands in the commit that contains this file. A file cannot hold its own SHA, so read it from `git log` for this file.
Date: 2026-12-04

This report covers the repository audit (three commits, c8116bd last) and
the strict compliance pass that followed it.

## LICENSE

LICENSE unchanged. SHA-256 prefix before 7aebe7e0ee14926c, after 7aebe7e0ee14926c. No defect was demonstrated that justifies changing operative text, and the open drafting questions (A5, A8, C1 to C14) need owner and counsel decisions, so they stay open in `docs/decision-register.md` with their alternatives.

## Files changed

README.md, CHANGELOG.md, docs/adoption-guide.md, docs/comparison.md,
docs/full-repository-audit.md, docs/license-analysis.md,
docs/ownership-verification.md, docs/trademark-review.md,
docs/release-readiness.md, docs/validation.md, tools/validate.sh,
tools/validate_extra.py, tools/test-validate.sh. Reasons: findings
AF-12 to AF-17 in `docs/full-repository-audit.md`, plus the earlier audit
edits to FAQ, open issues, versioning, findings and checklists.

## Files created

docs/change-report.md (this file), docs/full-repository-audit.md,
docs/license-analysis.md, docs/decision-register.md, tools/validate_extra.py.

## Files unchanged

LICENSE, NOTICE, CODE_OF_CONDUCT.md, CONTRIBUTING.md, SECURITY.md,
references/*, templates/*, .github/* . Reason: read in full, no defect
found. The inventory in `docs/full-repository-audit.md` gives the
reason per file.

## Tests run

See `docs/validation.md` for what each check covers. Totals from a clean
export run on 2026-12-04: `tools/validate.sh` 126 checks, 126 passed, 0 failed. `tools/test-validate.sh` 91 of 91 passed (1 baseline, 82 negative fixtures each matched to a named failing check, 7 positive fixtures, 1 restore test), run in four shards (`SHARDS=4 SHARD=0..3`) from a clean export without `.git`.
GitHub Actions: the run for the pushed state c8116bd succeeded,
https://github.com/segz7448/NASL/actions/runs/47365495901. Two earlier
intermediate runs failed (47365354420, 47365436624) because the upload
produced three commits. The run for the compliance-pass commit is shown in the Actions tab for that commit.

## Remaining decisions, evidence and counsel questions

- Owner decisions and counsel questions: `docs/decision-register.md` (A5, A8, C1, C2, C7, C9, C10, C11, C12, C13).
- Ownership evidence: `docs/ownership-verification.md`. Release is blocked until it is provided.
- Trademark clearance: `docs/trademark-review.md`. Professional clearance required.
- Website: `license.novamail.store` had no DNS on 2026-12-04. Gates G and H open.
- Repository settings: no ruleset or branch protection found. Owner action.
- History: the first audit pass is three commits (1598e87, 988db45, c8116bd) instead of one, with two red CI runs. Fixing that needs a force push, which was not done.
- Sponsor and donate link: waiting for the owner's handle.
- No legal review, OSI approval, SPDX identifier or enforceability claim is made.
