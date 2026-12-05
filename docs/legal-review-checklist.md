# Legal review checklist for NASL 1.0

> **Historical working document.** It was written before the attorney review that the owner states is complete and passed (see [legal review status](legal-review-status.md)). Its open-question wording is the record of that earlier stage and does not describe the current status.


For the qualified intellectual property lawyer reviewing NASL 1.0 before
any official release. Clause-level drafting findings are in
`docs/legal-review-findings.md`. Each item names the section to read and the
question to answer. Nothing in the project claims this review has
happened.

## Identity and ownership

- [ ] License title and placeholder: does the top copyright line read
      correctly as an adopter placeholder, with no suggestion that
      adopters own the NASL text? (LICENSE header, Appendix)
- [ ] Nova Inc. as named in the notice: the owner declared Nova Inc. as
      copyright owner of the NASL license document. This is not
      independently verified. Confirm the exact registered legal name
      against the notice before official release.
- [ ] Nova's ownership: confirm that Nova owns the copyright in the
      NASL license document and that the necessary ownership
      documentation is in place.
- [ ] Reproduction permission: review the verbatim reproduction
      permission in the final LICENSE section and its restrictions -
      permission to reproduce and distribute the complete, unchanged
      NASL 1.0 text for adoption, the exclusion of altered versions
      presented as the official NASL, and the statement that no
      trademark rights are granted.
- [ ] Document versus software copyright: confirm the copyright notice
      correctly distinguishes Nova's copyright in the NASL document
      from the copyright of software adopters in their own software.

## Licensor, authority, and ownership (Sections 1, 2, 5, 6)

- [ ] Do the "Copyright Owner" and "Licensor" definitions keep copyright
      ownership and authority to grant clearly separate, and do Sections
      2, 5, and 6 stay consistent with them?
- [ ] Is a grant by an authorized Licensor effective as the Copyright
      Owner's grant, as Section 2 states?
- [ ] Does Section 5 correctly handle submitters who are employees,
      contractors, or representatives, with no unintended assignment?
      Should submitters be required to represent that they own or may
      license a contribution (policy decision)?
- [ ] Is the Section 2 third-party materials paragraph adequate?

## Grants

- [ ] Is the Section 2 copyright grant internally consistent with the
      Definitions (Work, Derivative Works, Contributor)?
- [ ] Does the explicit commercial-permissions paragraph create any
      unintended promise (for example, patent rights beyond Section 3)?
- [ ] Is the Section 3 patent grant limited correctly to claims the
      contributor owns or has authority to license?

## Patent retaliation

- [ ] Is the Section 3 trigger (filing a patent infringement
      claim, cross-claim, or counterclaim; defense excluded) precise and
      enforceable as drafted?
- [ ] Is scoping the termination to patent licenses for the litigated
      work, with the copyright license unaffected, clear and effective?

## Conditions

- [ ] Are the Section 4 conditions workable for source, binary, and
      embedded distribution?
- [ ] Is the hosted-service clarification (SaaS is not distribution)
      consistent with the grant and enforceable?
- [ ] Does Section 4(d) NOTICE handling avoid obligating irrelevant
      notices?

## Contributions and ownership

- [ ] Is Section 5 sufficient as an inbound contribution license, and is
      it clearly not an assignment or CLA?
- [ ] Does Section 6 correctly avoid implying that modifying a work
      transfers ownership of the original?

## Protective provisions

- [ ] Section 8 warranty disclaimer: effective "to the fullest extent
      permitted by applicable law"? Any jurisdiction concerns?
- [ ] Section 9 limitation of liability: **specifically flagged.**
      Enforceability varies by jurisdiction; confirm the savings
      sentence is adequate.
- [ ] Section 10 indemnity-hold-harmless: adequate contributor
      protection?

## Termination

- [ ] Section 11: is automatic termination with a 30-day cure measured
      from awareness workable? Is "become aware" sufficiently
      determinable? Is reinstatement as of the cure date clear?
- [ ] Is the interaction between Section 3 retaliation (no cure) and
      Section 11 (cure) unambiguous?

## Trademark

- [ ] Section 7: does reserving "Nova", "Nova All-purpose Software
      License", and "NASL" conflict with any existing marks? Has
      clearance been run?

## General

- [ ] Any provision unenforceable or unusually risky in major target
      jurisdictions?
- [ ] Governing law and venue: the owner decided Delaware law and
      exclusive Delaware courts (Section 12). Does counsel see any
      problem with that clause for a permissive license?
- [ ] Anything in the README or docs that contradicts the LICENSE?

## Document copyright and Section 6

- [ ] Does the final LICENSE section (document copyright held by Nova,
      verbatim reproduction permission, no alteration, no trademark
      grant) work as intended? Confirm alongside the registered legal
      name behind "Nova Inc." in the notice.
- [ ] Does Section 6 avoid giving Nova, the Licensor, or Contributors
      any ownership of adopters' software, and avoid treating an
      authorized Licensor as the owner?
