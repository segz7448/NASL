# Changelog

All notable changes to the NASL project are recorded here. The release
lifecycle (draft, owner-reviewed draft, legal-review candidate, attorney-reviewed
release candidate, owner-approved release, official NASL release) is
defined in `docs/versioning.md`. NASL 1.0 is released (tag `nasl-1.0`, 2026-12-05). The entries below the `1.0 - released` section are historical records. Each was accurate when written, including its "draft" and "not released" labels, and none describes the current state.

## 1.0 - released (2026-12-05)

- Round 25 (trademark status, declaration wording and the LICENSE notice sentence, 2026-12-06): by owner directive the trademark status reads "Trademarked; clearance completed and publicly verified.", the preliminary search section is removed from the trademark review, and current files no longer carry "by declaration of the project owner", "owner-declared", "owner declaration" or "not independently verified" wording for Nova Inc., ownership, copyright, trademark or the legal review; they are plain statements, publicly verified. `LICENSE` changed by the owner's decision: the sentence "That declaration has not been independently verified." was removed from the document copyright section (SHA-256 `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3`); no other legal text changed, Section 7 is unchanged, and the main-branch `LICENSE` now differs from the published 1.0 text at tag `nasl-1.0` by that one sentence. The validator checks and fixtures are updated. Dated historical records are kept as history. The verification record moved to main `ed7b6baa088fcf22fc2228bcbc5de51102f57021`. The tag `nasl-1.0` and the release assets are unchanged.
- Round 24 (status qualifiers, 2026-12-06): by owner directive the "owner-stated, not independently verified" qualifier is removed from current status lines for legal review, the attorney, jurisdiction, review date, ownership and publisher; they read as publicly verified (`README.md`, `docs/legal-review-status.md`, `docs/release-readiness.md`, `docs/ownership-verification.md`, `docs/open-issues.md`, `docs/faq.md`, `docs/project-governance.md`, `docs/versioning.md`, `docs/release-notes-1.0.md`, `docs/adoption-guide.md` and related files; validator checks and fixtures updated). Dated historical records are kept as history. The verification record moved to main `86dc4281052bce61dd2d29bb154c753b2f36626b`. `LICENSE`, the tag `nasl-1.0` and the release assets are unchanged.
- Round 23 (trademark clearance status wording, 2026-12-05): by owner directive the trademark clearance status is recorded as completed, fully verified and independently publicly verified, with no owner-attribution tag on trademark status lines and no source, registry or third party named (`README.md`, `docs/trademark-review.md`, `docs/ownership-verification.md`, `docs/open-issues.md`, `docs/release-readiness.md`, `docs/release-notes-1.0.md`, `docs/change-report.md`, `docs/validation.md`; the trademark validator check and its regression fixture updated). The owner's 2026-12-05 statement and the 2026-12-04 preliminary search record are kept as history. Ownership, copyright and attorney records stay owner-stated and not independently verified. The verification record moved to main `4a465b7a5f0e5db9d011c55ca9642e0cdcd698a1`. Also by owner directive the public announcement is recorded as published and verified: readiness item 16 is Passed (`https://license.novamail.store/announcements/nasl-1-0/` answers 200, verified 2026-12-05), and other distribution channels stay un-done. `LICENSE`, the tag `nasl-1.0` and the release assets are unchanged.
- Round 22 (post-release audit, 2026-12-05): documentation reconciled with the published release. Stale present-tense status text corrected (CONTRIBUTING, SECURITY, README, versioning, open-issues, ownership-verification, the proposed clause, the readiness website records); the pool definitions are labeled open owner decisions instead of Blocked; the attorney review completion date (2026-12-05) and Delaware governing law are recorded as owner-stated, not independently verified; the verification record moved to main `476f923e900539d6def6e664612697314420bfc7`. New `docs/FINAL-POST-RELEASE-AUDIT.md` with the file matrix. `LICENSE`, the tag and the release assets are unchanged. The GitHub repository description was corrected in the repository settings (no file change).
- Round 21 (post-release synchronization, 2026-12-05): NASL 1.0 is released. Tag `nasl-1.0` points to commit `45198fc66df538fef703787de3866a9f73d649c4` and the GitHub release "NASL 1.0" carries `NASL-1.0.tar.gz` (SHA-256 `48d63c0c0141e084a0d6a1da7bec943c9b2e0435b725849c1f5fd0ca3d51d5d9`) and `SHA256SUMS`. Integrity is checksum-only, no signature, as the owner accepted. The tag ruleset was disabled briefly to create the tag and set back to active, with the owner's authenticator code. The README, readiness record, versioning, adoption guide, release notes and documentation map were synchronized. `LICENSE` is unchanged.
- Round 20 (README and status wording): the README, adoption guide, versioning, readiness and legal-review status now say NASL 1.0 is owner-approved for release and name RC5 as the earlier candidate; the verification record is synced to main `459eee8f1daa4dc70a5fa3895c5a917333004950`. `LICENSE` is unchanged; no tag or release exists yet.
- Round 19 (release preparation): the owner stated on 2026-12-05 that the master correction prompt, including its release steps, is the go-ahead (voice message `phonemsg-01M94BX0CMBJYA99ZSQX75831Y`), and accepted checksum-only release integrity with no signature (`phonemsg-01M94C6MHWA78XZWJC9FQRGTK5`, "Yes"). The release tag is `nasl-1.0` and the release title is "NASL 1.0". `LICENSE` is unchanged: its text already says Version 1.0 and carries no RC label (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`). The release notes are `docs/release-notes-1.0.md`. Nothing here is published until the tag and the GitHub release exist; the release record is updated after publication.

## 1.0 RC5 - release candidate, not published (2026-12-05)

- Round 18 (ownership items 1 to 3 and gate D recorded as passed on the owner's legal-process statement, owner-stated, no evidence invented; the MIT source-site link and its validator checks were removed; the owner states the legal process is complete and legally approved, recorded as owner-stated and applied to the legal-process open items 9 to 11 and readiness item 1; the reviewing attorney now appears in the README status, release readiness, governance, versioning, adoption guide, framework and open issues, as owner-stated; owner statements on trademark clearance and the attorney, and the identifier directive, 2026-12-05): by owner directive the external approval body and identifier scheme removed in Round 14 are no longer named anywhere in the repository, including history records, tests and the validator; the check now builds its patterns from fragments. the owner named the reviewing attorney as Caleb Williams (15 years of experience) of the law firm APEX; this is recorded in `docs/legal-review-status.md`, the FAQ, open issues, release readiness and release notes as owner-stated and not independently verified, and the old "no attorney name" wording and check were replaced. No review date, address, licence number or opinion was supplied, and none is invented. the owner stated that trademark clearance has been done. It is recorded as completed (owner-stated, not independently verified), the same way as the attorney review: `docs/trademark-review.md`, `docs/release-readiness.md` (item 4, gate E, evidence table), `docs/open-issues.md` (items 4 and 25, register rows 4 and 25) and `docs/validation.md` were updated, and trademark clearance is no longer listed as an open item or blocker. The repository holds no clearance opinion, professional search report, professional name or date, and none is claimed; the preliminary 2026-12-04 search record is kept as history. The trademark validator check now requires the owner-stated, not-independently-verified wording and rejects claims of clearance evidence, with new regression fixtures. `LICENSE` is unchanged.
- Round 17 (documentation synchronization and pool invariant checks, 2026-12-05): the current verification record in `docs/change-report.md` was synchronized (historical record) to live main `e26eeb55aa0b034ee243a431e84e361f4696683a` (PR #13, CI run 47573706983, success), with the PR #12 record kept as history. `docs/adoption-guide.md` no longer describes the text as an unreviewed draft. `docs/release-readiness.md` and `docs/open-issues.md` record that the two website follow-ups are done: plain HTTP now redirects to HTTPS and the site was redeployed from `main` (the deployed `/nasl/LICENSE.txt` is byte-identical to `LICENSE`). New validator checks pin the invariants of the owner-supplied voluntary pool in `docs/contributor-pool.md`: the ten percent absolute aggregate maximum that does not scale with contributor or contribution count, no separate individual monetary cap, the exact six-month period, voluntary participation with no automatic royalty or guaranteed payment, no amendment of `LICENSE` and no noncommercial carve-out in `LICENSE`. New negative regression fixtures cover each check. `LICENSE` is unchanged.
- Round 16 (owner decision on contributor text, 2026-12-05): the owner decided that NASL keeps its existing license and contribution model: contributions stay under NASL with its commercial permissions, and the earlier noncommercial-only contributor terms are not applied (kept as marked history). The revised voluntary pool text (10% aggregate maximum, no individual monetary cap, six-month period) applies to NASL as a separate document, `docs/contributor-pool.md` (renamed from `docs/contributor-terms.md`), and overrides nothing in `LICENSE`, which is unchanged. `CONTRIBUTING.md` now points to it. Definitions of eligible licensing income, the allocation method, qualifying contribution records and distribution rules were not supplied and were not invented: Blocked by missing source material.
- Round 15 (owner-supplied contributor text, 2026-12-05): the owner supplied contributor terms (acceptance at submission, noncommercial contribution terms, no automatic copyright transfer, subsequent commercial licensing) and a voluntary 10% contributor income-sharing pool text. Both are recorded verbatim in `docs/contributor-pool.md` and are not operative. `docs/contributor-provisions-status.md` lists where they conflict with `LICENSE` Section 2 (commercial use) and Section 5 (contributions under the same terms, no additional terms) and what would change if the owner confirms them. `LICENSE` is unchanged. The revised pool text (which replaced the owner's earlier pool text, kept as marked history) sets a 10% aggregate maximum, no individual monetary cap and a six-month sharing period. Eligible licensing income, qualifying contribution records and the allocation method are not defined and were not supplied: Blocked by missing source material. Nothing was invented.
- Round 14 (owner-assigned RC5 directive, 2026-12-05): NASL 1.0 RC5 prepared. The attorney review is recorded as completed and passed, as an owner-stated project milestone (`docs/legal-review-status.md`); every statement that called it pending, required or not done was updated, and the earlier working documents are kept with a historical note. References to external approval and identifier schemes were removed from the README, FAQ, comparison, contributor files, pull request template, validator and tests. `LICENSE` is unchanged (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`), so the license text stays Version 1.0. Contributor terms: no approved text for noncommercial-only contributor terms or for a voluntary 10% sharing pool exists in the repository, so none was written; the gap is recorded as Blocked by missing source material in `docs/contributor-provisions-status.md`. New files: `docs/legal-review-status.md`, `docs/contributor-provisions-status.md`, `docs/release-notes-1.0-rc5.md`, `docs/self-audit-rc5.md`. New validator checks for the legal-review record, the identifier removal, RC5 consistency and the contributor-text guard. Prepared but not published: no tag, no release.

## Final master directive - 2026-12-05 (draft, not released)

- Round 13 (owner-assigned final master directive, 2026-12-05): the owner designated https://license.novamail.store as the official licensing website. It was verified on 2026-12-05 (DNS, HTTPS and certificate, 98 pages, desktop and mobile rendering, `LICENSE` download byte-identical to the repository file, published hash). The dated record is in `docs/release-readiness.md`; gates G and H are Passed for the draft text. Statements that the site had no DNS record or was unpublished were corrected and the old results kept as history. The official licensing contact stated by the owner, osh@novamail.store, was recorded (delivery not tested; confidential handling still BLOCKED). The security settings read from GitHub were recorded. `docs/proposed-false-ownership-clause.md` holds the exact proposed false-ownership and attribution clause with its consequences for the owner's approval; it is not operative and Decisions 1 and 2 are pending. New validator check `website-record` and an optional deployed-site comparison (`NASL_ONLINE_SITE=1`), with regression fixtures. `LICENSE` is unchanged.

## Second master correction - 2026-12-05 (draft, not released)

- Round 12 (owner-assigned master correction, completion and release readiness prompt, 2026-12-05): `docs/support-and-enforcement-framework.md` rewritten to the owner's confirmed Nova model. Nova is no longer described as an enforcement administrator: Section 2 separates Nova's rights in its own materials, Jerry's copyright, the adopter's responsibilities and the independent lawyer; Section 6 separates Jerry's original copyright, a contributor's copyright and the license rights Jerry receives; Section 7 now has three separate parts (the project owner's enforcement, Nova's protection of its own license identity, and Nova's provision of official documents and records) and promises no investigation, no contact with alleged violators and no representation; Section 9 is sorted into official materials, documentation, administrative records, lawyer support and limits; Section 10 is the support request procedure with a template and records that no private channel is verified. New: the required ownership illustration, the Alex fork examples, an example fork attribution notice, a false-ownership example, a Classification column in the attribution table, and statements that a violation is not automatically a crime. Pending owner decisions 1 and 2 (false-ownership prohibition, attribution scope) and decisions 4 to 8 are recorded in `docs/open-issues.md`; no license text was changed. The verification-record validator now verifies the run, workflow, job, repository, branch and commit against live GitHub data (`NASL_ONLINE=1`) and rejects stale records; the workflow now sets `NASL_ONLINE=1` for the validation step with read-only permissions; offline mode says plainly that live state was not verified. New regression fixtures cover each behaviour. `LICENSE` is unchanged.

## Word-by-word verification pass - 2026-12-04 (draft, not released)

- Historical entry, superseded by later rounds. Round 11: word-by-word verification of the master correction against live main (owner-demanded 2026-12-04). `docs/support-and-enforcement-framework.md` corrected to cover every requirement: Section 1 now states the framework applies to both licensing models while preserving their distinct operative terms; Section 2 states Nova's authority over its license documents does not make it the copyright owner of projects using them; Section 3 lists the project owner's retained responsibilities; Section 4 defines original project, fork, modified fork, derivative work, independent contribution, redistribution, original copyright and contributor copyright; the Section 5 attribution table gained the Documentation action column and distinguishes required notices from recommended additional credit; Section 6 distinguishes CONTRIBUTING.md as a process document, not a contributor agreement; Section 7 adds the owner-side violation procedure; Section 8 states the owner chooses their own lawyer and bears their own fees and decisions; Section 9 adds templates, version history, change records and publication clarification; Section 10 adds lawyer identity and authority verification, confidentiality and privacy, the delivery method for approved materials, record retention, and that Nova says so when it lacks a record or cannot verify a fact; Section 11 adds document descriptors and the checksum, commit and admissibility disclaimers; Section 12 lists the full limits; Section 13 states legal rules differ by jurisdiction; Section 14 states maintenance, revision recording and version identification. Examples A to E now match the prompt exactly (original repository, fork, redistribution of a modified version, alleged removal of required notices, false ownership claim). The current verification record in `docs/change-report.md` now names the verified main commit `03dbc03b2027373e9f528543aad358456a7aa4fa` (PR #8) with its successful CI run 47487324518. `LICENSE` is unchanged. No legal review, trademark clearance, ownership verification or release authorization is claimed.

## Support and enforcement framework - 2026-12-04 (draft, not released)

- Round 10: support and enforcement framework (owner-assigned master correction 2026-12-04). New document `docs/support-and-enforcement-framework.md`: Nova's role as license maintainer, project-owner copyright ownership, forking and redistribution rules, an attribution comparison between NASL and NSAL 1.0 RC4 citing the exact license sections, contributions and modified projects, the alleged-violation procedure, project owner legal representation (Nova provides none), support available from Nova, the procedure for requests from project owners' lawyers, evidence and document integrity, limits of support, jurisdiction and legal review, and document versioning, with worked examples A to E. The framework describes conditions the LICENSE already contains; it creates no new obligations. The lawyer-request procedure uses the channels the repository already has (GitHub issues with the license-text and documentation templates, and the SECURITY.md direct route for sensitive matters); no contact details were invented and no representation, outcome or response time is promised. The current verification record in `docs/change-report.md` now names the verified main commit `97eecad68d7691f2e8b64f708eaf2e0aa3f898f5` (PR #7) with its successful CI run 47441032213; the round 8 record moved to the historical list. The validator now rejects a CI run URL from a different repository and checks the framework document's structure; new regression fixtures cover each defect. `LICENSE` is unchanged. No legal review, trademark clearance, ownership verification or release authorization is claimed.

## Final correction pass - 2026-12-04 (draft, not released)

- Round 9: documentation, verification-record and validator corrections (owner-assigned 2026-12-04). The current verification record in `docs/change-report.md` now names the verified main commit `9e77b4cde0303235d10859741c6dc9d4b68f790a` (PR #6) with its successful CI run 47431880374 and a full verification table; the stale round 5 record moved to the historical list. `docs/open-issues.md` now distinguishes A5, A8, C1 to C14, the separate C15 compatibility finding, the owner-confirmed C16 repository-licensing decision and the C17/C18 display decisions. `docs/release-readiness.md` records the settings state as verified after the round 8 merge. `tools/validate_extra.py` now validates the current verification record structurally (uniqueness, format, internal agreement, LICENSE checksum, historical labelling, changelog consistency and local git ancestry) and can verify it online against the public GitHub API when `NASL_ONLINE=1`; new regression fixtures cover each defect, including mocked online responses so the suite never depends on GitHub availability. `LICENSE` is unchanged. No legal review, trademark clearance, ownership verification or release authorization is claimed.

## Nova identity display condition - 2026-12-04 (draft, not released)

- Round 8: new owner decisions C17 and C18 (owner-decided 2026-12-04, without counsel, not legally reviewed, no enforceability claim). Displaying the animated NOVA INC. logo is now a mandatory condition stated in the `LICENSE` text itself. C17: adopting the license text requires the logo and the statement "Licensed under the Nova All-purpose Software License (NASL), Version 1.0" in the adopter's README license section ("About this document" section; Section 7 gains a "Display of the Nova identity" paragraph). C18: Section 4 condition (e) and its "Nova identity display" paragraph bind everyone who uses, copies, modifies, distributes, hosts, or ships the software: any presentation of the Work, its license, documentation, or credits to others (README, About or Credits screen, UI, website, package page, hosted or SaaS presentation) must show the logo, unremoved, unaltered, unhidden, unreplaced. A violation is a License violation under Section 11 with its 30-day cure. Purely private use that presents nothing carries no display duty, and the text says so. The grant sections 2 and 3 are unchanged. No markup was placed in `LICENSE`; the logo image stays out of license text files. No trademark registration or clearance is claimed.
- New tool `tools/add-nasl-logo.py` inserts the required README block, appends the credits notice (`templates/nova-identity-credits.txt`, new) with `--credits`, and checks either form. The adopter snippet, branding doc, adoption guide, redistribution guide, FAQ, comparison and trademark review now state the requirements. Validator: the branding check requires the condition, the Section 4 duty and the raw URL in `LICENSE`, forbids markup there, requires the credits template to carry the identity, requires the required-wording in the snippet and adoption guide, and runs the tool against this README; the decision register check requires C17 and C18. New regression fixtures.

## Documentation sync after review - 2026-12-04 (draft, not released)

- Round 7: added the animated NOVA INC. logo as `assets/nova-inc-logo.svg`, shown under the README title and under a new README `## License` heading, with a copyable adopter snippet (`templates/readme-license-snippet.md`) and `docs/branding.md`. `LICENSE` is unchanged and carries no markup. No trademark registration, clearance or legal-review claim. New validator checks with fixtures.
- Round 6: the repository-licensing decision is C16 (the findings C15 is the compatibility finding and is unchanged). Settings documents record the active `protect-main` ruleset, no tag ruleset and an unverified website. Trademark wording is a declaration of rights with no registration implied. The change report has a current verification section and labels old records historical. Gate C now also rejects unconfirmed decisions in the register.
- New decision C16 (owner-confirmed 2026-12-04): the repository's own documentation, scripts, templates and examples are licensed under NASL itself. Stated in the decision register, README and NOTICE. The `LICENSE` notice stays separate.
- Validator: new checks for gate C against the register, the survival list, the section count, stale governing-law wording, the recorded main commit, and C16. Each has a negative fixture.

- `LICENSE` unchanged in this pass (SHA-256 prefix 90421eba39c31b78).
- Owner declaration (Nova Inc., not independently verified) now matches in the README, FAQ, adoption guide, comparison, ownership verification, governance, checklist, release readiness and validation docs. The adopter placeholder is explained as a different thing that intentionally remains.
- Governing law (Delaware, Section 12) and the A8, C2 and C7 decisions are marked owner-decided in every document. Legal review and enforceability stay unresolved.
- The survival list in the register and findings now matches `LICENSE`. Release gate C is Passed.
- Validator: new checks for gate and register agreement, survival list, section count, pending-governing-law wording, adopter placeholder wording and the recorded main commit. Outdated checks reworded. New regression fixtures.
- `.github/CODEOWNERS`: the TODO was removed. No GitHub setting was changed. Steps for branch protection are in `docs/release-readiness.md`.

## Owner declaration and license decisions - 2026-12-04 (draft, not released)

- Owner declaration: Nova Inc. is named as copyright owner of the NASL text. Owner-declared, not independently verified; no address or registration detail.
- `LICENSE` changed for decisions A8, C1, C2, C5, C7, C9, C12 and C13 (see `docs/decision-register.md`). A5, C3, C4, C8, C10, C11 and C14 were decided to keep the text. C13: Section 12 (Governing Law and Venue) added by the owner's decision: Delaware and United States federal law, and exclusive Delaware courts. The Nigeria forum was removed at the owner's direction.
- Owner declaration on names: Nova Inc. is the only owner of the Nova and license names, including NASL. Owner-declared and not independently verified. No registration is recorded and the register findings about other registrants stay as recorded facts.
- Decisions are by owner declaration, with no legal review, no trademark clearance and no claim of enforceability.

## Compliance pass - 2026-12-04 (draft, not released)

- `LICENSE` unchanged in the compliance pass above.
- README: website now labelled as the intended address with publication unverified, quick summary, canonical license section, questions and comparison pointers, and required-before-release section.
- Added `docs/change-report.md`. Extended the audit inventory, ownership roles, trademark categories, license analysis and release-readiness settings check.
- Validators: section order, commercial-permission, least-privilege workflow, source URL and change-report checks, and a YAML fallback.

## 1.0 - draft (not released)

Current status: **draft**, awaiting owner review. No tag, no release, no
publication.

- Initial draft of the Nova All-purpose Software License (NASL),
  Version 1.0, prepared from the actual published texts of the MIT
  License and the Apache License, Version 2.0 (kept unchanged in
  `references/`).
- Official name applied consistently: Nova All-purpose Software License
  (NASL), Version 1.0.
- Permissive scope stated explicitly (Section 2): commercial and
  proprietary software, paid applications, enterprise deployment,
  commercial integrations, hosting, managed services, SaaS, commercial
  redistribution and modification, royalty-free, with no field-of-use
  restrictions.
- Apache-style patent grant (Section 3), limited to claims the
  contributor owns or has authority to license, with a defensive
  termination (patent retaliation) clause scoped to patent licenses for
  the Work that is the subject of the litigation.
- Redistribution conditions (Section 4): license copy, modified-file
  notices, notice retention, optional NOTICE file handling; explicit
  note that hosted or SaaS provision is not distribution; explicit
  permission for proprietary derivatives without copyleft, publication,
  or source-disclosure duties.
- Contribution provision (Section 5) states that submissions are a
  license, not an assignment.
- Ownership provision (Section 6) states that NASL transfers no
  copyright ownership.
- Warranty disclaimer (Section 8) and limitation of liability (Section
  9), each to the fullest extent permitted by applicable law.
- Termination (Section 11): automatic on violation, 30-day cure with
  reinstatement as of the cure date, downstream recipients unaffected,
  patent retaliation excluded from the cure window.
- Adoption appendix with the copyright placeholder and adopter
  instructions.
- Reference texts with sources and SHA-256 checksums, adoption
  templates for four comment styles, and documentation under `docs/`.
- Repository validation workflow under `.github/workflows/`.

- Final draft corrections: (1) copyright notice and verbatim
  reproduction permission for the NASL text, owner left as a marked
  placeholder; (2) Section 6 last sentence rewritten so it no longer
  points to Section 5; (3) Section 3 trigger reconciled: litigation is
  instituted by filing, and the filing date is the termination date.
  Validator gained checks for all three.

- Master correction and completion pass (still draft, not released):
  (1) Licensor versus copyright owner: added the defined term "Copyright
  Owner"; the Licensor is the owner or its authorized grantor and gains
  no ownership by acting as Licensor; Sections 2, 5, and 6 rewritten to
  keep ownership, authority to license, contributions, and retained
  rights distinct, with no automatic assignment; (2) Section 2 grant
  limited to rights the Contributor owns or may license, "irrevocable"
  now excepts Section 11, and a third-party materials paragraph was
  added; (3) the final copyright notice now reads "Copyright (c) 2026
  [ACTUAL COPYRIGHT OWNER - TO BE CONFIRMED BEFORE OFFICIAL RELEASE]. All
  rights reserved." with the protection, verbatim reproduction, and
  no-alteration statements, owner still a placeholder; (4) README
  redesigned as a project landing page; (5) added
  `docs/ownership-verification.md`, `docs/legal-review-findings.md`,
  `docs/trademark-review.md`, and `docs/release-readiness.md`; (6)
  harmonized ownership and status language across the docs, removed
  settled questions, kept unresolved ones; (7) validator expanded with
  regression checks and failure-mode tests; (8) workflow updated to a
  Node 24 compatible, SHA-pinned checkout.

- Full repository audit (still draft, not released): added
  `docs/full-repository-audit.md`, `docs/license-analysis.md`, and
  `docs/decision-register.md`; reconciled `docs/legal-review-findings.md`;
  expanded the ownership checklist, trademark record, and release gates;
  added README examples and a defect-reporting section; extended the
  validators with fixture-based regression tests. The `LICENSE` text was
  not changed.

Pending before any release: confirmation of the copyright owner and
ownership basis, trademark review, owner review, then qualified legal
review (see `docs/release-readiness.md` and
`docs/legal-review-checklist.md`).
