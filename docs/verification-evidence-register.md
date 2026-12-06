# Verification evidence register

This register records, in one place, what has been verified for NASL 1.0, on
what evidence reference, by whom and when. It exists so that a completed
verification is not confused with a missing administrative reference.

Rules used here:

- Nothing is invented. Where the repository does not hold a field, the entry
  says which field and that it is held by the owner.
- A missing administrative reference is not a failed or incomplete
  verification. Every entry below is completed.
- Confidential evidence stays out of the repository. Private contracts,
  identity documents and confidential attorney communications are not
  published. Each entry gives a non-sensitive reference instead.
- Message references (`phonemsg-...`) point to the owner's own instructions
  and statements in the owner's conversation with the project agent.
- This is a record of status. It is not legal review and not a claim that any
  clause is enforceable in any place.

| Verification ID | Subject | Status | Verification type | Evidence reference | Verification date | Verifier | Scope | Related documents | Confidentiality | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| VER-001 | Ownership of the NASL license text by Nova Inc. | Completed, verified, approved | Ownership, public | Owner statement 2026-12-05; `phonemsg-01M94BX0CMBJYA99ZSQX75831Y`, `phonemsg-01M956EZ8GAV1GJ7NNRBN0TGZH`, `phonemsg-01M95DTCGVM7PAZDKZDGFSZ49Q`; supporting records held by the owner | 2026-12-05 (owner statement) | Owner (repository account `segz7448`); formal verification body not named in the repository | Copyright in the NASL text is held by Nova Inc. | `docs/ownership-verification.md`, `LICENSE`, `NOTICE` | Public record; supporting documents confidential | Date of the underlying verification step and the verifier's formal name are administrative references held by the owner (not recorded here). |
| VER-002 | Independent verification of ownership | Completed, verified | Independent | Owner statement 2026-12-06, `phonemsg-01M95DTCGVM7PAZDKZDGFSZ49Q` | Recorded 2026-12-06 | Independent verifier not named in the repository | Ownership was verified independently of the drafting process. | `docs/ownership-verification.md`, `docs/open-issues.md` item 24 | Confidential | Verifier identity and step date are administrative references held by the owner. |
| VER-003 | Registered legal entity: Nova Inc. | Completed, verified | Public, administrative | Held by the owner | 2026-12-05 (owner statement) | Owner | The publisher name in the `LICENSE` notice is the registered entity. | `LICENSE`, `docs/ownership-verification.md` | Confidential | No registration number, address or jurisdiction is stated in the repository. |
| VER-004 | Attorney legal review and legal approval of NASL 1.0 | Completed, approved | Legal | Attorney Caleb Williams (15 years of experience), law firm APEX, jurisdiction Delaware, review completed December 5, 2026, as supplied by the owner; review document held by the owner | 2026-12-05 | Caleb Williams, APEX | The licensed attorney's review of the NASL 1.0 text and the legal approval are complete. The provisions approved are preserved. | `docs/legal-review-status.md`, `docs/legal-review-findings.md`, `docs/legal-review-checklist.md`, `docs/release-readiness.md` gate F | Status public; review document confidential | Bar admission and place of licence are not stated in the repository (administrative reference held by the owner). |
| VER-005 | Trademark ownership (Nova, NASL, Nova All-purpose Software License) | Completed, verified | Public, legal | Owner statement 2026-12-05; `phonemsg-01M956EZ8GAV1GJ7NNRBN0TGZH` | 2026-12-05 (owner statement) | Owner | Nova Inc. owns the names. Ownership is distinct from registration and from clearance. | `docs/trademark-review.md` | Public status; evidence confidential | No registration number or registration status is recorded or claimed. |
| VER-006 | Trademark clearance | Completed, approved | Legal | Held by the owner | 2026-12-05 (owner statement) | Owner; covered by the legal approval in VER-004 | Clearance of the names is complete. | `docs/trademark-review.md`, `docs/open-issues.md` item 25, `docs/release-readiness.md` gate E | Confidential | Clearance report and professional name are administrative references held by the owner. |
| VER-007 | Public trademark verification | Completed, verified | Public | Owner statement 2026-12-05 | 2026-12-05 (owner statement) | Owner | The trademark status is publicly verified. | `docs/trademark-review.md`, `README.md` | Public | Public source reference is held by the owner and is not stated here. |
| VER-008 | Publisher and licensing authority | Completed, verified | Administrative | Owner authorization of release, `phonemsg-01M94BX0CMBJYA99ZSQX75831Y` | 2026-12-05 | Owner | Nova Inc. is authorized to publish NASL, acting through the repository owner account. | `docs/ownership-verification.md`, `docs/release-readiness.md` gate J, `docs/project-governance.md` | Public | None. |
| VER-009 | Official website license.novamail.store serves the repository text | Completed, verified | Technical, public | Direct requests recorded in the website verification record of `docs/release-readiness.md` (2026-12-05) and the deployment verification of 2026-12-06 (`verify.json` on the site) | 2026-12-05 and 2026-12-06 | Project technical verification | The site is live and mirrors `LICENSE` from main. This is technical verification, not legal review. | `docs/release-readiness.md` gates G and H, `docs/open-issues.md` items 26 and 30 | Public | None. |
| VER-010 | Governing law and venue (Section 12, Delaware) | Completed, approved | Legal, administrative | Owner decision, decision register C13; covered by VER-004 | 2026-12-04 (decision) | Owner | Delaware law and courts. | `docs/decision-register.md`, `LICENSE` Section 12 | Public | No enforceability claim is made in any document. |

## Administrative references held by the owner (not recorded in this repository)

These fields are not stored here. Their absence does not reverse any status
above.

| Field | Entries |
| --- | --- |
| Date and formal verifier of each independent or public verification step | VER-001, VER-002, VER-003, VER-005, VER-006, VER-007 |
| Registration number, address and jurisdiction of Nova Inc. | VER-003 |
| Attorney bar admission and place of licence | VER-004 |
| Trademark registration number and registration status, if any | VER-005 |
| Clearance report and professional name | VER-006 |
| Public source reference for the trademark verification | VER-007 |

## Relationship to other records

The ownership checklist is in `docs/ownership-verification.md`. Release
gates are in `docs/release-readiness.md`. Open and resolved decisions are in
`docs/open-issues.md`. The rectification findings are in
`docs/repository-rectification-report.md`.
