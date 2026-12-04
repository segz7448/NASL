# Legal review checklist for NASL 1.0

For the qualified intellectual property lawyer reviewing NASL 1.0 before
any official release. Each item names the section to read and the
question to answer. Nothing in the project claims this review has
happened.

## Identity and ownership

- [ ] License title and placeholder: does the top copyright line read
      correctly as an adopter placeholder, with no suggestion that
      adopters own the NASL text? (LICENSE header, Appendix)
- [ ] Who owns the copyright in the NASL text itself, and may others
      copy the license text to adopt it? (open issue 1)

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
- [ ] Governing law and venue: recommend adding, or confirm omission is
      acceptable?
- [ ] Anything in the README or docs that contradicts the LICENSE?

## Document copyright and Section 6

- [ ] Does the final LICENSE section (document copyright, verbatim
      reproduction permission, no alteration, no trademark grant) work
      as intended, once the owner is confirmed?
- [ ] Does the rewritten Section 6 last sentence avoid giving Nova, the
      Licensor, or Contributors any ownership of adopters' software?
