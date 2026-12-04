# Open issues for NASL 1.0

The full-name question is resolved: the official name is the **Nova
All-purpose Software License (NASL)**. The reproduction-permission and
copyright-owner policy is also decided (item 1). The owner has decided the license drafting questions A5, A8 and C1 to C14, including the governing-law decision. C15 remains the separate compatibility finding and is not part of those decisions. C16 is the owner-confirmed decision that the repository's other files are licensed under NASL itself. C17 and C18 (owner-decided 2026-12-04) make the Nova identity display a binding license condition. Items that remain open concern evidence, legal review, enforceability, trademark clearance and the website. Nothing here invents legal facts. Clause-level detail
is in `docs/legal-review-findings.md`.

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
20. **Branch protection, tag protection and second reviewer.** The `protect-main` ruleset is active (pull request, 0 approvals, `validate` check, no force push, no deletion). No tag ruleset exists. No second reviewer is configured; one for `LICENSE` is recommended (`docs/release-readiness.md`).
