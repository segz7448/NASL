# Nova support and enforcement framework

This document explains how Nova Inc. governs, supports and enforces the Nova
All-purpose Software License (NASL): the roles Nova, project owners and
contributors have, what attribution the license requires, what Nova does and
does not do when a license violation is alleged, and how lawyers can reach the
project. It supplements the [LICENSE](../LICENSE) text. It does not create new
obligations and it does not amend NASL; where this document and the LICENSE
differ, the LICENSE prevails. This document is not legal advice.

The framework is written around one running example: **Jerry**, a developer
who owns an original software project published on GitHub and licenses it
under NASL. The same example is used throughout so each rule has a concrete
case.

## 1. Purpose and scope

This framework describes Nova's role in maintaining and supporting its
licensing models: NASL here, and the Nova Source Available License (NSAL),
which has its own corresponding document in the NSAL repository. The same
support philosophy applies to both licensing models, while their operative
terms remain separate and authoritative: NASL stays NASL, NSAL stays NSAL,
and neither this document nor its NSAL counterpart copies one license's
terms into the other. This framework is supplementary documentation. It is
not a replacement for either license, and it cannot change what either
license requires.

The framework exists so that anyone using, adopting or enforcing NASL can
find one accurate description of:

- who owns and maintains the license text (Nova Inc.);
- who owns a project published under NASL (that project's owner);
- what attribution and notice NASL actually requires, stated as conditions
  the LICENSE already contains;
- how an alleged violation of NASL is raised, reviewed and answered;
- what support Nova provides to project owners, adopters and recipients;
- what Nova does not provide: legal representation, legal opinions and
  ownership decisions;
- how lawyers acting for project owners can reach the project and supply
  documents.

Projects licensed under NASL, such as Jerry's, are governed by their own
owners. Nova governs the license, not the projects that use it.

## 2. Nova's role as license maintainer

Nova Inc. authors and maintains the NASL text. Concretely, Nova:

- publishes the official NASL text and its versions, under the
  [versioning policy](versioning.md);
- maintains the documentation, version history, explanatory material and
  official change records in this repository;
- decides changes to the license text, under
  [project governance](project-governance.md) — any change to the
  LICENSE is an owner decision;
- keeps this support framework and its supporting administrative processes,
  answers license questions that can be answered from the text, and points
  readers to the LICENSE for anything binding;
- may act on violations of NASL, as Section 7 describes.

Nova's authority over its own license documents does not make Nova the
copyright owner of projects that use those documents. Nova's rights over a
project come only from what the project licensed to it. Section 5 of NASL:
a contribution is licensed under the license terms; it is not an assignment.
For Jerry's project, that means Nova receives the same license to Jerry's
contributions as any other recipient, and nothing more.

## 3. Project owner and copyright ownership

NASL is a direct license from each copyright owner to every recipient
(Section 2). Publishing a project under NASL does not transfer the project's
copyright to Nova or to anyone else, and NASL contains no assignment clause.

Applied to the example: Jerry owns his original software project on GitHub,
to the extent established by his actual rights and ownership evidence.
Publishing it under NASL does not change that. Jerry is the copyright owner
of his project; Nova is the owner and maintainer of the license text itself.
A fork, contribution, modification or redistribution does not automatically
transfer ownership of Jerry's original project to anyone. These are separate
ownerships, and neither comes from the other.

The project owner keeps the responsibilities that come with ownership:

- establishing and maintaining evidence of their ownership or authority to
  license the project;
- selecting the appropriate license and applying it correctly;
- providing accurate copyright and attribution notices;
- maintaining their project repository;
- monitoring suspected violations, if they choose to;
- deciding whether to contact an alleged violator, whether to seek legal
  advice, and whether to pursue legal action;
- hiring and paying their own lawyer, and providing that lawyer with the
  project records and evidence;
- making their own decisions about enforcement.

Nothing in this framework shifts these responsibilities to Nova, and nothing
in it assumes that every contributor to a repository has transferred
copyright to the repository owner (see Section 6).

Nova does not adjudicate ownership. If two people both claim to own a
project, Nova treats the competing claims as unresolved until the claimants
resolve them or a court decides (see Example E in Section 7).

## 4. Forking and redistribution

Some terms used in this section, as this document uses them. The **original
project** is Jerry's repository and the work in it as he published it. A
**fork** is a separate copy of that repository under someone else's control.
A **modified fork** is a fork whose files have been changed. A **derivative
work** is a work based on the original in the copyright sense; the LICENSE
defines "Derivative Works" in Section 1. An **independent contribution** is
new material a contributor creates and submits. **Redistribution** is giving
copies of the Work or Derivative Works to others, in Source or Object form.
**Original copyright** is Jerry's copyright in what he created;
**contributor copyright** is a contributor's own copyright in what they
independently created. These are different things, and a person can hold one
without holding the other.

Section 4 of NASL sets the conditions for redistribution of the Work or
Derivative Works, in Source or Object form. In summary, a redistributor must:
give each recipient a copy of the License (4(a)); cause modified files to
carry prominent change notices (4(b)); retain all copyright, patent,
trademark and attribution notices from the Source form (Section 4(c));
reproduce any NOTICE file (4(d)); and, when presenting the Work or
Derivative Works publicly, display the Nova identity (logo plus license
statement) as the license text requires (Section 4(e) and the "Nova identity
display" paragraph). Hosted or SaaS use does not by itself trigger the copy
conditions, but presenting such a service triggers the display duty.

Permission to fork or modify depends on the applicable license, and all of
its conditions must be respected. These permissions are NASL's; they do not
apply equally to NSAL, whose terms differ (see the table in Section 5).
Every fork or derivative keeps the original ownership. Nova is not an
owner of any fork of Jerry's project, and Nova cannot change the license of
Jerry's project or of anyone's fork of it — only Jerry, as the copyright
owner, can change the license of his project. Contributors' own
contributions remain licensed to Jerry under NASL (Section 5 of NASL).

**Example A (original repository).** Jerry publishes
`github.com/jerry/example-project`: his original source code, his copyright
notice, the NASL text and his documentation. Jerry remains the original
project owner to the extent established by his actual rights and ownership
evidence; publishing under NASL neither proves nor removes that ownership.

**Example B (developer forks the project).** Sarah forks
`github.com/jerry/example-project` into `github.com/sarah/example-project`
and modifies it. The fork is a separate repository. It does not transfer
ownership of Jerry's original work to Sarah, and Sarah does not need
Jerry's or Nova's permission to fork within the license. Sarah's original
contributions may carry her own copyright. The original license conditions
continue to govern the original licensed material in her fork: she must keep
the LICENSE and all of Jerry's notices, mark her changed files, reproduce
any NOTICE file, and show the Nova identity where she presents the fork.
No additional attribution beyond what the license requires is invented here.

**Example C (developer redistributes a modified version).** A company
publishes a modified version of Jerry's project elsewhere, including inside
a commercial product. Under NASL that redistribution is permitted —
commercial and noncommercial alike (Section 2) — provided the Section 4
conditions are met, including the Nova identity display when the product is
presented publicly. Under NSAL the same act would be different:
noncommercial redistribution must meet NSAL Section 4.1, and commercial
distribution requires a written Commercial Agreement (NSAL Sections 3 and
4.4). Permission to modify or redistribute under one license must not be
assumed under the other. Purely internal use, presenting nothing outside,
triggers no redistribution conditions under NASL.

## 5. Attribution and copyright notices

The table below states NASL's attribution requirements exactly, beside the
corresponding NSAL 1.0 RC4 terms (the separate source-available license in
the NSAL repository; NSAL is a different license and this column is
reference only). Every NASL entry cites the LICENSE section that contains
it; nothing here adds a requirement the LICENSE does not contain. Where the
licenses differ, the difference is stated, not smoothed over.

| Attribution issue | NASL actual requirement | NSAL 1.0 RC4 actual requirement | Documentation action |
| --- | --- | --- | --- |
| Preserve original copyright notice | Section 4(c): retain all copyright, patent, trademark and attribution notices from the Source form in Derivative Works | Section 4.1(b): keep all copyright, patent, trademark, attribution and NSAL notices from the Source Form | Explained accurately in this document |
| Preserve license text or notice | Section 4(a): give each recipient a copy of this License | Section 4.1(a): give every recipient a copy of the license text | Explained accurately in this document |
| Credit original project owner | No separate credit condition beyond retaining notices under 4(c) and reproducing NOTICE under 4(d) | No separate credit condition beyond the notices kept under 4.1(b) and NOTICE under 4.1(d) | Explained accurately in this document |
| Identify modified files or versions | Section 4(b): modified files must carry prominent notices stating that they were changed | Section 4.1(c): mark each changed file, say what was changed and who changed it, and keep earlier change notices | Explained accurately in this document |
| Preserve attribution in forks | 4(c) and 4(d) apply to every distributed Derivative Work, so a distributed fork must retain notices and any NOTICE file | 4.1(b)–(d) impose the same retention on every noncommercial Distribution | Explained accurately in this document |
| Redistribution conditions | 4(a)–(e), for commercial and noncommercial redistribution alike | 4.1(a)–(d) plus 4.4: noncommercial only; commercial distribution needs a written Commercial Agreement | Explained accurately in this document |
| Additional notices | 4(d) permits adding one's own attribution notices alongside NOTICE; Section 4(e) and the "Nova identity display" paragraph make the Nova logo and license statement part of presenting the software; "About this document" in the LICENSE makes displaying that identity a condition of copying or adopting the license text | 4.1 permits adding one's own copyright notice and attribution to Original Modifications; Sections 11.4–11.6 make showing and keeping the animated NOVA INC. logo and the NSAL-CREDITS.md notice file a condition of every right | Explained accurately in this document |
| Commercial use | Section 2: permitted without approval or a fee | Section 3: requires a written Commercial Agreement with the Licensor | Explained accurately in this document |
| Hosted or SaaS use | Hosting alone triggers no copy conditions; presenting the hosted software publicly triggers the Nova identity display duty | Commercial hosting is Commercial Use and needs a Commercial Agreement; the logo duty under Section 11.4 still applies | Explained accurately in this document |

Two things must not be confused. Preserving the notices the license
requires is a condition of the license. Giving additional public credit
beyond those notices — for example naming the original project on an about
page the license does not require — is a recommended practice, not a NASL
condition. And because the display duty is a license condition in both
texts, removing the Nova identity where the license requires it is a breach
of the license in both cases, subject to the cure process each license
provides.

## 6. Contributions and modified projects

Section 5 of NASL: a contribution intentionally submitted for inclusion is
licensed under this License, without additional terms, unless a separate
agreement says otherwise. It is not an assignment. A contributor keeps the
copyright in their own contribution, subject to the actual circumstances
(for example an employment relationship); the project owner receives a
license to it, as does every other recipient. Contribution does not grant
the contributor ownership of the original repository, and the applicable
license determines what permissions exist for the original licensed
material.

Applied to the example: when a contributor opens a pull request against
Jerry's project and Jerry merges it, the contributor still owns their
contribution. Jerry owns the project as a whole, including his own code,
and licenses everyone's contributions onward under NASL. Nova acquires no
ownership at any point in this chain.

This repository's own [CONTRIBUTING.md](../CONTRIBUTING.md) is a process
document: it describes how to propose changes to the NASL text and states
that a contribution is licensed, not assigned. It is not a contributor
license agreement and not an assignment mechanism, and it transfers no
copyright. No contributor ownership transfer is invented here, for this
repository or for Jerry's.

## 7. Alleged license violations

A suspected violation is handled in two parts: what the project owner does,
and what Nova does. Nova does not automatically investigate or enforce
every allegation.

**What the project owner does.** A project owner such as Jerry who
suspects a violation should:

1. Identify the original project and its official repository.
2. Identify the applicable license and version.
3. Record the allegedly infringing or noncompliant material.
4. Preserve the relevant URLs and repository references.
5. Preserve relevant commits, file versions and dates where available.
6. Compare the original work with the disputed material.
7. Identify the specific license condition allegedly violated.
8. Avoid making unsupported public accusations.
9. Consider contacting the relevant person or platform.
10. Obtain legal advice where appropriate, from their own lawyer.
11. Decide independently whether to pursue enforcement.

**What Nova does.** Anyone may report an alleged violation — for example a
fork of Jerry's project that removed Jerry's copyright notices or the
required Nova identity display. A report should identify the project, the
allegedly violating copy or presentation, and which NASL condition is
alleged to be broken, with enough detail (links, files, dates) to check it.
Nova first checks the allegation against the LICENSE text: is the
complained-of conduct actually a condition of NASL? If it is not, Nova says
so and closes the report. Where the allegation is plausible, Nova notifies
the person or organization responsible, identifies the specific condition
at issue, and asks them to correct it. Section 11 of NASL provides the cure
mechanism: rights terminate automatically as of the date of a violation,
and a party who cures the violation within thirty (30) days after the date
it becomes aware of it has its rights automatically reinstated as of the
date the violation is cured. Nova documents the outcome and its reasons, so
the same facts get the same answer later, and corrections to this
repository's documentation go through the documented change process.

**Nova does not adjudicate ownership.** If the dispute is really about who
owns the project — for example someone claims Jerry's project is theirs —
Nova does not decide it. Nova requires verified evidence of ownership
before treating an ownership claim as established, and unresolved
competing claims stay unresolved: the parties resolve them, or a court
does. Nova's records reflect only what is verified.

**Example D (alleged removal of required notices).** A fork of Jerry's
project on another hosting site strips Jerry's copyright notices and the
Nova identity display. Removing notices the license requires may be a
violation of the license — here of Section 4(c) and Section 4(e) — and may
implicate other legal rights, depending on the facts and applicable law.
Jerry may preserve evidence (URLs, commits, dates) and consult his own
lawyer. If he reports it, Nova confirms the complained-of conduct against
the LICENSE, notifies the fork's owner, and asks for correction; Nova may
also provide available official documentation and records within its actual
authority. Nova does not become Jerry's lawyer or enforcement
representative. The owner restores the notices and the display within
thirty (30) days of becoming aware of the violation; under Section 11 the
breach is cured and the fork's rights are automatically reinstated as of
the date of cure.

**Example E (false ownership claim).** A stranger forks Jerry's project,
renames it, and claims to be the original author and owner. These are
different situations and must not be treated as legally identical: claiming
ownership of one's own original contributions, claiming ownership of the
entire original project, failing to preserve required notices, making an
inaccurate statement about the project's origin, and violating a specific
license condition. Jerry should identify the exact conduct, the evidence
and the applicable legal basis before making a claim. Nova does not decide
who owns the code. Nova can act on what the LICENSE itself requires — the
stranger must still keep Jerry's original notices and the license text
(Sections 4(a) and 4(c)) in what they distribute, and a false claim of
authorship does not remove those conditions. The ownership question itself
is for Jerry and the stranger, or a court, to resolve; Nova records only
verified facts.

## 8. Project owner legal representation

Each project owner is responsible for obtaining their own legal
representation. The project owner chooses their own lawyer, enters their
own relationship with that lawyer, and is responsible for their own legal
fees and decisions.

Nova provides license documentation, the text itself, and the community
support described in Section 9. Nova does not provide legal representation
to project owners, does not automatically represent them, and nothing in
this repository creates an attorney-client relationship between Nova and
anyone — not with the project owner, and not with the project owner's
lawyer.

Applied to the example: if Jerry needs a lawyer — for a dispute over his
project, a demand letter, or advice about enforcing his own rights — Jerry
hires his own independent attorney. Nova does not act as Jerry's lawyer,
does not pay for one, and does not give legal opinions on the strength of
his case.

## 9. Support available from Nova

Within the limits above, project owners, adopters and recipients can expect
the following support from Nova, subject to its actual capabilities and
applicable law:

- official copies of the license text, its versions and its checksums;
- the official published documentation in this repository, including the
  [adoption guide](adoption-guide.md),
  [redistribution guide](redistribution-guide.md) and
  [FAQ](faq.md);
- version history and public change records (the changelog and change
  report);
- published explanations of license requirements, and clarification of the
  location and identity of official Nova publications;
- the supporting templates and procedures in this repository;
- answers to questions about what the license text says, answered by
  pointing to the text;
- review and handling of alleged-violation reports under Section 7;
- administrative records Nova actually maintains and is authorized to
  disclose;
- corrections to documentation through the normal change process.

This is documentary and administrative assistance, not legal
representation. Nova may explain its published documentation, but an
informal explanation is not a binding legal opinion, and Nova does not
present it as one.

## 10. Requests from project owners' lawyers

A lawyer acting for a project owner — for example Jerry's attorney — may
contact Nova about NASL through the channels this repository already has:

1. Open an issue in the repository using the license-text or documentation
   template. State the project, the client, and what is being asked of
   Nova. A security-sensitive wording defect goes through the route in
   [SECURITY.md](../SECURITY.md): the direct channel the owner publishes
   in the repository profile.
2. Include enough to act on the request: the lawyer's name and
   professional contact details, the identity of the client they represent
   and confirmation of their authority to make the request, the project
   repository URL, the applicable license and its version, the relevant
   issue, the exact documents or records requested, the reason the records
   are relevant, and any applicable deadline if one exists. Unnecessary
   sensitive information should not be sent.
3. If the matter involves a claim of ownership, attach or describe the
   evidence of ownership. Nova requires verified evidence of ownership
   before treating an ownership claim as established; it does not accept a
   bare assertion, from a lawyer or anyone else.

Nova may then review: whether the request concerns a Nova license, whether
the requester has established appropriate identity and authority, whether
the requested document or record exists, whether Nova is authorized to
disclose it, whether confidentiality or privacy restrictions apply, and
whether the request needs clarification.

Nova's response: Nova can supply approved materials it actually possesses
and is authorized to disclose — the license text, its versions, its
checksums, and the change history maintained in this repository — provided
through the repository's published materials or the same issue thread. If
Nova does not possess a requested record, it says so. If Nova cannot verify
a requested fact, it says so. If the request falls outside Nova's support
role, it explains the limitation. The issue thread itself retains a record
of the request and the response.

Nova is not obligated to act as counsel for the project owner, it does not
decide ownership (Sections 3 and 7), and it promises no response deadline
and guarantees neither outcomes nor cooperation beyond what this document
states. The full list of what Nova does not do is in Section 12.

## 11. Evidence and document integrity

An official Nova document — the LICENSE, this framework, the guides — is
published and maintained by Nova in this repository. An externally supplied
record — something a project owner, a lawyer or a platform provides — is
not a Nova document, and Nova does not vouch for it by receiving it.

Where Nova supplies or cites a document, the relevant descriptors are, as
applicable: its title, version, publication date, source, SHA-256 checksum
(the LICENSE checksum is recorded in the README), the repository commit
reference, the retrieval date, whether it is a published original, a copy
or a supplied record, and its known limitations.

These descriptors have limits. A checksum proves that two copies of a file
match; it does not prove copyright ownership or authorship. A Git commit
reference proves that content existed in a repository at a point in the
repository's history; it does not prove every legal element of ownership.
Nova does not promise that any evidence will be admissible in court:
evidence is assessed under the applicable legal rules, which vary.

## 12. Limits of Nova's support

To be explicit, Nova does not:

- provide legal representation or legal opinions, or create an
  attorney-client relationship with anyone (Section 8);
- automatically provide a lawyer to every adopter, pay an adopter's legal
  costs, or file lawsuits on behalf of license adopters;
- automatically represent license adopters or act as their enforcement
  agent or litigation team;
- guarantee enforcement, litigation outcomes, or that an alleged infringer
  will be punished;
- automatically investigate every alleged infringement — enforcement
  begins with a report under Section 7;
- assume or acquire ownership of projects that merely use a Nova license;
- decide who owns a project (Sections 3 and 7);
- replace the project owner's independent legal advice;
- change the license of Jerry's project or of any project it does not own;
- monitor the internet for violations;
- modify the license text outside the documented owner-decision process;
- create legal obligations beyond the operative license through
  explanatory documentation alone, including this document.

## 13. Jurisdiction and legal review

Copyright, contract and enforcement rules differ by jurisdiction, and no
one country's rules automatically govern every project. For the NASL text
itself, Section 12 of the LICENSE chooses the laws of the State of Delaware
and applicable United States federal law, with the state and federal courts
located in Delaware having exclusive jurisdiction over disputes about the
License. That is an owner decision recorded in the decision register, not a
choice this document makes or can change; how it applies to any particular
project or dispute still depends on the facts and the applicable law.

No legal review of NASL has been completed and no enforceability claims are
made; both remain open in [open issues](open-issues.md) and in the release
gates. Legal review is necessary before publication of any new operative
legal obligation or major legal policy, and this framework creates none.
This framework describes the license text as written. It is not a
representation that any court has construed it, and it is not legal advice.

## 14. Document versioning and governance

Nova maintains this document as part of the NASL repository documentation.
Revisions are recorded in the change report and the changelog, and anything
that would change what the LICENSE says is an owner decision under
[project governance](project-governance.md) and the
[versioning policy](versioning.md), not a documentation edit. The current
version of this document is the one on the repository's default branch;
historical versions are identified by their commit in the repository
history, and superseded verification records in the change report are
labelled historical. No approval, signing or certification process beyond
the repository's documented conventions is claimed or invented. If this
document and the LICENSE conflict, the LICENSE prevails, and the conflict
is a defect in this document to be corrected.
