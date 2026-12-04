# License analysis: worked explanations and decision notes

This is a drafting aid by the project. It is not legal advice, not legal
review, and not a statement that any clause is enforceable. It explains
what the current `LICENSE` text says and sets out options for the open
decisions. It changes no operative text. Every recommendation here
needs owner approval and counsel review before it is acted on. The
decision register is in [decision-register.md](decision-register.md).

## Contents

- [A8: direct license or sublicensing](#a8-direct-license-or-sublicensing)
- [Section 3 clause by clause (C1, C2)](#section-3-clause-by-clause-c1-c2)
- [Section 4 examples (C3, C4)](#section-4-examples-c3-c4)
- [A5: representation of ownership or authority](#a5-representation-of-ownership-or-authority)
- [C7: the adopter statement and Section 7](#c7-the-adopter-statement-and-section-7)
- [C9 and Section 10](#c9-and-section-10)
- [Section 11 timeline (C11, C12)](#section-11-timeline-c11-c12)
- [Governing law and international issues (C13, C14)](#governing-law-and-international-issues-c13-c14)

## A8: direct license or sublicensing

What the text says today. Section 2 says each Contributor "hereby
grants to You" the copyright license, and the license includes the
right to "sublicense". Section 11 says a violator's rights terminate
and that a recipient who received the Work from a violator "under this
License" keeps its rights while it complies. The text does not say
whether a downstream recipient receives its rights directly from the
Contributors or as a sublicensee of the person it got the Work from.

| | Approach A: direct license | Approach B: sublicensing chain |
| --- | --- | --- |
| Idea | Every recipient gets a license straight from each Contributor, as the Section 2 wording reads. | Each distributor sublicenses to the next recipient. |
| Effect of an intermediate violator's termination | Does not reach downstream recipients, matching Section 11, second paragraph. | A sublicense normally depends on the sublicensor's rights, so termination could cut off downstream recipients unless the text says otherwise. |
| Fit with current text | Good. Section 2 grant language and Section 11 survival of recipients are consistent with it. | Poor. The Section 11 recipient protection would need rewriting. |
| Clarity for adopters | A recipient can look to the Contributors' grant. | A recipient depends on a chain of grants it cannot see. |
| Cost | May need an added sentence saying that the sublicense right does not make recipients depend on the sublicensor. | Larger redrafting, new termination rules. |

Recommendation (project, not final): Approach A. It matches the current
grant wording and Section 11. The remaining ambiguity is the word
"sublicense" in Section 2, which counsel could address. No text is
changed here. The final choice belongs to the owner and counsel.

## Section 3 clause by clause (C1, C2)

| Clause (in order) | What it says | Open point |
| --- | --- | --- |
| Grant | Each Contributor grants You a perpetual, worldwide, non-exclusive, no-charge, royalty-free, irrevocable (except as stated in the section) patent license to make, have made, use, offer to sell, sell, import and otherwise transfer the Work. | None beyond counsel confirmation. |
| Scope | Only patent claims licensable by that Contributor that are necessarily infringed by its Contribution alone or combined with the Work it was submitted to. | Matches the Apache 2.0 structure. |
| Ownership limit | A Contributor grants only claims it owns or has authority to license. | Counsel to confirm it does not narrow the Apache-style grant. |
| Trigger | Instituting patent litigation, including a cross-claim or counterclaim, alleging the Work or a Contribution in it infringes. Instituted when You file the claim. | C1: "You" and "entity" are broad, and "Legal Entity" includes affiliates. Whether an affiliate's suit triggers termination is not stated. |
| Effect | Patent licenses to You for that Work end on the filing date. | C1: whether "that Work" includes other versions is not stated. |
| Defense carve-out | Defending a claim is not instituting litigation. | None. |
| Limits | Applies to patent licenses only and to the Work in suit. Does not end the copyright license in Section 2. | None. |
| Relation to Section 11 | Separate from Section 11, no cure period. | C2: a Section 4 violation ends "the rights granted" under Section 11, but the patent license says it is irrevocable except as stated in Section 3. Whether a Section 4 violation ends the patent license is not clear. |

This note does not broaden or narrow patent termination. Options for C1
and C2 are in the decision register.

## Section 4 examples (C3, C4)

These examples apply the text as written. They do not promise that a
court would agree.

| Situation | What Section 4 requires on the text |
| --- | --- |
| Source distribution, unmodified | Give the recipient a copy of the License (4a). Keep notices (4c applies to Derivative Works; an unmodified copy should keep its files as they are). Include NOTICE if the Work has one (4d applies to Derivative Works you distribute). |
| Source distribution, modified | 4a copy of the License. 4b prominent notice in each file you changed. 4c keep copyright, patent, trademark and attribution notices in the Source form. 4d carry the NOTICE attributions that still apply. |
| Binary distribution | The text says 4a applies to copies in Source or Object form, so the recipient must get the License text, for example in an about screen, a `licenses` folder or the installer. 4c is limited to the Source form of Derivative Works, so a binary-only product has no stated duty to reproduce source notices. 4d allows the NOTICE text to appear in documentation or a display where notices normally appear. C4 asks whether this split is workable. |
| Embedded device or firmware | Same as binary. The License copy and applicable NOTICE text must reach the recipient in some form the recipient can read, such as printed material, an on-device screen or a download link in the manual. Whether a link alone is enough is not answered by the text (C4). |
| Hosted or SaaS | Section 4 says providing the Work as a hosted, managed or SaaS offering "does not by itself distribute copies" and does not by itself trigger 4a. If you also ship a client, an SDK or a downloadable bundle, those copies are distributed and 4 applies to them. Whether a given service counts as distribution depends on the applicable law, and a license statement may not settle that (C3). Other terms still apply, such as Section 7 on names and Section 3 on patents. |

## A5: representation of ownership or authority

Today Section 5 licenses what a submitter owns or may license, and it
does not ask the submitter to say that it does.

| | Option A: no extra representation (current) | Option B: add a representation |
| --- | --- | --- |
| Text | Unchanged. | Add a sentence: the submitter represents it owns or is authorized to license what it submits. |
| Effect | No new obligation on contributors. Lower friction. | A false statement may give the project a claim against the submitter. Adds an obligation that some contributors will not accept. |
| Risk | The project has no stated assurance of authority. | A representation can be read as a warranty, which sits awkwardly beside the "AS IS" disclaimer in Section 8. |
| Process | None. | Needs wording choice, owner decision, counsel review and a changelog entry. |

Option B is not inserted. Neither option is recommended as final; the
project leans to A for the current draft because B creates an obligation
that only the owner can choose to impose. Owner and counsel decide.

## C7: the adopter statement and Section 7

Question: is "Licensed under the Nova All-purpose Software License
(NASL), Version 1.0." clearly permitted?

Section 7 says no permission is granted to use the names "Nova", "Nova
All-purpose Software License" and "NASL" "as a product brand", except
"as required for reasonable and customary use in describing the origin
of the Work and reproducing the content of the NOTICE file". The
statement names the license, and the Appendix itself tells adopters to
use it. Reading the Appendix and Section 7 together, the statement is
very likely intended to be allowed. The text does not say so in terms.
That gap is the finding. Option 1: leave as is and have counsel confirm.
Option 2: add a short sentence permitting the statement that a work is
licensed under the NASL. Not changed here. Owner decision and counsel
review needed.

## C9 and Section 10

Section 9 follows Apache wording ("deliberate and grossly negligent
acts") and protects Contributors. Open points: whether the Licensor who
is not a Contributor is covered, whether NASL authors are covered, and
how far the exclusion works in each jurisdiction. Section 10 lets a
distributor offer paid support if it indemnifies every Contributor. That
is the Apache term. It may discourage commercial support offers, and the
second sentence added here says offering terms does not bind other
Contributors. Options: keep the Apache wording for familiarity, or
redraft. No change is made. Owner decision and counsel review needed.

## Section 11 timeline (C11, C12)

Illustration only. A distributor ships a product without the License copy
(a Section 4a violation).

| Day | Event | Rights |
| --- | --- | --- |
| 0 | Violation begins. | Rights terminate automatically as of day 0. Use after this is not licensed. |
| 10 | The distributor becomes aware. | The 30-day window starts. Rights stay terminated. |
| 25 | Cure: the distributor ships the License copy. | Rights are reinstated as of day 25. Days 0 to 25 remain a period without license. |
| 40 | End of window (day 10 plus 30). | If cured by now, rights are reinstated as in the row above. |

No-cure path: same facts, but no cure by day 40. Rights remain terminated
and new use needs a new grant from the relevant Copyright Owners.

Points the text leaves open (C11): proof of awareness, and a violator who
never becomes aware (the window never starts). C12: the survival list in
the last paragraph names Sections 1, 6, 7, 8, 9, 10 and 11, and not
Section 5 or the third-party paragraph in Section 2. Whether that is
intended is for the owner and counsel.

## Governing law and international issues (C13, C14)

The license has no governing law or venue clause, as with MIT and
Apache 2.0. Options: (1) leave none and let general conflict rules
decide; (2) choose a jurisdiction and venue; (3) choose no venue but add
a severability clause. This note invents no jurisdiction. Selecting one
needs the owner, who has not named one, and counsel in that place. The
location of the owning entity is unknown until the ownership evidence in
[ownership-verification.md](ownership-verification.md) is collected.

International points for counsel (C14): moral rights, statutory
warranties and non-waivable liability, whether perpetual irrevocable
grants are valid in each place, whether termination rules are mandatory
locally, and "work made for hire" concepts that exist only in some
systems. No provision is claimed to work in every jurisdiction.
