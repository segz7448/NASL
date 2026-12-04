# Validation report, NASL 1.0 draft (2026-12-04)

This report replaces the earlier drafting self-check after the master
implementation pass. It separates automated checks, manual drafting
checks, independent research, and legal review. None of it is legal
approval, and nothing here claims legal review has occurred.

## 1. Automated checks (tools/validate.sh)

56 checks, all passing on the final project and on a clean extracted
copy of the delivered archive:

- Required files and directories exist and are non-empty (28 checks).
- License identity: LICENSE names the Nova All-purpose Software License
  (NASL), identifies Version 1.0, carries the adopter placeholder, has
  11 sections, and has the adoption appendix.
- Single controlling license: no competing root license files.
- Reference integrity: MIT.txt and Apache-2.0.txt SHA-256 checksums
  match references/SOURCES.md; both files verified as the genuine
  texts.
- Naming and version consistency: NASL is never expanded with the NSAL
  name; README states draft status and disclaims OSI approval and SPDX
  identifiers; no file states that NASL holds OSI approval; all four templates
  carry the official name and the placeholder.
- All relative Markdown links resolve.
- Final draft corrections (10 checks): document copyright section with a
  confirm-owner placeholder; verbatim-reproduction permission; exclusion
  of altered documents presented as official; no trademark grant; Section
  6 wording (no ownership transfer, no cite of Section 5, contributing is
  not an assignment); Section 3 trigger is filing and the filing date is
  the termination date; no document still describes the trigger with the superseded wording.
  These match exact wording in the LICENSE and are not a legal opinion.

What a green run proves: structural and consistency facts. What it does
not prove: legal correctness, enforceability, or review.

## 2. Manual drafting checks (this pass)

| Check | Result | Notes |
| --- | --- | --- |
| MIT and Apache reference texts compared against the draft | Done | Provision-by-provision map in docs/comparison.md. |
| Combined provisions do not contradict | Pass | Grants (2, 3) are broad; conditions (4) limit redistribution only; retaliation (3) is scoped to patent licenses, so it cannot conflict with the copyright grant; termination (11) references the conditions and adds none. |
| Patent grant clear | Pass | Who grants (each Contributor), what (make, have made, use, offer to sell, sell, import, transfer), which claims (owned or controlled, necessarily infringed by the Contribution alone or with the Work). |
| Patent retaliation precise | Pass | Trigger defined (filing a patent claim, cross-claim, or counterclaim; defense excluded); scope (patent licenses, litigated Work only); date (filing); copyright unaffected; no cure. |
| Redistribution and attribution | Pass | Section 4 (a)-(d); SaaS-is-not-distribution clarification; irrelevant-notice exclusion in (c) and (d). |
| Commercial permissions | Pass | Section 2 lists commercial, proprietary, paid, enterprise, integration, hosting, managed, SaaS, commercial redistribution and modification; royalty-free; no field-of-use restrictions. |
| No accidental copyleft or disclosure duty | Pass | Section 4 final paragraphs: different terms allowed for modifications and the whole derivative; no publication duty; no source-disclosure duty; original Work portions remain under NASL. |
| Contribution is a license, not assignment | Pass | Section 5 states it; CONTRIBUTING.md matches; no CLA or relicensing rights claimed. |
| Ownership | Pass | Section 6: no transfer; modifying a Work does not transfer the original; adopters keep their own software. |
| Trademark | Pass | Section 7 reserves Nova/NASL names, claims no registration, allows ordinary attribution. |
| Warranty and liability | Pass with flag | Sections 8-10 consistent; Section 9 flagged for legal review (docs/legal-review-checklist.md). |
| Termination and cure internally consistent | Pass | Rights terminate on violation; cure window is not continued rights; reinstatement as of cure date; downstream recipients unaffected; Section 3 excluded from cure; survival list matches numbering. |
| README matches LICENSE | Pass | Commercial list, patent summary, 30-day cure, and adoption steps checked against Sections 2, 3, 11, and the Appendix. |
| Templates match Appendix | Pass | Same boilerplate wording, wrapped per comment style. |
| Termination explanations match Section 11 | Pass | README and FAQ describe termination-on-violation plus cure-to-reinstatement, not continued rights. |
| No document describes NASL as MIT, Apache, or a dual license | Pass | Only disclaimers; validator guards the NSAL-name confusion. |
| One licensing path only | Pass | No alternatives, options, or elections anywhere in the text. |

## 3. Independent research

- MIT text retrieved from https://opensource.org/license/mit and
  Apache 2.0 text from https://www.apache.org/licenses/LICENSE-2.0.txt
  on 2026-12-04; both preserved unchanged with SHA-256 checksums in
  references/SOURCES.md.
- The Apache Software Foundation's reuse permission for its license
  text, and the requirement that a modified license not be represented
  as the Apache License, are reflected in the root NOTICE.
- No other external legal research is claimed.

## 4. Legal review

Not performed. NASL 1.0 remains a draft. The questions a qualified
intellectual property lawyer must answer are in
docs/legal-review-checklist.md; unresolved legal matters are in
docs/open-issues.md. Section 9 (limitation of liability) is
specifically flagged.
