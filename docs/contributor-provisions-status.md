# Contributor provisions status (RC5)

Status: **Blocked by missing source material** for the items in section 2. Nothing in section 2 is implemented, and no text was written to stand in for it.

## 1. What the repository text says today

- `LICENSE` Section 5 (Submission of Contributions): a Contribution intentionally submitted to the Licensor is under the terms of this License, without additional terms, unless the submitter explicitly states otherwise. Submitting is a license, not an assignment. The submitter grants only rights it owns or may license. Material marked "Not a Contribution" is excluded. A separate signed agreement with the Licensor is not superseded.
- Acceptance happens at submission. Section 5 does not defer anything to a later commercial transaction, and no document requires a contributor to sign again at a later deal.
- `CONTRIBUTING.md`: the project does not ask for, and does not claim, commercial relicensing rights over a contribution beyond the public license.
- `LICENSE` Section 2: "This License permits both commercial and non-commercial use."
- Decision A5 (`docs/decision-register.md`): submitters make no ownership representation.

## 2. Items requested for RC5 that have no approved text in the repository

| Requested item | Searched for | Result | Where the approved text would go |
| --- | --- | --- | --- |
| Noncommercial-only contributor terms | `LICENSE`, `CONTRIBUTING.md`, all `docs/` | No such text. Section 2 permits commercial use. | `LICENSE` Section 5 and `CONTRIBUTING.md` |
| Commercial use of contributions needs a separate signed agreement | same | No such text. Section 5 only avoids superseding an existing separate agreement. | `LICENSE` Section 5 |
| Voluntary owner decision to share license income | same | No such text | a new section or document named by the owner |
| 10% pool, applicable income base | same | No such text | same |
| Allocation by contribution size, definition of size | same | No such text | same |
| Caps and expiry rules | same | No such text | same |
| Acceptance record fields (version, identifier, submission reference, time, exact terms) | same, plus `.github/PULL_REQUEST_TEMPLATE.md` | No acceptance record mechanism. Section 5 applies by submission. | `.github/PULL_REQUEST_TEMPLATE.md`, `CONTRIBUTING.md` |

## 3. Why these are not written

The RC5 directive says to use the exact approved wording and definitions and not to invent definitions, formulas, caps, expiry periods or payment terms. It also says not to import NSAL restrictions into NASL. The items above conflict in part with the approved NASL text (Section 2 permits commercial use; Section 5 adds no contributor terms). The conflict is for the owner to resolve. No substitute wording is offered as attorney-approved.

## 4. What stays true when the owner answers

- Sharing, if adopted, stays voluntary. It is not an automatic royalty, a guaranteed payment or a mandatory entitlement unless the exact approved text says so.
- No automated calculation or test of an allocation formula exists, because no formula is approved in the repository.

## 5. What the owner needs to supply

1. Whether these contributor provisions apply to NASL at all.
2. If yes, the exact approved wording with its definitions, the cap and expiry values, the income base and the contribution-size measure.
3. Where each piece belongs (`LICENSE` versus a separate contributor document).

Until then, `LICENSE` Section 5 is the contributor rule, and it is unchanged.
