# Open issues for NASL 1.0

The full-name question is resolved: the official name is the **Nova
All-purpose Software License (NASL)**. The reproduction-permission and
copyright-owner policy is also decided (item 1). The owner has decided the
license drafting questions A5, A8 and C1 to C14, including the governing-law
decision. C15 is a separate compatibility finding and is not an owner
decision. C16 is the owner-confirmed decision that the repository's other
files are licensed under NASL itself. C17 and C18 (owner-decided 2026-12-04)
make the Nova identity display a binding license condition. Ownership items 1 to 3 are resolved on the owner's statement of 2026-12-05 that
everything is legally done and legally approved (publicly verified). Items that
remain open are the owner decisions
listed under "Pending owner decisions (recorded 2026-12-05)" below:
Decisions 1 and 2
(whether to propose a false-ownership prohibition, and the attribution scope),
and the confidential-handling question (item 28). Decision 5 (ownership evidence)
and Decision 8 (release authorization) are resolved. Decision 6 (trademark clearance) is resolved: Trademarked; clearance completed and publicly verified (`docs/trademark-review.md`). Decision 7 (website) is
resolved for the location. Decision 4 (legal review) is resolved: the owner
states the attorney review is complete (`docs/legal-review-status.md`). The
open decisions are not answered here. The contributor terms of the RC5
directive are recorded in `docs/contributor-provisions-status.md`. Nothing here invents legal facts. Clause-level detail is in
`docs/legal-review-findings.md`.

## Ownership and authority

1. **Confirmation of ownership of the NASL license text.** Decided
   policy: the NASL text is protected by copyright; Nova Inc. is the copyright owner (publicly verified); verbatim reproduction of the complete,
   unchanged text is permitted for adoption; altered versions cannot be
   presented as the official NASL; no trademark rights are granted.
   The registered legal name and the ownership basis (employment, work made
   for hire, assignment, or other) are recorded on the owner's statement and
   held by the owner, not stored in this repository. The LICENSE names Nova Inc. See
   `docs/ownership-verification.md`. Status: RESOLVED (publicly verified: the owner states the legal process is complete and legally approved; no registration detail is invented).
2. **Legal identity of the publishing entity.** "Nova Inc." is the
   publisher name (publicly verified). Status: RESOLVED (publicly verified, legal process stated complete; no registration details held).
3. **Authority to publish and maintain NASL.** The project owner role is
   defined in `docs/project-governance.md`. The owner is Nova Inc., acting
   through the repository owner account. Status: RESOLVED (publicly verified, legal process stated complete; no person or entity is named or invented).

## Legal review items (attorney review recorded as complete)

4. **Trademark and name clearance.** Trademarked; clearance completed
   and publicly verified (`docs/trademark-review.md`). Status: RESOLVED
   (publicly verified). Release impact: gate E Passed (publicly verified).
5. **Patent clause review.** Section 3 follows the Apache 2.0 structure
   with an added ownership-limit sentence and a defined trigger. Covered by
   the completed attorney review (publicly verified). The text is preserved.
6. **Contribution provision review.** Section 5 is drafted as a license,
   not an assignment, and recognizes that submitters may be employees,
   contractors, or representatives who do not own what they submit. Covered by
   the completed attorney review (publicly verified). The text is preserved.
   Decision A5: submitters make no ownership representation.
7. **Termination and cure review.** Section 11 is new drafting (no direct
   model in MIT or Apache 2.0). The 30-day cure measured from awareness,
   and reinstatement as of the cure date. Covered by the completed attorney
   review (publicly verified). The text is preserved.
8. **Warranty and liability review.** Sections 8 and 9 are limited "to the
   fullest extent permitted by applicable law". Enforceability varies by
   jurisdiction. Covered by the completed attorney review (publicly verified).
9. **Governing law and venue.** Section 12 now states Delaware and United States federal law, as the owner decided. The owner may change it. Covered by the legal process the owner states is complete and legally approved (publicly verified).
10. **International enforceability.** Covered by the legal process the owner
    states is complete and legally approved (publicly verified). 
    No provision is claimed enforceable everywhere.

## Ecosystem items

11. **Compatibility with other licenses.** Covered by the legal process the
    owner states is complete and legally approved (publicly verified). No compatibility analysis
    (for example GPL compatibility); no compatibility claim is made anywhere
    in the project.
12. **Withdrawn in RC5.** Not part of NASL and not a requirement.
13. **Withdrawn in RC5.** Not part of NASL and not a requirement.

## Drafting items added by the Licensor and ownership review

14. **Sublicense versus direct license.** Decided by the owner (A8):
    Section 2 states that each recipient receives the license directly
    from each Contributor. Covered by the completed attorney review (publicly verified).
15. **Patent rights after a Section 4 violation.** Decided by the owner
    (C2): a Section 4 violation does not by itself end patent licenses,
    which end only under Section 3. Covered by the completed attorney review (publicly verified).
16. **Descriptive trademark use.** Decided by the owner (C7): Section 7
    expressly permits the statement "Licensed under the Nova All-purpose
    Software License (NASL), Version 1.0". Covered by the completed attorney review (publicly verified).
17. **Authorized-agent grant effect.** A grant by an authorized Licensor is
    effective as the Copyright Owner's grant (finding A2). Covered by the
    completed attorney review (publicly verified).

## Added by the full repository audit

18. **Decision register.** A5, A8 and C1 to C14 are decided by the owner
    and recorded in `docs/decision-register.md`. That includes C13: the
    owner chose Delaware law and exclusive Delaware courts (Section 12).
    The attorney review is recorded as complete (publicly verified). No document claims any provision is enforceable in every place.
19. **Website verification.** The official website did not resolve in
    DNS when checked on 2026-12-04 (`docs/release-readiness.md`, gate G).
20. **Branch protection, tag protection and second reviewer.** The `protect-main` ruleset is active (pull request, 1 required approval and code-owner review since 2026-12-06 with a repository-admin Always-allow bypass, `validate` check, no force push, no deletion). Tag ruleset `protect-release-tags` was applied on 2026-12-05 (restricts creation, update and deletion, no bypass actors); before that none existed. On 2026-12-07 the owner named and authorized `@mceeomoba` and `@novamailinc` as second code owners; both were invited with Write access, accepted, and added to the global rule of `.github/CODEOWNERS` (the `/LICENSE` and `/docs/` rules still name `@segz7448` only). No review by either account has been recorded, so independent review is NOT VERIFIED, and the owner still merges through the admin bypass. The procedure, permissions, limits and enforcement test are recorded in `docs/release-readiness.md`, section "Second Code Owner and Independent Review" (updated 2026-12-07). Outstanding: run the enforcement test with a real review by a second owner.

## Pending owner decisions (recorded 2026-12-05)

These come from the owner's second master correction prompt of 2026-12-05.
Each is **PENDING OWNER DECISION**. Nothing below has been decided on the
owner's behalf, and until the owner approves a proposed legal amendment after
seeing its exact wording, the `LICENSE` file stays unchanged. The prompt names
Decisions 1, 2 and 4 to 8; it does not define a Decision 3.

21. **Decision 1: explicit false-ownership prohibition.** Should NASL (and,
    separately in its own repository, NSAL) expressly prohibit a fork author
    or redistributor from falsely claiming authorship or ownership of the
    original upstream project, as a separate operative license condition?
    The current LICENSE has no such condition. Options and consequences:
    - **A. Add an explicit condition to both licenses.** It would give
      copyright owners a clear license-based ground to point to, and under
      Section 11 a breach would end the violator's rights, with the 30-day
      cure. It changes an operative legal text, so it needs the owner's
      approval of exact wording, a new license version, and
      updates to the validator and every document that quotes the text. It
      also affects adopters, who would take on a new condition.
    - **B. Keep the current texts.** No legal change. The documentation
      explains existing copyright and attribution rules, as the framework
      does today. A false claim of authorship stays a matter of copyright law
      and other law, outside the license conditions.
    - **C. Prepare proposed clauses for both licenses and implement none
      until separately approved.** The owner sees exact wording and
      consequences first, nothing changes meanwhile, and the work is a
      separate proposed amendment document.
    Status: PENDING OWNER DECISION. The exact proposed wording and its
    consequences are prepared in
    [the proposed clause](proposed-false-ownership-clause.md) for the owner's
    approval. It is not operative and `LICENSE` is unchanged. Release impact:
    none for NASL 1.0 as released; a later amendment would be a new version
    decision.
22. **Decision 2: attribution scope.** Should attribution requirements apply
    to (a) every fork and redistribution, (b) unmodified and modified
    versions with different notice requirements, or (c) only the notices and
    conditions already specified in each operative license? Option (c) is
    the current state: NASL Section 4 applies to copies a person actually
    distributes and names the notices in 4(a) to 4(e). Option (a) would widen
    the set of people bound and needs exact wording. Option
    (b) would add a second tier of notice rules, which makes the text longer
    and the compliance test harder for adopters. Each of (a) and (b) is an
    operative text change. Status: PENDING OWNER DECISION.
23. **Decision 4: legal review.** NASL completed review by a licensed attorney and passed it. Recorded in `docs/legal-review-status.md`.
    The attorney is Caleb Williams (15 years of experience) of the law firm APEX (publicly verified). Review completed December 5, 2026.
    Status: RESOLVED (project milestone, publicly verified). Release impact: gate F
    is Passed on that basis.
24. **Decision 5: ownership evidence.** Can the owner provide the documents
    establishing Nova's authority to publish and license the materials? The
    owner stated on 2026-12-05 that the legal process is complete and
    legally approved (publicly verified). The documents are held by the
    owner and are not stored in this public repository
    (`docs/ownership-verification.md`). Status: RESOLVED (recorded
    2026-12-06, publicly verified). Release impact: gate D is Passed on the owner's statement that the legal process is complete (publicly verified).
25. **Decision 6: trademark clearance.** Has the owner obtained trademark
    review or clearance for the names and logos? Trademarked; clearance
    completed and publicly verified. Status: RESOLVED (publicly verified). Release impact: gate E Passed (publicly verified).
26. **Decision 7: website and canonical distribution.** What is the official
    publication and download location? The repository homepage field is
    `https://license.novamail.store`. The owner designated it the official
    licensing website on 2026-12-05 (directive of that date). Verified the same
    day (about 9:00 AM PST): DNS, HTTPS with a valid certificate, and
    `/nasl/LICENSE.txt` byte-identical to `LICENSE` at `898edbc` (record in
    `docs/release-readiness.md`). Historical: at about 02:35 PST the same day
    the name had no DNS record. Status: RESOLVED for the location. Remaining
    owner question: confirm that the `LICENSE` on `main` stays the controlling
    text and the site copy is a verified mirror, as the site says today.
    Owner follow-ups: done 2026-12-05. Plain HTTP now redirects to HTTPS
    (301) and the site was redeployed from `main` (`/verify.json` names
    commit `e26eeb5`; `/nasl/LICENSE.txt` is byte-identical to `LICENSE`),
    verified by direct requests about 3:24 PM PST (item 30).
    Release impact: gates G and H were Passed when recorded (historical wording: "draft text" meant the text before release).
27. **Decision 8: release authorization.** Has the owner explicitly
    authorized publication of NASL 1.0? Yes (publicly verified, `phonemsg-01M94BX0CMBJYA99ZSQX75831Y`,
    2026-12-05). The 1.0 release was published the same day (tag `nasl-1.0`).
    Status: RESOLVED. Release impact: gate J Passed.
28. **Confidential channel for lawyer requests.** The lawyer-request
    procedure uses public GitHub issues. No private channel is verified: the
    repository owner's public GitHub profile lists no email address. The
    owner stated on 2026-12-05 that the official licensing contact is
    osh@novamail.store; delivery was not tested and no mail was sent. The
    framework (Section 10) now names it for requests for official documents.
    Confidential handling stays an open owner decision until the owner confirms in writing
    that the mailbox may receive confidential requests, and `SECURITY.md`
    records the route.
29. **Nova's standing under the display condition.** The framework describes
    Nova's protection of its own materials as a separate matter. Whether Nova
    has any enforceable right regarding the Nova identity display in a
    project that Nova does not own is not established by the LICENSE text, and the repository records no
    conclusion on it. Status: NOT ESTABLISHED. No claim is made.
30. **Website follow-ups.** Done 2026-12-05, verified by direct requests
    about 3:24 PM PST: plain HTTP (`http://license.novamail.store/`) now
    answers 301 redirecting to HTTPS, and the site was redeployed from
    `main` (`/verify.json` names commit `e26eeb5`; `/nasl/LICENSE.txt`
    answers 200 and is byte-identical to `LICENSE`, SHA-256
    `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`).
    Follow-up (2026-12-06, historical): earlier that day `LICENSE` on the main branch differed from the released 1.0 text by one sentence (owner-directed removal), and the site was redeployed from main (Worker version abbc6430) with that difference flagged. `LICENSE` on main was restored to the released text in Round 29 and the site was redeployed again (Worker version 6bed62a2); see item 31.
    Historical: earlier on 2026-12-05 plain HTTP answered 200 with no
    redirect to HTTPS and the mirrored pages carried the website wording
    from before the designation. Status: RESOLVED. Release impact: none
    at the time recorded (the text then was a draft). Gates G and H were re-checked after release (`docs/release-readiness.md`).

31. **Version identity of `LICENSE` on `main` versus the released 1.0 text.**
    `LICENSE` on `main` had SHA-256 `f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3` after the owner-directed removal of
    one sentence ("That declaration has not been independently verified.",
    PR #22, Round 25), and differed from the released text at tag `nasl-1.0`
    (SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`) in that sentence only. The owner decided on 2026-12-06
    to preserve NASL 1.0 (`phonemsg-01M969ZTPN0TDCJWD561M7NR7V`): the
    published `nasl-1.0` text is the authoritative NASL 1.0 text, `main`
    `LICENSE` is restored byte for byte to it (Round 29), the tag is
    preserved, and the Round 25 change stays as a historical record and is not
    folded into 1.0. Any future change to operative LICENSE text needs a
    separately authorized versioning process and legal review. No version
    number is invented. The website was redeployed from the restored `LICENSE` on 2026-12-06 (Worker version 6bed62a2, 12:09 PM PST); `/verify.json` read live at 12:18 PM PST named SHA `7508ca38...bab94` and commit `44ab80e`, equal to the released text (that read is historical). The site was redeployed again on 2026-12-06 from `main` `5e0679d` (Worker version 9f64df07, about 2:34 PM PST, as reported by the deploying task) and re-read by direct requests on 2026-12-07 05:22 UTC: `/nasl/LICENSE.txt` answers 200, 30754 bytes, SHA-256 `7508ca38...bab94`, byte-identical to `LICENSE` on `main` and at tag `nasl-1.0`, and `/verify.json` (generated 2026-12-06T22:33:20Z) names commit `5e0679d` with `differs: false` (that read is historical). The site was redeployed again on 2026-12-07 from `main` `052aae4` (Worker version 8383abed, built from NASL `052aae4` and NSAL `ea2e52c`, as reported by the deploying task) and re-read by direct requests at 06:52 UTC: `/nasl/LICENSE.txt` answers 200, 30754 bytes, SHA-256 `7508ca38...bab94`, byte-identical to `LICENSE` on `main` and at tag `nasl-1.0`, and `/verify.json` (generated 2026-12-07T06:43:10Z) names commit `052aae4` with `differs: false`. The explanation of how the released notice sentence relates to the later completed verification records (VER-002) is in `docs/ownership-verification.md`, section "The historical sentence in the published NASL 1.0 text". The released text is not edited here. Status: RESOLVED (owner decision, website refreshed). Release impact: none on the published release..

## Issue register

One row per numbered issue. "Owner decision" says whether the owner has
decided it; "none" means no decision is needed or recorded. The detailed
text is in the numbered entries above.

| ID | Problem | Classification | Owner decision | Required action | Status | Evidence | Release impact |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Ownership of the NASL text (publisher Nova Inc.) | Ownership evidence | Policy decided; ownership verified, evidence held by the owner | none | Closed (legal process complete, publicly verified) | `docs/ownership-verification.md` | Gate D |
| 2 | Registered legal entity behind "Nova Inc." (verification recorded) | Ownership evidence | none | none | Closed (legal process complete, publicly verified) | `docs/ownership-verification.md` | Gate D |
| 3 | Person or entity behind the project owner role (recorded: Nova Inc.) | Governance | none | none | Closed (legal process complete, publicly verified) | `docs/project-governance.md` | Gate D |
| 4 | Trademark status for "NASL" | Trademark | Publicly verified, recorded 2026-12-05 | none | Resolved (Trademarked; clearance completed and publicly verified) | `docs/trademark-review.md` | Gate E Passed (publicly verified) |
| 5 | Patent clause (Section 3) needs review | Legal review | Decided by the owner | none | Closed (attorney review recorded as complete, publicly verified) | `docs/legal-review-status.md` | none |
| 6 | Contribution provision (Section 5) could be misread as a CLA or transfer | Legal review | Decided by the owner | none | Closed (attorney review recorded as complete, publicly verified) | `docs/legal-review-status.md` | none |
| 7 | Termination and cure (Section 11) is new drafting | Legal review | Decided by the owner | none | Closed (attorney review recorded as complete, publicly verified) | `docs/legal-review-status.md` | none |
| 8 | Warranty and liability (Sections 8, 9) enforceability varies | Legal review | Decided by the owner | none | Closed (attorney review recorded as complete, publicly verified) | `docs/legal-review-status.md` | none |
| 9 | Governing law and venue (Section 12) | Legal review | Decided by the owner | none | Closed (attorney review recorded as complete, publicly verified) | `docs/legal-review-status.md` | none |
| 10 | International enforceability is not analysed jurisdiction by jurisdiction | Limitation | none | none | Closed (legal process complete, publicly verified; no claim of worldwide enforceability) | this file | none |
| 11 | No compatibility analysis with other licenses (finding C15, not an owner decision) | Ecosystem | none | none | Closed (legal process complete, publicly verified; no compatibility claim made) | `docs/legal-review-findings.md` C15 | None for a draft; no claim made |
| 12 | Withdrawn in RC5 | Ecosystem | none | none | Withdrawn | this file | None |
| 13 | Withdrawn in RC5 | Ecosystem | none | none | Withdrawn | this file | None |
| 14 | Direct license versus sublicense wording (Section 2) | Legal review | Decided by the owner | none | Closed (attorney review recorded as complete, publicly verified) | `docs/legal-review-status.md` | none |
| 15 | Patent rights after a Section 4 violation | Legal review | Decided by the owner | none | Closed (attorney review recorded as complete, publicly verified) | `docs/legal-review-status.md` | none |
| 16 | Descriptive trademark use statement (Section 7) | Legal review | Decided by the owner | none | Closed (attorney review recorded as complete, publicly verified) | `docs/legal-review-status.md` | none |
| 17 | Effect of a grant by an authorized Licensor | Legal review | Decided by the owner | none | Closed (attorney review recorded as complete, publicly verified) | `docs/legal-review-status.md` | none |
| 18 | Decisions A5, A8, C1 to C14 recorded in the decision register | Legal review | Decided by the owner | none | Closed (attorney review recorded as complete, publicly verified) | `docs/decision-register.md` | none |
| 19 | Website `license.novamail.store` (historical: had no DNS record on 2026-12-04 and early 2026-12-05) | Website | Owner designated it official on 2026-12-05 | none (plain HTTP redirect and redeploy from `main` completed 2026-12-05) | Verified 2026-12-05 | `docs/release-readiness.md` gates G and H and the website verification record | Gates G, H Passed |
| 20 | Tag ruleset applied 2026-12-05; code-owner review required since 2026-12-06 (admin bypass); second code owners added to the global rule 2026-12-07, review not yet verified | Repository settings | none | Run the enforcement test with a real review by a second owner (procedure in `docs/release-readiness.md`, "Second Code Owner and Independent Review") | Open (partly applied) | `docs/release-readiness.md` | Gates I, J |
| 21 | Decision 1, false-ownership prohibition | Owner decision | Pending | Owner chooses A, B or C | Pending owner decision | this file | None until amended |
| 22 | Decision 2, attribution scope | Owner decision | Pending | Owner chooses a, b or c | Pending owner decision | this file | None until amended |
| 23 | Decision 4, legal review | Legal review | Owner states the review is complete; attorney named as Caleb Williams (15 years of experience, law firm APEX; publicly verified) | none | Resolved (publicly verified) | `docs/legal-review-status.md` | Gate F Passed |
| 24 | Decision 5, ownership evidence | Ownership evidence | Owner statement of 2026-12-05, publicly verified; documents held by the owner | none | Resolved (publicly verified, recorded 2026-12-06) | `docs/ownership-verification.md` | Gate D Passed (publicly verified) |
| 25 | Decision 6, trademark clearance | Trademark | Publicly verified, recorded 2026-12-05 | none | Resolved (Trademarked; clearance completed and publicly verified) | `docs/trademark-review.md` | Gate E Passed (publicly verified) |
| 26 | Decision 7, website and canonical distribution | Website | Owner designated https://license.novamail.store on 2026-12-05 | Owner confirms the `LICENSE` on `main` stays controlling | Resolved for the location | website verification record | Gates G, H Passed |
| 27 | Decision 8, release authorization | Release | Given 2026-12-05 (publicly verified, `phonemsg-01M94BX0CMBJYA99ZSQX75831Y`) | none | Resolved (publicly verified) | tag `nasl-1.0` and the GitHub release | Gate J Passed |
| 28 | Confidential handling for lawyer requests | Documentation | Owner stated the official licensing contact osh@novamail.store (2026-12-05) | Owner confirms whether it may receive confidential requests | Open owner decision (confidential handling only) | delivery not tested; public profile lists no email | None for NASL 1.0 as released |
| 29 | Nova's standing under the display condition | Documentation | none | none | Not established by the LICENSE text, no claim made | LICENSE Section 4(e) text | none |
| 30 | Plain HTTP redirect to HTTPS and redeploy of the site from `main` (historical: plain HTTP answered 200 with no redirect and the mirror carried earlier wording) | Website | none | none (both completed 2026-12-05, verified by direct requests) | Resolved 2026-12-05 | website verification update record | None for NASL 1.0 as released |
| 31 | Version identity of `LICENSE` on `main` versus the released 1.0 text (one sentence removed in Round 25) | Release integrity | Decided 2026-12-06: preserve NASL 1.0, restore `main` to the released text | Website redeploy from the restored `LICENSE` (separate authorization) | Resolved (owner decision); website refreshed 2026-12-07 (latest: Worker version 8383abed, re-read 2026-12-07 06:52 UTC) | `docs/versioning.md`, `docs/legal-review-status.md`, `LICENSE` | None on the published release |
