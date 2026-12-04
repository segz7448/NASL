# Legal review findings: clause-by-clause drafting review

This is a drafting review by the project, not legal advice and not legal
review. It does not claim the license is enforceable or approved. Each
finding gives: section, problem, why it matters, proposed correction,
whether it can be fixed editorially, whether an explicit policy decision
is needed, and whether qualified counsel must review.

Status values: **Corrected** means the text was changed in this draft;
the change still needs counsel review where marked.

## A. Licensor, ownership, contributions (Sections 1, 2, 5, 6)

| ID | Section | Problem | Why it matters | Correction | Editorial? | Policy decision? | Counsel? | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A1 | 1 | "Licensor" covered the owner or an authorized entity, but other sections treated every Licensor as the owner. | An agent could be read as owning, or granting rights it does not own. | Added "Copyright Owner" as a defined term; Licensor is the Copyright Owner or its authorized grantor, and acquires no ownership by acting as Licensor. | Yes | No | Confirm | Corrected |
| A2 | 2 | Grant by each Contributor was not limited to rights it owns or may license; the final paragraph spoke of "their own Work". | Overbroad grant; implied agent ownership. | Grant is "under the copyright rights that Contributor owns or is legally authorized to license"; authorized-representative grants are preserved; agent grants no rights it lacks. | Yes | No | Confirm that the grant by an authorized representative is effective as the owner's grant | Corrected |
| A3 | 2 | Grant said "irrevocable" while Section 11 terminates rights on violation. | Internal contradiction. | Added "(except as stated in Section 11)". | Yes | No | Confirm | Corrected |
| A4 | 5 | Section said "You retain copyright ownership of Your Contributions", assuming every submitter owns it. | Employees, contractors, and representatives submit work they do not own. | Rewritten: the grant covers only rights the submitter owns or may license; the Copyright Owner keeps ownership; no assignment unless a separate signed writing expressly says so. | Yes | No | Confirm | Corrected |
| A5 | 5 | The text does not require the submitter to represent that it owns or may license what it submits. | Without it the project has no stated assurance of authority. | Not added. | No | **Yes**: whether to add a representation, which creates an obligation | Yes | Open |
| A6 | 6 | "The Licensor retains ownership of the original Work." | An authorized agent does not own the Work. | The Copyright Owner of the Work retains the rights it owns; an authorized Licensor does not acquire ownership. | Yes | No | Confirm | Corrected |
| A7 | 1 | "Contributor" included Licensor and anyone on whose behalf a Contribution was received, without limit on ownership. | Same ownership confusion. | Added: being a Contributor does not make a person the Copyright Owner; grants extend only to rights owned or authorized. | Yes | No | Confirm | Corrected |
| A8 | 2, 11 | Section 2 allows sublicensing, but Section 11 and the guides treat recipients as receiving rights under the License from the owners. | Unclear whether recipients are sublicensees or direct licensees; this affects termination. | Not changed. | No | **Yes** | Yes | Open |

## B. Document copyright (final section)

| ID | Section | Problem | Why it matters | Correction | Editorial? | Policy decision? | Counsel? | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| B1 | End notice | Notice wording did not match the required form. | Policy statement must be exact. | Now reads "Copyright © 2026 [ACTUAL COPYRIGHT OWNER - TO BE CONFIRMED BEFORE OFFICIAL RELEASE]. All rights reserved." plus the required protection, verbatim reproduction, and no-alteration statements. Explanatory paragraphs kept. | Yes | No | Yes | Corrected |
| B2 | End notice | "All rights reserved" sits beside a broad reproduction permission. | Possible reading that the permission is narrower than intended. | Permission is stated expressly and the software permissions are stated to be separate. Added that reproduction permission is not permission to modify licensed software. | Partly | No | Yes | Corrected, review |
| B3 | End notice | Adopters copying the text verbatim also copy the owner placeholder. | Published text must show the real owner. | Placeholder must be replaced before official release; tracked in `docs/ownership-verification.md`. | No | Owner must confirm | Yes | Open |
| B4 | End notice | No governing statement on how to treat the filled-in adopter placeholders. | Could be called modification. | Existing text already says filling the placeholders is expected and not a modification. | Yes | No | Confirm | Kept |

## C. Rest of the license

| ID | Section | Problem | Why it matters | Correction | Editorial? | Policy decision? | Counsel? | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| C1 | 3 | Patent grant and retaliation: trigger is filing a claim, cross-claim, or counterclaim; termination date is the filing date; scope is the Work in suit. "Work" and "entity" are broad, and the "Legal Entity" definition covers affiliates. | A suit by an affiliate may or may not trigger termination; unclear if the "Work" in suit includes related versions. | Not changed. | No | Yes | Yes | Open |
| C2 | 3, 11 | Section 3 calls the patent license irrevocable "except as stated in this section", while Section 11 terminates "the rights granted" on violation and then says patent termination under Section 3 is governed by that section alone. | Unclear whether a Section 4 violation ends the patent license. | Not changed. | No | **Yes**: whether violation of Section 4 should affect patent rights | Yes | Open |
| C3 | 4 | Hosted or SaaS provision "does not by itself distribute copies". | Whether providing a service is distribution varies by law; the license cannot make it so by statement alone. | Kept. Docs state only what the text says and do not promise that SaaS has no obligations beyond Section 4. | No | No | Yes | Open |
| C4 | 4 | Notices obligations (c) and (d) depend on a "Source form" and a NOTICE file. | Proportionality and workability for binary-only distribution. | Not changed. | No | No | Yes | Open |
| C5 | 2 | Sentence that exercising rights needs no additional permission sits beside conditions in Sections 4 and 11. | Could be read as removing the conditions. | Not changed; the grant is stated to be "subject to the terms and conditions". | Possibly | No | Confirm | Open, low |
| C6 | 2 | Third-party materials were not addressed. | Users could assume NASL covers dependencies. | Added "Third-party materials" paragraph: their own licenses continue to apply and the License grants no rights in them. | Yes | No | Confirm | Corrected |
| C7 | 7 | Trademark section permits use "in describing the origin of the Work", which may not clearly cover the adopter statement "Licensed under NASL". | Adopters need a clear safe statement. | Not changed. | No | **Yes** | Yes | Open |
| C8 | 8 | Warranty disclaimer is "to the fullest extent permitted by applicable law" with a consumer-protection saving sentence. | Some jurisdictions limit disclaimers. | Kept. | No | No | Yes | Open |
| C9 | 9 | Limitation of liability follows Apache wording ("deliberate and grossly negligent acts"), limited to Contributors. | Enforceability varies; scope of protected persons (NASL authors, authorized Licensor who is not a Contributor under the definition) is unclear. | Not changed. | No | Yes | Yes | Open, flagged |
| C10 | 10 | Offering warranty requires indemnifying all Contributors. | May deter adopters offering support. Taken from Apache. | Not changed. | No | Yes | Yes | Open |
| C11 | 11 | 30-day cure runs from when You "become aware", which is subjective; rights terminate on the violation date and are reinstated as of the cure date, leaving a gap in which use is unlicensed. | Proof of awareness and effect on activity during the gap. | Not changed. The gap is stated openly. | No | **Yes** | Yes | Open |
| C12 | 11 | Survival list names Sections 1, 6, 7, 8, 9, 10, and 11 but not 5 or the third-party paragraph in Section 2. | Possibly intended. | Not changed. | No | Yes | Yes | Open, low |
| C13 | none | No governing law or venue clause. | Matches MIT and Apache practice, but may be a gap. | Intentionally not added. Selecting a jurisdiction needs authorization. | No | **Yes** | Yes | Open |
| C14 | all | International application: moral rights, statutory warranties, non-waivable liability, perpetual irrevocable grants, and "work made for hire" concepts differ by jurisdiction. | Provisions may not work as written everywhere. | None. Needs jurisdiction-specific review. | No | Yes | Yes | Open |
| C15 | all | Compatibility with other licenses is not assessed. | Adopters may combine code under incompatible terms. | Documents state that compatibility must be assessed individually and that none is claimed. | Yes (docs) | No | Yes for any claim | Corrected in docs |

## Reconciliation against the current LICENSE

Each open finding was re-read against the `LICENSE` at the audit commit
(see [full-repository-audit.md](full-repository-audit.md)). Allowed
statuses: CORRECTED IN DRAFT, VERIFIED INTERNALLY, OWNER DECISION
REQUIRED, EXTERNAL EVIDENCE REQUIRED, COUNSEL REVIEW REQUIRED, CLOSED
(only with closure evidence). No finding is CLOSED. "Verified" below
means the project re-read its own text. It is not legal review.

| ID | Current status | What the current text shows | Next step |
| --- | --- | --- | --- |
| A1 to A4, A6, A7 | CORRECTED IN DRAFT | The defined term "Copyright Owner" and the limiting sentences are present in Sections 1, 2, 5 and 6. | Counsel confirmation. |
| A5 | OWNER DECISION REQUIRED | Section 5 has no representation. | [Decision register](decision-register.md), A5. |
| A8 | OWNER DECISION REQUIRED, COUNSEL REVIEW REQUIRED | Section 2 grants "to You" and lists "sublicense". Section 11 protects compliant recipients. | A8 in [license-analysis.md](license-analysis.md). |
| B1, B2 | CORRECTED IN DRAFT | Notice and reproduction wording present at the end of `LICENSE`. | Counsel confirmation. |
| B3 | EXTERNAL EVIDENCE REQUIRED | Owner placeholder still in `LICENSE`. | [Ownership verification](ownership-verification.md). |
| B4 | VERIFIED INTERNALLY | The text says filling the placeholders is not a modification. | None. |
| C1 | COUNSEL REVIEW REQUIRED | Trigger and scope as described in the finding. Unchanged. | Decision register C1. |
| C2 | OWNER DECISION REQUIRED, COUNSEL REVIEW REQUIRED | Unchanged. | Decision register C2. |
| C3 | COUNSEL REVIEW REQUIRED | Hosted-provision sentence unchanged. Examples written. | Section 4 examples in the analysis. |
| C4 | COUNSEL REVIEW REQUIRED | 4(c) is limited to Source form of Derivative Works. Examples written. | Section 4 examples in the analysis. |
| C5 | VERIFIED INTERNALLY | Section 2 opens "Subject to the terms and conditions of this License", so the no-extra-permission sentence is qualified. | Counsel may still prefer a clearer sentence. |
| C6 | CORRECTED IN DRAFT | Third-party paragraph present in Section 2. | None. |
| C7 | OWNER DECISION REQUIRED, COUNSEL REVIEW REQUIRED | Section 7 has no express permission for the adopter statement. | Decision register C7. |
| C8 | COUNSEL REVIEW REQUIRED | Unchanged. | Jurisdiction review. |
| C9 | OWNER DECISION REQUIRED, COUNSEL REVIEW REQUIRED | Section 9 names Contributors only. | Decision register C9. |
| C10 | OWNER DECISION REQUIRED, COUNSEL REVIEW REQUIRED | Apache indemnity condition kept. | Decision register C10. |
| C11 | OWNER DECISION REQUIRED, COUNSEL REVIEW REQUIRED | Timeline in the analysis shows the gap. | Decision register C11. |
| C12 | OWNER DECISION REQUIRED | Survival list is 1, 6, 7, 8, 9, 10, 11. | Decision register C12. |
| C13 | OWNER DECISION REQUIRED, COUNSEL REVIEW REQUIRED | No governing law. No jurisdiction invented. | Decision register C13. |
| C14 | COUNSEL REVIEW REQUIRED | No analysis by jurisdiction exists. | Counsel. |
| C15 | CORRECTED IN DRAFT | Docs claim no compatibility. | None. |

## What this review cannot settle

Enforceability, jurisdiction-specific effect, and the adequacy of any
clause need a qualified lawyer. Automated validation checks wording
consistency only (`docs/validation.md`).
