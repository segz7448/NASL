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

This framework exists so that anyone using, adopting or enforcing NASL can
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

The scope is the NASL text, its documentation and its community. Projects
licensed under NASL, such as Jerry's, are governed by their own owners. Nova
governs the license, not the projects that use it.

## 2. Nova's role as license maintainer

Nova Inc. authors and maintains the NASL text. Concretely, Nova:

- publishes the official NASL text and its version, under the
  [versioning policy](versioning.md);
- decides changes to the license text, under
  [project governance](project-governance.md) — any change to the
  LICENSE is an owner decision;
- keeps this support framework, answers license questions that can be
  answered from the text, and points readers to the LICENSE for anything
  binding;
- may act on violations of NASL, as Section 7 describes.

Nova's rights over a project come only from what the project licensed to it.
Section 5 of NASL: a contribution is licensed under the license terms; it is
not an assignment. For Jerry's project, that means Nova receives the same
license to Jerry's contributions as any other recipient, and nothing more.

## 3. Project owner and copyright ownership

NASL is a direct license from each copyright owner to every recipient
(Section 2). Publishing a project under NASL does not transfer the project's
copyright to Nova or to anyone else, and NASL contains no assignment clause.

Applied to the example: Jerry owns his original software project on GitHub.
Publishing it under NASL does not change that. Jerry is the copyright owner
of his project; Nova is the owner and maintainer of the license text itself.
These are separate ownerships, and neither comes from the other.

Nova does not adjudicate ownership. If two people both claim to own a
project, Nova treats the competing claims as unresolved until the claimants
resolve them or a court decides (see Example E in Section 7).

## 4. Forking and redistribution

Section 4 of NASL sets the conditions for redistribution of the Work or
Derivative Works, in Source or Object form. In summary, a redistributor must:
give each recipient a copy of the License (4(a)); cause modified files to
carry prominent change notices (4(b)); retain all copyright, patent,
trademark and attribution notices from the Source form (4(c)); reproduce any
NOTICE file (4(d)); and, when presenting the Work or Derivative Works
publicly, display the Nova identity (logo plus license statement) as the
license text requires (Section 4(e) and the "Nova identity display" paragraph).
Hosted or SaaS use does not by itself trigger the copy conditions, but
presenting such a service triggers the display duty.

Every fork or derivative keeps the original ownership. Nova is not an
owner of any fork of Jerry's project, and Nova cannot change the license of
Jerry's project or of anyone's fork of it — only Jerry, as the copyright
owner, can change the license of his project. Contributors' own
contributions remain licensed to Jerry under NASL (Section 5).

**Example A.** Sarah forks Jerry's NASL project on GitHub. She does not need
Jerry's permission and she does not need Nova's permission. She must keep
the LICENSE and all of Jerry's notices, mark her changed files, reproduce
any NOTICE file, and show the Nova identity where she presents the fork.
She owns her own modifications; Jerry still owns his original code. Nova
owns nothing in either.

**Example B.** A company includes Jerry's project inside a commercial
product it sells. Commercial use is permitted by NASL (Section 2) — no
approval from Jerry or Nova is needed. The company must meet the Section 4
conditions, including the Nova identity display when it presents the
product publicly.

**Example C.** Another company uses Jerry's project internally, on its own
servers, and never distributes or presents it outside the company. Internal
use alone triggers no redistribution conditions. If the company later
presents the software publicly — for example in a hosted service — the
Nova identity display duty applies to that presentation.

## 5. Attribution and copyright notices

The table below states NASL's attribution requirements exactly, beside the
corresponding NSAL 1.0 RC4 terms (the separate source-available license in
the NSAL repository; NSAL is a different license and this column is
reference only). Every NASL entry cites the LICENSE section that contains
it; nothing here adds a requirement the LICENSE does not contain.

| Attribution issue | NASL (this license) | NSAL 1.0 RC4 (reference) |
| --- | --- | --- |
| Preserve original copyright notice | Section 4(c): retain all copyright, patent, trademark and attribution notices from the Source form in Derivative Works | Section 4.1(b): keep all copyright, patent, trademark, attribution and NSAL notices from the Source Form |
| Preserve the license text | Section 4(a): give each recipient a copy of this License | Section 4.1(a): give every recipient a copy of the license text |
| Credit the original project owner | No separate credit condition beyond retaining notices under 4(c) and reproducing NOTICE under 4(d) | No separate credit condition beyond the notices kept under 4.1(b) and NOTICE under 4.1(d) |
| Identify modified files | Section 4(b): modified files must carry prominent notices stating that they were changed | Section 4.1(c): mark each changed file, say what was changed and who changed it, and keep earlier change notices |
| Preserve attribution in forks | 4(c) and 4(d) apply to every distributed Derivative Work, so a distributed fork must retain notices and any NOTICE file | 4.1(b)–(d) impose the same retention on every noncommercial Distribution |
| Redistribution conditions | 4(a)–(e), for commercial and noncommercial redistribution alike | 4.1(a)–(d) plus 4.4: noncommercial only; commercial distribution needs a written Commercial Agreement |
| Additional notices | 4(d) permits adding one's own attribution notices alongside NOTICE; Section 4(e) and the "Nova identity display" paragraph make the Nova logo and license statement part of presenting the software; "About this document" in the LICENSE makes displaying that identity a condition of copying or adopting the license text | 4.1 permits adding one's own copyright notice and attribution to Original Modifications; Sections 11.4–11.6 make showing and keeping the animated NOVA INC. logo and the NSAL-CREDITS.md notice file a condition of every right |
| Commercial use | Section 2: permitted without approval or a fee | Section 3: requires a written Commercial Agreement with the Licensor |
| Hosted or SaaS use | Hosting alone triggers no copy conditions; presenting the hosted software publicly triggers the Nova identity display duty | Commercial hosting is Commercial Use and needs a Commercial Agreement; the logo duty under Section 11.4 still applies |

Because the display duty is a license condition in both texts, removing the
Nova identity where the license requires it is a breach of the license in
both cases, subject to the cure process each license provides.

## 6. Contributions and modified projects

Section 5 of NASL: a contribution intentionally submitted for inclusion is
licensed under this License, without additional terms, unless a separate
agreement says otherwise. It is not an assignment. A contributor keeps the
copyright in their own contribution; the project owner receives a license to
it, as does every other recipient.

Applied to the example: when a contributor opens a pull request against
Jerry's project and Jerry merges it, the contributor still owns their
contribution. Jerry owns the project as a whole, including his own code,
and licenses everyone's contributions onward under NASL. Nova acquires no
ownership at any point in this chain.

## 7. Alleged license violations

This is the operative enforcement procedure for alleged violations of NASL.
It is deliberately symmetric: the same steps apply whether the allegation
comes from a project owner, a recipient, a contributor or Nova.

**Allegation received.** Anyone may report an alleged violation — for
example a fork of Jerry's project that removed Jerry's copyright notices or
the required Nova identity display. A report should identify the project,
the allegedly violating copy or presentation, and which NASL condition is
alleged to be broken, with enough detail (links, files, dates) to check it.

**Nova reviews.** Nova first checks the allegation against the LICENSE
text: is the complained-of conduct actually a condition of NASL? If it is
not, Nova says so and closes the report.

**Nova contacts the party.** Where the allegation is plausible, Nova
notifies the person or organization responsible, identifies the specific
condition at issue, and asks them to correct it. Section 11 of NASL
provides the cure mechanism: rights terminate automatically as of the date
of a violation, and a party who cures the violation within thirty (30) days
after the date it becomes aware of it has its rights automatically
reinstated as of the date the violation is cured.

**Nova documents the decision.** The outcome and its reasons are recorded,
so the same facts get the same answer later. Where the matter affects this
repository's documentation, the correction is made through the documented
change process.

**Nova does not adjudicate ownership.** If the dispute is really about who
owns the project — for example someone claims Jerry's project is theirs —
Nova does not decide it. Nova requires verified evidence of ownership
before treating an ownership claim as established, and unresolved
competing claims stay unresolved: the parties resolve them, or a court
does. Nova's records reflect only what is verified.

**Example D.** A fork of Jerry's project on another hosting site strips
Jerry's copyright notices and the Nova identity display. Jerry reports it.
Nova confirms both items are required by Section 4(c) and Section 4(e), notifies
the fork's owner, and asks for correction. The owner restores the notices
and the display within thirty (30) days of becoming aware of the violation;
under Section 11 the breach is cured and the fork's rights are automatically
reinstated as of the date of cure.

**Example E.** A stranger forks Jerry's project, renames it, and claims to
be the original author and owner. Nova does not decide who owns the code.
Nova can act on what the LICENSE itself requires — the stranger must still
keep Jerry's original notices and the license text (Sections 4(a), 4(c))
in what they distribute, and a false claim of authorship does not remove
those conditions. The ownership question itself is for Jerry and the
stranger, or a court, to resolve; Nova records only verified facts.

## 8. Project owner legal representation

Nova provides license documentation, the text itself, and the community
support described in Section 9. Nova does not provide legal representation
to project owners, and nothing in this repository creates an attorney-client
relationship between Nova and anyone.

Applied to the example: if Jerry needs a lawyer — for a dispute over his
project, a demand letter, or advice about enforcing his own rights — Jerry
hires his own independent attorney. Nova does not act as Jerry's lawyer,
does not pay for one, and does not give legal opinions on the strength of
his case.

## 9. Support available from Nova

Within the limits above, project owners and adopters can expect the
following support from Nova:

- the maintained, versioned license text and its official checksum;
- the documentation in this repository, including the
  [adoption guide](adoption-guide.md),
  [redistribution guide](redistribution-guide.md) and
  [FAQ](faq.md);
- answers to questions about what the license text says, answered by
  pointing to the text;
- review and handling of alleged-violation reports under Section 7;
- corrections to documentation through the normal change process.

## 10. Requests from project owners' lawyers

A lawyer acting for a project owner — for example Jerry's attorney — may
contact Nova about NASL through the channels this repository already has:

1. Open an issue in the repository using the license-text or documentation
   template. State the project, the client, and what is being asked of
   Nova. A security-sensitive wording defect goes through the route in
   [SECURITY.md](../SECURITY.md): the direct channel the owner publishes
   in the repository profile.
2. Include enough to identify the matter: the project repository, the
   relevant license version, and the specific question or demand.
3. If the matter involves a claim of ownership, attach or describe the
   evidence of ownership. Nova requires verified evidence of ownership
   before treating an ownership claim as established; it does not accept a
   bare assertion, from a lawyer or anyone else.
4. Nova can supply what it actually holds and publishes: the license text,
   its versions, its checksums, and the change history maintained in this
   repository.

Nova is not obligated to act as counsel for the project owner, it does not
decide ownership (Sections 3 and 7), and it guarantees neither outcomes nor
response times. The full list of what Nova does not do is in Section 12.

## 11. Evidence and document integrity

Decisions under this framework are based on verified evidence: the LICENSE
text and its published checksum (recorded in the README), the repository
history, and documents the parties supply. Nova does not rely on
unverifiable claims — of ownership, of authorship, or of what the license
says. Ownership verification and its limits are recorded in
[ownership verification](ownership-verification.md): Nova Inc. is the
owner-declared copyright owner of the NASL text, not independently
verified, and the same standard of proof applies to anyone else's claim.

## 12. Limits of Nova's support

To be explicit, Nova does not:

- provide legal representation or legal opinions (Section 8);
- decide who owns a project (Sections 3 and 7);
- guarantee outcomes in any dispute;
- change the license of Jerry's project or of any project it does not own;
- monitor the internet for violations — enforcement begins with a report
  under Section 7;
- modify the license text outside the documented owner-decision process.

## 13. Jurisdiction and legal review

Governing law for NASL is stated in Section 12 of the LICENSE: the laws of
the State of Delaware and applicable United States federal law, with the
state and federal courts located in Delaware having exclusive jurisdiction.
That is an owner decision recorded in the decision register, not a choice
this document makes or can change.

No legal review of NASL has been completed and no enforceability claims are
made; both remain open in [open issues](open-issues.md) and in the
release gates. This framework describes the license text as written. It is
not a representation that any court has construed it, and it is not legal
advice.

## 14. Document versioning and governance

This document is part of the NASL repository documentation. Changes to it
follow the same documented change process as the rest of the repository:
corrections are recorded in the change report, and anything that would
change what the LICENSE says is an owner decision under
[project governance](project-governance.md) and the
[versioning policy](versioning.md), not a documentation edit. If this
document and the LICENSE conflict, the LICENSE prevails, and the conflict
is a defect in this document to be corrected.
