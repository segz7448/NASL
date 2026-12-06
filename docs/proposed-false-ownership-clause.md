# Proposed false-ownership and attribution clause (NOT OPERATIVE)

Status: PROPOSAL FOR OWNER APPROVAL. This document is not part of the license. The operative `LICENSE` is unchanged and its SHA-256 is `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`. Nothing here takes effect until the owner approves the exact wording (Decision 1 and Decision 2 in [open issues](open-issues.md)). This is not legal advice and has had no legal review.

## 1. The owner's stated policy

From the owner's directive of 2026-12-05: a person may fork, modify and redistribute another person's project, but must not falsely claim authorship or ownership of the original project. Required copyright and attribution notices must stay intact. A person who creates an original modification may keep ownership of that modification, and that does not transfer ownership of the original project.

## 2. What the current text already says

- Section 4(c) and 4(d): retain copyright, patent, trademark and attribution notices (and NOTICE attributions) in distributed Derivative Works. Section 4(b): modified files carry notices that they were changed.
- Section 6: "Modifying a Work does not by itself give You ownership of the original Work", and each Copyright Owner keeps what it owns.
- Section 11: any failure to meet a condition of the License, including Section 4, ends the rights granted, with reinstatement if cured within thirty (30) days.
- There is no sentence that expressly forbids stating or implying that you wrote or own the original project, and no condition that requires naming the upstream project. A false claim of ownership is therefore a matter of copyright law and other law, and only indirectly a license violation (for example when it comes with removing the notices that 4(c) requires).

## 3. Proposed wording

### 3.1 New Section 4 condition (f), inserted after condition (e)

> (f) You must not state or imply, in any notice, README, documentation, metadata, package listing, website, or other presentation, that You are the author or Copyright Owner of the Work, or of any part of the Work that You did not author or do not own. If You distribute a Derivative Work, You must identify the upstream Work by its name and by the location from which You received it, in a README, NOTICE file, or comparable place that accompanies the Derivative Work. You may state accurately that You authored or own Your own modifications.

The sentence in Section 4 that begins "The conditions above apply to copies that You actually distribute" would also need to say that condition (f) applies to statements You make when You present the Work or a Derivative Work, in the same way the Nova identity display paragraph does. That edit is part of the proposal.

### 3.2 New sentence at the end of Section 6

> Nothing in Section 4(f) prevents You from owning, claiming, or registering copyright in original material that You authored in a modification, or from stating accurately that You authored it. Your ownership extends only to that original material and does not extend to the Work or to material authored by others.

### 3.3 New paragraph in Section 11, after the first paragraph

> A violation of Section 4(f) is a violation under this section and has the same consequences, including automatic termination and the thirty (30) day cure period. To cure a violation of Section 4(f), You must remove or correct the statement that is false or misleading, restore any notices that were removed, and identify the upstream Work as Section 4(f) requires. Termination under this section ends the permissions granted by this License. It does not by itself establish infringement, damages, or any liability. Whether a use after termination infringes copyright is decided under applicable law.

## 4. How the five required distinctions are treated

| Situation | Result under the proposed text | Section |
| --- | --- | --- |
| False ownership of the original work (for example "Copyright (c) Alex" on Jerry's unmodified code, or "I created this project") | Violation of 4(f). Rights end automatically, 30-day cure by correcting the statement | 4(f), 11 |
| Legitimate ownership of original modifications (for example "Modifications Copyright (c) Alex" on files Alex wrote) | Allowed. Not a violation. Alex owns the original material only | 6, 4(f) last sentence |
| Removal of required copyright, patent, trademark or attribution notices | Already a violation of 4(c) or 4(d) today. Unchanged. Same termination and cure | 4(c), 4(d), 11 |
| Failure to identify the upstream project in a distributed Derivative Work | New violation of 4(f) second sentence. Cure by adding the upstream name and location | 4(f), 11 |
| Accurate attribution of contributors | Required only where a retained notice or NOTICE entry names them (4(c), 4(d)). Not naming a person who has no such notice is not a violation. Falsely naming or crediting someone as an author is a false statement under 4(f) | 4(c), 4(d), 4(f) |

Not every failure to mention a person is a license violation, copyright infringement, or a crime. The proposal makes no such claim and Section 11 says termination alone establishes no liability.

## 5. Legal consequences and risks (for the owner and counsel)

1. This adds a new operative condition to NASL. Adopters and downstream recipients would be bound by it. It is not a clarification of the old text.
2. Because Section 11 ties termination to every condition, a false-ownership statement would end the violator's license, and later use of the Work could then be unlicensed. A copyright owner could then rely on infringement claims in addition to the license. Whether and how a court would treat a given breach (condition or covenant) is a legal question this document does not answer.
3. Condition (f) binds the person who makes the statement, not Nova. Nova does not enforce it for adopters (see the [support framework](support-and-enforcement-framework.md)).
4. "Imply" is broad. Counsel should decide whether to keep it, because it makes the boundary less certain for adopters.
5. NASL 1.0 was a draft when this proposal was written and has since been released (tag `nasl-1.0`, 2026-12-05). The released `LICENSE` must not change. Adopting this clause would need a new version (for example 1.1) with an explicit owner decision, a new SHA-256 and a changelog entry. The text must not change silently while the record says it is unchanged.
6. NSAL has its own text, which already treats a false ownership claim as a material breach (NSAL Sections 4.1 and 9.1). A NASL clause should express the same policy without copying NSAL's commercial terms. NSAL is in a separate repository and is not changed here.

## 6. If the owner approves

Update together, in one change: `LICENSE` and its recorded SHA-256 everywhere it appears, `docs/versioning.md`, `docs/decision-register.md`, `CHANGELOG.md`, `docs/license-analysis.md`, the support framework and FAQ, the validator checks and the regression fixtures (positive and negative), the website mirror and `verify.json`, and the verification records. Then run the full validation again.

Decision 1 and Decision 2 remain PENDING OWNER DECISION. Nothing in this proposal has been applied.
