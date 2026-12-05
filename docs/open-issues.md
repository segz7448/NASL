# Open issues for NASL 1.0

The full-name question is resolved: the official name is the **Nova
All-purpose Software License (NASL)**. The reproduction-permission and
copyright-owner policy is also decided (item 1). The owner has decided the
license drafting questions A5, A8 and C1 to C14, including the governing-law
decision. C15 is a separate compatibility finding and is not an owner
decision. C16 is the owner-confirmed decision that the repository's other
files are licensed under NASL itself. C17 and C18 (owner-decided 2026-12-04)
make the Nova identity display a binding license condition. Items that
remain open concern evidence, legal review, enforceability, trademark
clearance and the website, plus the pending owner decisions listed under
"Pending owner decisions (recorded 2026-12-05)" below: Decisions 1 and 2
(whether to propose a false-ownership prohibition, and the attribution scope)
and Decisions 4 to 8 (legal review, ownership evidence, trademark clearance,
website and canonical distribution, release authorization). None of them is
answered here. Nothing here invents legal facts. Clause-level detail is in
`docs/legal-review-findings.md`.

## Ownership and authority

1. **Confirmation of ownership of the NASL license text.** Decided
   policy: the NASL text is protected by copyright; Nova Inc. is the
   intended copyright owner by the owner's declaration (not independently verified); verbatim reproduction of the complete,
   unchanged text is permitted for adoption; altered versions cannot be
   presented as the official NASL; no trademark rights are granted.
   Still open: independent evidence of ownership, the registered legal
   name, and the ownership basis (employment, work made for hire,
   assignment, or other). The LICENSE names Nova Inc. on the owner's
   declaration only. See
   `docs/ownership-verification.md`.
2. **Legal identity of the publishing entity.** "Nova Inc." is the
   owner-declared name. The registered legal entity behind it is not verified.
3. **Authority to publish and maintain NASL.** The project owner role is
   defined in `docs/project-governance.md`, but the person or entity
   behind that role is not yet recorded.

## Legal review items

4. **Trademark and name clearance.** A preliminary web search on
   2026-12-04 found conflicts for "NASL" held by another owner in other
   goods, and was inconclusive for "Nova" and the full name. No official
   register search was run. Section 7 reserves the names but claims no
   registration. Professional clearance is needed before a public
   release (`docs/trademark-review.md`).
5. **Patent clause review.** Section 3 follows the Apache 2.0 structure
   with an added ownership-limit sentence and a defined trigger. A lawyer
   should confirm the clarifications do not narrow or widen the grant
   unintentionally.
6. **Contribution provision review.** Section 5 is drafted as a license,
   not an assignment, and recognizes that submitters may be employees,
   contractors, or representatives who do not own what they submit. A
   lawyer should confirm it cannot be read as a CLA or a transfer. Policy
   decision: whether to require submitters to represent that they own or
   may license their contribution.
7. **Termination and cure review.** Section 11 is new drafting (no direct
   model in MIT or Apache 2.0). The 30-day cure measured from awareness,
   and reinstatement as of the cure date, need legal review.
8. **Warranty and liability review.** Sections 8 and 9 are limited "to the
   fullest extent permitted by applicable law". Enforceability varies by
   jurisdiction; Section 9 in particular is flagged for legal review.
9. **Governing law and venue.** Section 12 now states Delaware and United States federal law, as the owner decided. The owner may change it.
10. **International enforceability.** No jurisdiction-by-jurisdiction
    analysis has been done. No provision is claimed enforceable everywhere.

## Ecosystem items

11. **Compatibility with other licenses.** No compatibility analysis (for
    example GPL compatibility) has been done; no compatibility claim is
    made anywhere in the project.
12. **OSI submission.** Not requested, not approved, not claimed. If ever
    pursued, it is a separate owner decision after legal review.
13. **SPDX registration.** Not requested, not assigned, not claimed. Same
    handling as OSI.

## Drafting items added by the Licensor and ownership review

14. **Sublicense versus direct license.** Decided by the owner (A8):
    Section 2 states that each recipient receives the license directly
    from each Contributor. Legal review of the wording is not done
    (`docs/legal-review-findings.md` A8).
15. **Patent rights after a Section 4 violation.** Decided by the owner
    (C2): a Section 4 violation does not by itself end patent licenses,
    which end only under Section 3. Legal review is not done.
16. **Descriptive trademark use.** Decided by the owner (C7): Section 7
    expressly permits the statement "Licensed under the Nova All-purpose
    Software License (NASL), Version 1.0". Legal review is not done.
17. **Authorized-agent grant effect.** Counsel should confirm that a
    grant by an authorized Licensor is effective as the Copyright Owner's
    grant (finding A2).

## Added by the full repository audit

18. **Decision register.** A5, A8 and C1 to C14 are decided by the owner
    and recorded in `docs/decision-register.md`. That includes C13: the
    owner chose Delaware law and exclusive Delaware courts (Section 12).
    None has had legal review, and none is claimed to be enforceable.
19. **Website verification.** The official website did not resolve in
    DNS when checked on 2026-12-04 (`docs/release-readiness.md`, gate G).
20. **Branch protection, tag protection and second reviewer.** The `protect-main` ruleset is active (pull request, 0 approvals, `validate` check, no force push, no deletion). Tag ruleset `protect-release-tags` was applied on 2026-12-05 (restricts creation, update and deletion, no bypass actors); before that none existed. No second reviewer is configured; one for `LICENSE` is recommended (`docs/release-readiness.md`).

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
      approval of exact wording, legal review, a new license version, and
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
    does not block a draft release of the current text, but a later amendment
    would change the text.
22. **Decision 2: attribution scope.** Should attribution requirements apply
    to (a) every fork and redistribution, (b) unmodified and modified
    versions with different notice requirements, or (c) only the notices and
    conditions already specified in each operative license? Option (c) is
    the current state: NASL Section 4 applies to copies a person actually
    distributes and names the notices in 4(a) to 4(e). Option (a) would widen
    the set of people bound and needs exact wording and legal review. Option
    (b) would add a second tier of notice rules, which makes the text longer
    and the compliance test harder for adopters. Each of (a) and (b) is an
    operative text change. Status: PENDING OWNER DECISION.
23. **Decision 4: legal review.** Has qualified independent counsel reviewed
    the final NASL and NSAL operative texts? Not performed. Internal
    engineering review does not substitute. Status: BLOCKED (external).
    Release impact: gate F.
24. **Decision 5: ownership evidence.** Can the owner provide the documents
    establishing Nova's authority to publish and license the materials? None
    has been provided. Status: BLOCKED on the owner. Release impact: gate D.
25. **Decision 6: trademark clearance.** Has the owner obtained trademark
    review or clearance for the names and logos? No record exists. Status:
    BLOCKED. Release impact: gate E.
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
    Owner follow-ups: redirect plain HTTP to HTTPS (it answered 200) and
    redeploy the site from `main` (the mirror still carries earlier wording).
    Release impact: gates G and H are Passed for the draft text.
27. **Decision 8: release authorization.** Has the owner explicitly
    authorized publication of each license version? No. Nothing is published.
    Status: BLOCKED. Release impact: gate J.
28. **Confidential channel for lawyer requests.** The lawyer-request
    procedure uses public GitHub issues. No private channel is verified: the
    repository owner's public GitHub profile lists no email address. The
    owner stated on 2026-12-05 that the official licensing contact is
    osh@novamail.store; delivery was not tested and no mail was sent. The
    framework (Section 10) now names it for requests for official documents.
    Confidential handling stays BLOCKED until the owner confirms in writing
    that the mailbox may receive confidential requests, and `SECURITY.md`
    records the route.
29. **Nova's standing under the display condition.** The framework describes
    Nova's protection of its own materials as a separate matter. Whether Nova
    has any enforceable right regarding the Nova identity display in a
    project that Nova does not own is not established by the LICENSE text and
    has not had legal review. Status: OPEN LEGAL REVIEW. No claim is made.
30. **Website follow-ups.** On 2026-12-05 plain HTTP
    (`http://license.novamail.store/`) answered 200 with no redirect to HTTPS,
    and the mirrored repository pages on the site still carry
    the website wording from before the designation until the site is redeployed from
    `main`. Both are site settings the owner controls. Status: OPEN. Release
    impact: none for the draft text; the site must be refreshed before an
    official release (gates G and H must be re-checked then).

## Issue register

One row per numbered issue. "Owner decision" says whether the owner has
decided it; "none" means no decision is needed or recorded. The detailed
text is in the numbered entries above.

| ID | Problem | Classification | Owner decision | Required action | Status | Evidence | Release impact |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Ownership of the NASL text is owner-declared only | Ownership evidence | Policy decided; evidence not supplied | Supply independent evidence | Open | `docs/ownership-verification.md` | Gate D |
| 2 | Registered legal entity behind "Nova Inc." not verified | Ownership evidence | none | Supply registration details | Open | `docs/ownership-verification.md` | Gate D |
| 3 | Person or entity behind the project owner role not recorded | Governance | none | Record it in project governance | Open | `docs/project-governance.md` | Gate D |
| 4 | Trademark conflicts for "NASL" in a preliminary search | Trademark | Owner declared ownership of names | Professional clearance | Open | `docs/trademark-review.md` | Gate E |
| 5 | Patent clause (Section 3) needs review | Legal review | Decided by owner; not reviewed | Counsel review | Open | `docs/legal-review-findings.md` | Gate F |
| 6 | Contribution provision (Section 5) could be misread as a CLA or transfer | Legal review | Decided; policy on submitter representations open | Counsel review | Open | `docs/legal-review-findings.md` | Gate F |
| 7 | Termination and cure (Section 11) is new drafting | Legal review | Decided; not reviewed | Counsel review | Open | `docs/legal-review-findings.md` | Gate F |
| 8 | Warranty and liability (Sections 8, 9) enforceability varies | Legal review | Decided; not reviewed | Counsel review | Open | `docs/legal-review-findings.md` | Gate F |
| 9 | Governing law and venue (Section 12) | Legal review | Decided: Delaware | Counsel review | Decided, not reviewed | `docs/decision-register.md` C13 | Gate F |
| 10 | International enforceability not analysed | Legal review | none | Counsel analysis | Open | this file | Gate F |
| 11 | No compatibility analysis with other licenses (finding C15, not an owner decision) | Ecosystem | none | Analysis if the owner wants compatibility claims | Open | `docs/legal-review-findings.md` C15 | None for a draft; no claim made |
| 12 | OSI submission not requested | Ecosystem | none | Separate owner decision after legal review | Not started | this file | None |
| 13 | SPDX registration not requested | Ecosystem | none | Same as 12 | Not started | this file | None |
| 14 | Direct license versus sublicense wording (Section 2) | Legal review | Decided (A8) | Counsel review | Decided, not reviewed | `docs/decision-register.md` | Gate F |
| 15 | Patent rights after a Section 4 violation | Legal review | Decided (C2) | Counsel review | Decided, not reviewed | `docs/decision-register.md` | Gate F |
| 16 | Descriptive trademark use statement (Section 7) | Legal review | Decided (C7) | Counsel review | Decided, not reviewed | `docs/decision-register.md` | Gate F |
| 17 | Effect of a grant by an authorized Licensor | Legal review | none | Counsel review | Open | `docs/legal-review-findings.md` A2 | Gate F |
| 18 | Decisions A5, A8, C1 to C14 have no legal review | Legal review | All decided by owner | Counsel review | Decided, not reviewed | `docs/decision-register.md` | Gate F |
| 19 | Website `license.novamail.store` (historical: had no DNS record on 2026-12-04 and early 2026-12-05) | Website | Owner designated it official on 2026-12-05 | Plain HTTP redirect and redeploy from `main` remain with the owner | Verified 2026-12-05 | `docs/release-readiness.md` gates G and H and the website verification record | Gates G, H Passed |
| 20 | Tag ruleset applied 2026-12-05; no second reviewer | Repository settings | none | Owner to decide on a second reviewer and required approvals | Open | `docs/release-readiness.md` | Gates I, J |
| 21 | Decision 1, false-ownership prohibition | Owner decision | Pending | Owner chooses A, B or C | Pending owner decision | this file | None until amended |
| 22 | Decision 2, attribution scope | Owner decision | Pending | Owner chooses a, b or c | Pending owner decision | this file | None until amended |
| 23 | Decision 4, legal review | Legal review | Not performed | Qualified counsel review | Blocked | none exists | Gate F |
| 24 | Decision 5, ownership evidence | Ownership evidence | Not provided | Owner supplies documents | Blocked | none provided | Gate D |
| 25 | Decision 6, trademark clearance | Trademark | Not provided | Owner obtains clearance | Blocked | none provided | Gate E |
| 26 | Decision 7, website and canonical distribution | Website | Owner designated https://license.novamail.store on 2026-12-05 | Owner confirms the `LICENSE` on `main` stays controlling | Resolved for the location | website verification record | Gates G, H Passed |
| 27 | Decision 8, release authorization | Release | Not given | Owner authorizes in writing | Blocked | none | Gate J |
| 28 | Confidential handling for lawyer requests | Documentation | Owner stated the official licensing contact osh@novamail.store (2026-12-05) | Owner confirms whether it may receive confidential requests | Blocked for confidential handling only | delivery not tested; public profile lists no email | None for a draft |
| 29 | Nova's standing under the display condition | Legal review | none | Counsel review | Open legal review | LICENSE Section 4(e) text | Gate F |
| 30 | Plain HTTP answers 200 with no redirect to HTTPS; mirrored pages still carry earlier wording | Website | none | Owner enables the redirect and redeploys the site from `main` | Open | website verification record | None for the draft text |
