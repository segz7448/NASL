# Decision register

Each entry is an open decision on the license text. None is decided. Each needs the owner, and each needs counsel
before any text changes. "Existing text" means the `LICENSE` at the
commit named in [full-repository-audit.md](full-repository-audit.md).
Explanations are in [license-analysis.md](license-analysis.md).

| ID | Question | Existing text | Alternatives | Consequences | Recommendation (project) | Owner approval needed | Counsel approval needed |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A5 | Require submitters to represent ownership or authority? | Section 5 licenses only what the submitter owns or may license; no representation. | A: leave. B: add a representation. | B adds an obligation and a possible warranty clash with Section 8. | Leave (A) for this draft. | Yes | Yes |
| A8 | Direct license or sublicensing chain? | Section 2 grants "to You" and lists "sublicense"; Section 11 protects compliant recipients. | A: direct. B: sublicensing. | B needs rewriting of Section 11 recipient protection. | A. | Yes | Yes |
| C1 | Does an affiliate's patent suit trigger Section 3 termination, and which versions count as "the Work"? | "Legal Entity" includes affiliates; trigger is "You" instituting litigation; scope "that Work". | Keep; narrow to You alone; widen to affiliates; define "Work" across versions. | Widening increases deterrence; narrowing weakens the defensive purpose. | No recommendation until counsel advises. Do not change scope silently. | Yes | Yes |
| C2 | Does a Section 4 violation end the patent license? | Section 3 irrevocable except as stated there; Section 11 ends "the rights granted" but defers patent termination to Section 3. | Keep and clarify that only Section 3 ends patent rights; or allow Section 11 to end them. | Changes how much a distributor risks for a notice failure. | Clarify, wording by counsel, direction by owner. | Yes | Yes |
| C7 | Is the adopter statement clearly permitted? | Section 7 "reasonable and customary use in describing the origin of the Work". | Leave; add an express permission for the statement. | Express permission removes doubt for adopters. | Add an express permission after counsel review. | Yes | Yes |
| C9 | Who does Section 9 protect, and is the Apache wording kept? | Contributors only; "deliberate and grossly negligent acts". | Keep; extend to Licensor and NASL authors; redraft. | Enforceability varies by place. | Counsel to advise. | Yes | Yes |
| C10 | Keep the Apache indemnity condition for paid support? | Section 10 requires indemnifying each Contributor. | Keep; soften. | May deter paid support. | Keep until counsel advises. | Yes | Yes |
| C11 | Cure window from awareness, with reinstatement from the cure date. | 30 days from awareness; gap period stays unlicensed. | Keep; measure from notice; make reinstatement retroactive; add an outside date. | Retroactive reinstatement removes the gap but weakens the termination. | Keep and document the gap; counsel to advise. | Yes | Yes |
| C12 | Add Section 5 and the third-party paragraph to the survival list? | Survival list: 1, 6, 7, 8, 9, 10, 11. | Keep; add. | Low impact. | Counsel to advise. | Yes | Yes |
| C13 | Add governing law and venue? | None. | None; choose a jurisdiction; severability only. | A jurisdiction is a commitment about where disputes go. | No jurisdiction is proposed. | Yes, and the owner must name one | Yes, in that jurisdiction |
