# Open issues for NASL 1.0

The full-name question is resolved: the official name is the **Nova
All-purpose Software License (NASL)**. The reproduction-permission and
copyright-owner-intent policy is also decided (item 1). The issues below
remain open, and nothing here invents legal facts. Clause-level detail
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

14. **Sublicense versus direct license.** Section 2 permits sublicensing,
    while Section 11 and the guides treat recipients as holding rights
    under the License. Owner decision and legal review needed
    (`docs/legal-review-findings.md` A8).
15. **Patent rights after a Section 4 violation.** Whether violating the
    conditions should end the patent license is not clearly decided
    (finding C2).
16. **Descriptive trademark use.** Whether "Licensed under NASL" is
    clearly permitted under Section 7 (finding C7).
17. **Authorized-agent grant effect.** Counsel should confirm that a
    grant by an authorized Licensor is effective as the Copyright Owner's
    grant (finding A2).

## Added by the full repository audit

18. **Decision register.** A5, A8 and C1 to C14 are decided by owner
    declaration and recorded in `docs/decision-register.md`, except C13
    (governing law and venue): the owner chose United States law. Section 12
    holds Delaware law and courts, as the owner decided. None has had legal review.
19. **Website verification.** The official website did not resolve in
    DNS when checked on 2026-12-04 (`docs/release-readiness.md`, gate G).
20. **Branch protection and second reviewer.** Not verifiable without
    repository admin access; a second reviewer for `LICENSE` is
    recommended (`docs/full-repository-audit.md`).
