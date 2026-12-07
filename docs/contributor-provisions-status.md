# Contributor provisions status

Status: **owner decision recorded (2026-12-05, phonemsg-01M941JW77DCJ8YBESDHK89HZ1).** NASL keeps its existing license and contribution model. The earlier noncommercial-only contributor terms are not applied. The owner's revised voluntary pool (a 10% aggregate maximum, no individual monetary cap, a six-month sharing period) applies to NASL as a separate document, [contributor-pool.md](contributor-pool.md), without overriding anything in `LICENSE`. `LICENSE` is unchanged. Still **open owner decisions** (no definition supplied): the definitions the pool text relies on (section 4). Nothing was written to stand in for them.

## 1. What the repository text says

- `LICENSE` Section 5 (Submission of Contributions): a Contribution intentionally submitted to the Licensor is under the terms of this License, without additional terms, unless the submitter explicitly states otherwise. Submitting is a license, not an assignment.
- `LICENSE` Section 2: "This License permits both commercial and non-commercial use", free of charge and royalty-free, with "no field-of-use restrictions, no commercial approval requirements, and no mandatory payment conditions".
- `CONTRIBUTING.md`: the project does not ask for, and does not claim, commercial relicensing rights over a contribution beyond the public license. It now also points to the voluntary pool document.
- Decision A5 (`docs/decision-register.md`): submitters make no ownership representation.

## 2. The owner's decision

- Contributions submitted under NASL remain covered by NASL, including its existing commercial permissions.
- The earlier contributor terms (acceptance at submission, noncommercial-only terms, no automatic transfer, subsequent commercial licensing) are not applied to NASL. They are kept unchanged in `contributor-pool.md` as history.
- The earlier pool text was replaced by the revised text and is kept as superseded history.
- The revised pool applies to NASL and must not introduce a payment obligation or restrict a permission.

## 3. How the revised pool text sits with `LICENSE`

| Pool text | `LICENSE` | Relation |
| --- | --- | --- |
| Section 1: the applicable Licensor or rights holder may elect to establish a pool, voluntarily | Section 2: no mandatory payment conditions | Consistent. The pool is the Licensor's or rights holder's own choice, and no user of the Work owes anything. |
| Section 2: a pool, if elected, is at most 10% of eligible licensing income, an absolute aggregate maximum | Section 2: no payment to the Licensor or any Contributor | Consistent. It limits a voluntary pool. It adds no payment duty for anyone. |
| Section 3: allocation by the contribution-size method and qualifying contribution records, no individual monetary cap | none | No conflict. The method and records are undefined (section 4). |
| Section 4: sharing period exactly six months | none | No conflict. How the period starts and is counted is not stated (section 4). |
| Section 5: no obligation to establish a pool or pay | Section 2 | Consistent. |
| Section 6: no change to copyright, commercial permissions, the license grant or a separate agreement | Sections 2, 5 and 6 | Consistent. It confirms the owner's decision. |

One wording point for the owner: "Licensor or rights holder" is wider than the "Licensor" that `LICENSE` Section 1 defines, and no definition of "rights holder" was supplied. It does not conflict, since the pool is voluntary and outside `LICENSE`, but it leaves open who may elect a pool for a project that uses NASL. The text also says a pool "shall not exceed" 10%. It does not say what happens to a pool below 10%.

## 4. Open owner decisions: definitions not supplied (formerly labeled "Blocked by missing source material")

Each missing definition is listed separately with what it controls. These are explanations of unresolved owner decisions, not proposed legal terms. No rule has been invented for any of them. The owner-approved boundaries (10% aggregate maximum, exactly six months, no individual cap, voluntary, no automatic payment obligation) are restated in [contributor-pool.md](contributor-pool.md), sections "Owner-Approved Contributor Pool Terms" and "Outstanding Pool Administration Definitions".

| Missing definition | What it controls | Where it would go |
| --- | --- | --- |
| Eligible licensing income | Identifies which receipts enter the pool calculation (Pool Sections 1 and 2) | A document named by the owner, referenced from the pool document |
| Qualifying contribution records | Identifies what evidence establishes a qualifying contribution (Section 3) | The same document or `CONTRIBUTING.md` |
| Contributor eligibility | Identifies who may participate (Section 3) | The same document |
| Allocation formula | Determines how the aggregate pool is divided (Section 3, the "contribution-size allocation method") | The same document |
| Administration procedure | Identifies who maintains records and calculates allocations (Section 3) | The same document |
| Expiry and distribution mechanics | Explains what happens when the six-month period ends (Section 4, the "governing distribution records and rules") | The same document |
| Start date mechanics (commencement) | Identifies when the six-month period begins (Section 4) | The same document |
| Definition of "rights holder" | Identifies who may elect a pool for a project that uses NASL (Section 1) | The pool document |

No automated calculation or test of an allocation formula exists, because no formula is approved in the repository. None of these gaps is a legal defect, none of them reopens the attorney review, and no claim of an incomplete legal approval is made: LEGAL APPROVAL: COMPLETED, POOL ADMINISTRATION: PARTIALLY SPECIFIED. If the owner decides not to activate or administer the optional pool, the existing legal terms are preserved and that decision is documented separately.

## 5. What stays true

- Sharing is voluntary. It is not an automatic royalty, a guaranteed payment or a mandatory entitlement. This is the owner's own wording (Sections 1 and 5).
- `LICENSE` is unchanged. Moving the pool into `LICENSE` itself would change legally operative text and needs a version decision (`docs/versioning.md`) and a new SHA-256. The owner did not ask for that.
- The 10% maximum and the six-month period are the owner's wording. No other percentage, cap or period appears in this repository.
