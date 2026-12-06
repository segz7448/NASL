# Nova support and enforcement framework

This document explains how Nova Inc. maintains and supports the Nova
All-purpose Software License (NASL): what Nova does, what a project owner
does, what attribution the license requires, what happens when someone
alleges a violation, and how a project owner's lawyer can ask Nova for
official licensing documents. It supplements the [LICENSE](../LICENSE) text.
It does not create new obligations and it does not amend NASL. Where this
document and the LICENSE differ, the LICENSE prevails. This document is not
legal advice.

The framework is written around one running example: **Jerry**, a developer
who owns an original software project published on GitHub and licenses it
under NASL, and **Alex**, another developer who forks it. The same example is
used throughout so each rule has a concrete case.

**How to read the labels.** Statements in this document that describe what
the LICENSE requires are marked **[NASL condition]** and cite the section.
Everything else is marked **[Guidance]** (explanation or good practice that
the LICENSE does not require), **[Copyright law]** (a matter of general law
outside the license text, which depends on the facts and the jurisdiction),
or **[Not approved]** (a proposed change that the owner has not approved and
that is not part of any license). A **[Guidance]** statement is never a
license condition.

## 1. Purpose and scope

This framework describes Nova's role in maintaining and supporting its
licensing models: NASL here, and the Nova Source Available License (NSAL),
which has its own corresponding document in the NSAL repository. The same
support philosophy applies to both licensing models, while their operative
terms remain separate and authoritative: NASL stays NASL, NSAL stays NSAL,
and neither this document nor its NSAL counterpart copies one license's
terms into the other.

This document is explanatory documentation. It is not the operative
license. The operative [LICENSE](../LICENSE) controls if there is a
conflict. This document creates no additional legal obligation and does not
change what either license requires. It describes Nova's administrative and
documentary support role, not a legal service.

**Nova and the project owner have different responsibilities.** Nova
maintains the license: its text, versions, documentation and public records.
The project owner, such as Jerry, owns and runs the project that uses the
license: proving ownership, applying the license, keeping notices correct,
watching for misuse, hiring a lawyer and deciding whether to act. Sections 2,
3 and 8 set this out, and Section 12 lists what Nova does not do.

The framework exists so that anyone using, adopting or relying on NASL can
find one accurate description of:

- who owns and maintains the license text (Nova Inc.);
- who owns a project published under NASL (that project's owner);
- what attribution and notice NASL actually requires, stated as conditions
  the LICENSE already contains;
- how an alleged violation is handled: what the project owner does, and the
  separate matters Nova itself handles;
- what support Nova provides to project owners, adopters and recipients;
- what Nova does not provide: legal representation, legal opinions,
  ownership decisions and enforcement on behalf of every adopter;
- how lawyers acting for project owners can ask Nova for official documents.

Projects licensed under NASL, such as Jerry's, are governed by their own
owners. Nova governs the license, not the projects that use it.

### The ownership picture

```
                    JERRY
             Original project owner
                       |
                       |
              Creates original work
                       |
                       v
              JERRY'S ORIGINAL CODE
                       |
                       |
             Selects a Nova license
                       |
              +--------+--------+
              |                 |
             NASL              NSAL
              |                 |
              +--------+--------+
                       |
                       v
                ALEX FORKS IT
                       |
                       v
                ALEX MODIFIES IT
                       |
             +---------+---------+
             |                   |
       Jerry retains        Alex may own
       original copyright   original contribution
             |                   |
             +---------+---------+
                       |
                       v
             Applicable license terms
             continue to govern the work
```

In ordinary language: Jerry creates his project and owns the copyright in
his original work, subject to any actual third-party rights, assignments or
other arrangements. He picks a Nova license and applies it. Alex forks the
project and changes it. Forking does not transfer Jerry's copyright, and
modifying the project does not make Alex the author of Jerry's original
work. Alex may own the copyright in the new material Alex independently
creates, and owning that does not make Alex the owner of Jerry's project.
The license that Jerry chose keeps governing the licensed work in both
copies. Nova does not own Jerry's project, and not every contribution
belongs to Jerry. **[Guidance]** The figure shows both Nova licenses because
the same ownership picture holds for both. It does not mean the two licenses
have the same conditions. This repository is NASL, and only NASL conditions
are described as conditions in this document.

## 2. Nova's role as license maintainer

This section keeps four things apart: Nova's rights in its own materials,
Jerry's copyright in his own project, the responsibilities of someone who
adopts the license, and the role of a lawyer whom a project owner hires.

**Nova's rights in its own materials.** Nova Inc. authors and maintains the
NASL text. It is named as the owner of the copyright in the NASL text on the
owner's own declaration, which has not been independently verified
([ownership verification](ownership-verification.md)). Concretely, Nova:

- publishes the official NASL text and its versions, under the
  [versioning policy](versioning.md);
- maintains the documentation, version history, explanatory material and
  public change records in this repository;
- decides changes to the license text, under
  [project governance](project-governance.md). Any change to the LICENSE is
  an owner decision;
- maintains this support framework, answers license questions that can be
  answered from the text, and points readers to the LICENSE for anything
  binding;
- supplies official documents and available factual records within its
  authority (Sections 9 and 10);
- protects its own license text, name, logo and documentation, as Section 7
  describes. This is Nova's own right and is kept separate from Jerry's.

**Jerry's copyright in his own project.** Jerry's rights belong to Jerry.
Nova's authority over its license documents does not make Nova the copyright
owner of projects that use them, and it does not make Nova the enforcement
authority for Jerry's project or for any other adopter's project. NASL
Section 6: applying the License does not transfer ownership of the software
to the authors of the License, the Licensor, or any Contributor. NASL
Section 5: a contribution is licensed under the license terms; it is not an
assignment.

**The responsibilities of an adopter.** Whoever adopts NASL, as Jerry does,
applies the correct license text, keeps the required notices, and, because
**[NASL condition]** the "About this document" section of the LICENSE makes
it a condition of reproducing the license text, shows the Nova identity
(logo and license statement) in the project README under its license
heading.

**A lawyer the project owner hires.** The lawyer is independent. The lawyer
acts for the project owner and not for Nova. A lawyer may ask Nova for
official documents (Section 10). The request does not make the lawyer
Nova's agent, and it does not make Nova the lawyer's or the owner's
representative.

**If Nova receives a complaint about Jerry's copyright.** For example,
someone writes to Nova that a fork copied Jerry's code without keeping his
notices. Nova does not act as Jerry's enforcement representative. Jerry, with
the lawyer he chooses, decides what to do. Nova may point the person to the
LICENSE text and may supply its own official documentation and available
factual records if Jerry's lawyer asks for them. Nova does not promise to
investigate, to contact the alleged violator, or to obtain a correction.

**If Nova receives a complaint about Nova's own license identity.** This is
a separate matter and it is described in Section 7, part B.

## 3. Project owner and copyright ownership

NASL is a direct license from each copyright owner to every recipient
(Section 2). Publishing a project under NASL does not transfer the project's
copyright to Nova or to anyone else, and NASL contains no assignment clause.
**[NASL condition]** (Sections 5 and 6).

Applied to the example: Jerry owns his original software project on GitHub,
to the extent established by his actual rights and ownership evidence.
Publishing it under NASL does not change that. Jerry is the copyright owner
of his project; Nova is the owner and maintainer of the license text itself.
A fork, contribution, modification or redistribution does not automatically
transfer ownership of Jerry's original project to anyone. These are separate
ownerships, and neither comes from the other. Ownership of a project is
established by actual ownership or authority evidence, such as who wrote the
code, any employment or contractor terms, and any assignment. It is not
established by choosing a license, by publishing on GitHub, or by Nova
repeating the owner's claim.

The distinctions that matter:

- Copyright in the original project: Jerry's, for what Jerry created.
- Copyright in an individual contribution: the contributor's, for what the
  contributor independently created, unless a separate written agreement
  assigns it.
- Permission to use the original project: what NASL grants to recipients.
- Permission to use a contribution: the license stated in NASL Section 5.
- Ownership of NASL itself: Nova's, as the owner has declared.

The project owner keeps the responsibilities that come with ownership:

- establishing and maintaining evidence of their ownership or authority to
  license the project;
- selecting the appropriate license and applying it correctly;
- maintaining accurate copyright and attribution notices;
- maintaining their project repository;
- monitoring suspected misuse, if they choose to;
- preserving relevant evidence;
- deciding whether to contact an alleged violator, whether to seek legal
  advice, and whether to pursue legal action;
- hiring and paying their own lawyer, and giving that lawyer the project
  records and evidence;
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
work** is a work based on the original; the LICENSE defines "Derivative
Works" in Section 1. An **independent contribution** is new material a
contributor creates and submits. **Redistribution** is giving copies of the
Work or Derivative Works to others, in Source or Object form. **Original
copyright** is Jerry's copyright in what he created; **contributor
copyright** is a contributor's own copyright in what they independently
created. These are different things, and a person can hold one without
holding the other.

**[NASL condition]** Section 4 of NASL sets the conditions for
redistribution of the Work or Derivative Works, in Source or Object form. In
summary, a redistributor must: give each recipient a copy of the License
(4(a)); cause modified files to carry prominent change notices (4(b));
retain all copyright, patent, trademark and attribution notices from the
Source form (Section 4(c)); reproduce any NOTICE file (4(d)); and, when
presenting the Work or Derivative Works to others, display the Nova identity
(logo plus license statement) as the license text requires (Section 4(e) and
the "Nova identity display" paragraph). Hosted or SaaS use does not by
itself trigger the copy conditions, but presenting such a service triggers
the display duty. NASL does not require Derivative Works as a whole to be
licensed under NASL.

Permission to fork or modify depends on the applicable license, and all of
its conditions must be respected. These permissions are NASL's; they do not
apply equally to NSAL, whose terms differ (see the table in Section 5).
Every fork or derivative keeps the original ownership. Nova is not an owner
of any fork of Jerry's project, and Nova cannot change the license of
Jerry's project or of anyone's fork of it. Only Jerry, as the copyright
owner, can change the license of his own project. A contributor's own
contribution is licensed under NASL Section 5 to the Licensor and, through
it, to recipients.

**Example A (project adoption).** Jerry creates `github.com/jerry/example-project`:
his original source code, his copyright notice, his documentation. He applies
NASL by adding the unmodified NASL text as his `LICENSE` file and the Nova
identity under his README license heading, as the adoption guide shows
([adoption guide](adoption-guide.md)). Jerry remains the original project
owner to the extent established by his actual rights and ownership evidence.
Publishing under NASL neither proves nor removes that ownership.

**Example B (fork and modification).** Alex forks
`github.com/jerry/example-project` into `github.com/alex/example-project` and
changes some files. The fork is a separate repository. It does not transfer
ownership of Jerry's original work to Alex, and Alex does not need Jerry's or
Nova's permission to fork within the license. Alex's original changes may
carry Alex's own copyright, subject to the facts (for example an employment
relationship) and any agreements. The original license conditions continue to
govern the original licensed material in the fork. **[NASL condition]** If
Alex distributes the fork, Alex keeps the LICENSE, keeps Jerry's notices,
marks the changed files, reproduces any NOTICE file, and shows the Nova
identity where Alex presents the fork (Section 4). No additional attribution
beyond what the license requires is invented here.

**Example C (redistribution of a modified version).** A company publishes a
modified version of Jerry's project elsewhere, including inside a commercial
product. Under NASL that redistribution is permitted, commercial and
noncommercial alike (Section 2), provided the Section 4 conditions are met,
including the Nova identity display when the product is presented publicly.
Under NSAL the same act would be different: noncommercial redistribution must
meet NSAL Section 4.1, and commercial distribution requires a written
Commercial Agreement (NSAL Sections 3 and 4.4). Permission to modify or
redistribute under one license must not be assumed under the other. Purely
internal use that presents nothing outside triggers no redistribution
conditions under NASL.

**An attribution notice for a fork, as an example.** **[Guidance]** This is
an illustration of a good fork notice. NASL does not require this exact text.
The actual notice must be adapted to the project and the license. The
required parts are the ones in Section 4 above, which this example also
covers.

```
This project is based on:

Original project: Jerry's Project
Original author: Jerry
Original repository: [repository URL]
Original license: [NASL or NSAL version]

Modifications:
This fork contains modifications made by Alex.

Original copyright notices and applicable license
notices have been preserved.

Copyright in independently original contributions
remains subject to the applicable law and agreements.
```

The first four lines name the original project and its license, which is
useful to readers even where the license text does not demand a separate
credit line. The notice does not remove Jerry's own copyright notices from
the files. Those stay where they are, as Section 4(c) requires.

## 5. Attribution and copyright notices

The table below states NASL's attribution requirements exactly, beside the
corresponding NSAL 1.0 RC4 terms as they stood when this table was written (a historical comparison; NSAL 1.0 is now released and its published text controls; the separate source-available license in
the NSAL repository; NSAL is a different license and this column is
reference only). Every NASL entry cites the LICENSE section that contains it;
nothing here adds a requirement the LICENSE does not contain. Where the
licenses differ, the difference is stated. The **Classification** column
says what kind of statement the NASL entry is: an express operative NASL
condition, an explanatory recommendation, a matter of copyright law outside
the license text, or a proposed policy change not yet approved. A
recommendation is never presented as a condition.

| Attribution issue | NASL actual requirement | NSAL 1.0 RC4 actual requirement | Classification of the NASL entry | Documentation action |
| --- | --- | --- | --- | --- |
| Original copyright notices | Section 4(c): retain all copyright, patent, trademark and attribution notices from the Source form in Derivative Works that You distribute, except notices that do not pertain to any part of the Derivative Works | Section 4.1(b): keep all copyright, patent, trademark, attribution and NSAL notices from the Source Form | Express operative NASL condition (4(c)) | Stated as a condition in Sections 4 and 5 |
| License text or license notices | Section 4(a): give each recipient a copy of this License | Section 4.1(a): give every recipient a copy of the license text | Express operative NASL condition (4(a)) | Stated as a condition in Section 4 |
| Original project owner credit | No separate credit condition beyond retaining notices under 4(c) and reproducing NOTICE under 4(d). Naming the original project or owner elsewhere is not required | No separate credit condition beyond the notices kept under 4.1(b) and NOTICE under 4.1(d) | Explanatory recommendation: extra credit is good practice, not a NASL condition | Shown as an optional example (Section 4) |
| Identification of modified files or versions | Section 4(b): modified files must carry prominent notices stating that they were changed | Section 4.1(c): mark each changed file, say what was changed and who changed it, and keep earlier change notices | Express operative NASL condition (4(b)). Naming the person who changed a file is not part of 4(b) | Stated as a condition in Section 4 |
| Fork attribution | 4(c) and 4(d) apply to every distributed Derivative Work, so a distributed fork must retain notices and any NOTICE file. A statement on a fork's README that it is a fork is not required | 4.1(b) to (d) impose the same retention on every noncommercial Distribution | Express operative NASL condition for notices (4(c), 4(d)); the fork statement is an explanatory recommendation | Both parts shown in Example B and the fork notice example |
| Redistribution requirements | 4(a) to (e), for commercial and noncommercial redistribution alike, for copies actually distributed | 4.1(a) to (d) plus 4.4: noncommercial only; commercial distribution needs a written Commercial Agreement | Express operative NASL condition (Section 4) | Stated as a condition in Section 4 |
| Additional notices | 4(d) permits adding one's own attribution notices alongside NOTICE, provided they cannot be construed as modifying the License. Section 4(e) and the "Nova identity display" paragraph make the Nova logo and license statement part of presenting the software. "About this document" in the LICENSE makes displaying that identity a condition of reproducing the license text | 4.1 permits adding one's own copyright notice and attribution to Original Modifications; Sections 11.4 to 11.6 make showing and keeping the animated NOVA INC. logo and the NSAL-CREDITS.md notice file a condition of every right | Express operative NASL condition (4(d), 4(e), "About this document") | Stated as a condition in Sections 2 and 4 |
| Falsely claiming Jerry's original work as one's own | The LICENSE has no separate express prohibition on a false claim of authorship or ownership. The conditions in 4(a) to 4(e) still apply to what is distributed | The NSAL conditions apply in the same way to their own text. This is not compared further here | Matter of copyright law outside the license text. A separate express prohibition is a proposed change: **[Not approved]**, see Section 7, Decision 1 | Explained in Section 7; no license text is changed |
| Commercial use | Section 2: permitted without approval or a fee | Section 3: requires a written Commercial Agreement with the Licensor | Express operative NASL permission (Section 2) | Stated in Example C |
| Hosted or SaaS use | Hosting alone triggers no copy conditions; presenting the hosted software publicly triggers the Nova identity display duty | Commercial hosting is Commercial Use and needs a Commercial Agreement; the logo duty under Section 11.4 still applies | Express operative NASL condition (Section 4, hosted paragraph and display paragraph) | Stated in Section 4 |

Two things must not be confused. Preserving the notices the license requires
is a condition of the license. Giving additional public credit beyond those
notices, for example naming the original project on an about page the
license does not require, is a recommended practice and is not a NASL
condition. And because the display duty is a license condition in both
texts, removing the Nova identity where the license requires it is a failure
to meet a license condition in both cases, subject to the cure process each
license provides.

**Attribution scope is an open owner question.** NASL's attribution
conditions apply to copies that You actually distribute, and they are the
conditions in Section 4 and no others. Whether the owner wants a different
scope (for example separate notice rules for unmodified and modified
copies) is pending and is recorded as Decision 2 in
[open issues](open-issues.md). Until the owner decides, this document
describes only the existing scope and **[Not approved]** changes are not
part of NASL.

## 6. Contributions and modified projects

**[NASL condition]** Section 5 of NASL: a contribution intentionally
submitted for inclusion is licensed under this License, without additional
terms, unless the submitter explicitly states otherwise or a separate
agreement says otherwise. It is not an assignment. The license that applies
is a grant only of the rights the submitter owns or is authorized to license.
A contributor keeps the copyright in their own contribution, subject to the
actual circumstances (for example an employment relationship). Contribution
does not make the contributor the owner of the original repository, and the
applicable license determines what permissions exist for the original
licensed material.

Applied to the example, with the roles kept apart:

- Jerry owns the copyright in Jerry's original work.
- Alex may own the copyright in Alex's independently original contribution.
- Jerry receives the rights that the applicable license grants for Alex's
  contribution (NASL Section 5). That is a license. It is not ownership.
- Alex does not automatically acquire Jerry's original copyright, and Jerry
  does not automatically acquire Alex's copyright.
- Nova does not acquire ownership of either person's project merely because
  a Nova license was selected.

This framework does not assume that any contributor has assigned copyright
to Jerry. An assignment exists only if a separate written agreement signed
by the copyright owner says so (NASL Section 5). Where a submitter is not
the copyright owner of what they submit, for example a contractor's or
employer's work, the copyright owner keeps ownership and the submitter grants
only the rights they are authorized to grant (NASL Section 5).

This repository's own [CONTRIBUTING.md](../CONTRIBUTING.md) is a process
document: it describes how to propose changes to the NASL text and states
that a contribution is licensed, not assigned. It is not a contributor
license agreement and not an assignment mechanism, and it transfers no
copyright. No contributor ownership transfer is invented here, for this
repository or for Jerry's.

## 7. Alleged license violations

Three different things are easy to confuse here, and this section keeps them
apart: Jerry's enforcement of his own rights (part A), Nova's protection of
its own license identity (part B), and Nova's provision of official
documents and available factual records (part C). Independent legal
representation is a fourth, separate matter, and Nova does not provide it
(Section 8).

**What counts as a violation depends on the situation.** These situations
are not the same and are not automatically the same legal matter:

1. Someone claims ownership of Jerry's entire original project.
2. Someone claims ownership of their own original contribution.
3. Someone removes Jerry's copyright notice.
4. Someone removes a required license notice.
5. Someone misrepresents the origin of the project.
6. Someone modifies and redistributes the project and preserves the
   required notices.
7. Someone fails a specific operative license condition.

Number 6 can be fully compliant. Numbers 3, 4 and 7 can be a failure to meet
a condition of NASL, which Section 11 of NASL treats as a violation of the
License, depending on the condition and the facts. Numbers 1, 2 and 5 are
not themselves one of the conditions in NASL Section 4. They can still matter
under copyright law and other law.

**Not every dispute is a license breach, and nothing here is a crime by
default.** An alleged license violation or copyright infringement is not
automatically a criminal offence. Do not treat every attribution dispute as
a crime. Civil and criminal consequences depend on the conduct, the
applicable law and the jurisdiction. Nothing in this framework guarantees
any enforcement outcome. Remedies depend on the license, the facts and the
jurisdiction. Nothing is invented as a prohibition that the LICENSE does not
contain.

### A. What the project owner does

Jerry enforces his own rights, if he chooses to. **[Guidance]** A project
owner who suspects a violation should:

1. Identify the original project and its official repository.
2. Identify the applicable license and version.
3. Preserve the relevant URLs and repository references.
4. Preserve the relevant commits and files.
5. Preserve relevant dates and repository history.
6. Compare the original work with the disputed material.
7. Identify the specific license condition allegedly violated.
8. Avoid making unsupported public accusations.
9. Consult their own lawyer.
10. Decide independently whether to pursue enforcement.

**Preserving evidence.** **[Guidance]** Save the URL of each page, the commit
hashes and file paths involved, the dates of the commits, and a copy of the
disputed files as they appear. Keep a note of when and how you captured each
item. Do not alter the originals. A checksum of a saved file shows that two
copies match. It does not prove who owns the code. Section 11 explains these
limits.

**The cure period.** **[NASL condition]** NASL Section 11: rights terminate
automatically as of the date of a violation, and a party who cures the
violation within thirty (30) days after the date it becomes aware of it has
its rights automatically reinstated as of the date the violation is cured.
That is what the license says. How it applies to a particular dispute is for
Jerry and his lawyer.

Nova does not do these things for Jerry. Nova does not take over the
monitoring, the evidence, the decision to act, or the cost.

### B. What Nova does to protect its own license identity

This is a separate process. It is about Nova's own materials, not about
Jerry's project. It applies when the matter concerns:

- the NASL text itself, for example an altered text presented as the official
  NASL, which "About this document" in the LICENSE says is not permitted;
- the names "Nova", "Nova All-purpose Software License" and "NASL", which
  Section 7 of NASL reserves;
- the Nova logo and the Nova identity statement as Nova's own licensing
  identity;
- Nova's official documentation, presented falsely as something it is not.

For such a matter Nova may, at its discretion: check the report against the
LICENSE text and its own published materials; tell the reporter if the
matter does not concern Nova's own materials, in which case it belongs to the
project owner; and, where it does, ask the person responsible to correct it
and record the outcome in the issue thread. Nova promises no investigation,
no timing and no result. Whether Nova has an enforceable right in a particular
case is not established by this document, and this document does not say that it is.
Nova's separate right to protect its own materials is not removed by this
framework, and it is not Jerry's right.

### C. What Nova does with official documents and records

**[Guidance]** When a documentary request arrives from a project owner or an
authorized lawyer through the published channel (Section 10), Nova:

1. Receives the request and records it in the issue thread.
2. Identifies which official license and version are relevant.
3. Determines whether the requested document or record exists.
4. Determines whether Nova is authorized to disclose it.
5. Supplies available official materials where appropriate.
6. Says so when a requested record does not exist or cannot be verified.
7. Preserves the integrity of its official published documents and records.

### What Nova does not do in a violation matter

Nova does not promise to investigate, prosecute, adjudicate, contact an
alleged violator on Jerry's behalf, obtain a correction for Jerry, or enforce
Jerry's rights. Nova does not become Jerry's lawyer, enforcement
representative or private investigator. Nova does not promise a court
outcome or a criminal prosecution.

**Nova does not adjudicate ownership.** If the dispute is about who owns the
project, for example someone claims Jerry's project is theirs, Nova does not
decide it. Nova requires verified evidence of ownership before treating an
ownership claim as established, and unresolved competing claims stay
unresolved: the parties resolve them, or a court does. Nova's records
reflect only what is verified.

**Example D (alleged removal of required notices).** A fork of Jerry's
project on another hosting site strips Jerry's copyright notices, the
license text and the Nova identity display, and then distributes copies. This
is different from a dispute over who owns the code. **[NASL condition]**
Removing notices that Section 4(c) requires, omitting the License copy that
4(a) requires, or dropping the display that 4(e) requires can be a failure to
meet a condition of NASL, depending on the facts. It may also implicate other
legal rights, depending on the facts and applicable law. Jerry may preserve
evidence (URLs, commits, dates) and consult his own lawyer. Jerry decides
whether to contact the fork's owner and whether to pursue the matter. Nova
does not automatically become the enforcement agent. If Jerry's lawyer asks,
Nova can supply the official LICENSE text, version history and checksums.
Section 11 of NASL provides that a person who cures within thirty (30) days
after becoming aware of a violation has their rights automatically reinstated
as of the date of cure.

**Example E (false ownership claim).** Alex forks Jerry's project, renames it
and tells people Alex wrote the original. Compare the two ways Alex could
handle it. Incorrect: Alex changes the README and announces that Alex created
the original project. Correct: Alex identifies the project as a fork or
derivative of Jerry's original project, preserves the applicable notices,
identifies Alex's own modifications and does not claim Jerry's original work
as Alex's own. The example does not determine legal liability on its own.

These are different situations and must not be treated as legally identical:
claiming ownership of one's own original contribution, claiming ownership of
the whole original project, removing copyright notices, misstating the
project's origin, and failing a specific license condition.

- A claim of ownership is not automatically the same as removing copyright
  notices. Whether it also involves removed notices is a question of fact.
- Ownership of a contributor's original work is different from ownership of
  Jerry's original project.
- A false claim may have legal consequences depending on the facts and the
  applicable law. It is not, by itself, a crime and not, by itself, a breach
  of a NASL condition.
- NASL's conditions stay relevant: Alex must still keep Jerry's original
  notices and the License text (Sections 4(a) and 4(c)) in what Alex
  distributes. A false claim of authorship does not remove those conditions.
- Jerry decides whether to obtain legal advice and whether to pursue
  enforcement.
- Nova supplies available official licensing records, and does not decide the
  dispute.

The LICENSE does not contain a separate express prohibition on falsely
claiming authorship or ownership of the original upstream project, and this
document does not state one. Whether NASL (and NSAL) should add one is a
**[Not approved]** proposal that would change an operative license. It is
recorded as **Decision 1, pending the owner's decision**, in
[open issues](open-issues.md), with the options A (add a condition to both
licenses), B (keep the current texts and explain existing copyright and
attribution rules in the documentation) and C (prepare proposed clauses for
both, and implement none until separately approved). No clause is drafted
here and no license text is changed.

## 8. Project owner legal representation

Each project owner is responsible for obtaining their own legal
representation. The project owner chooses their own lawyer, enters their own
relationship with that lawyer, and is responsible for their own legal fees
and decisions.

Nova provides license documentation, the text itself, and the support
described in Section 9. Nova does not provide legal representation to
project owners, does not automatically represent them, does not promise
litigation assistance, and nothing in this repository creates an
attorney-client relationship between Nova and anyone, not with the project
owner and not with the project owner's lawyer. Supplying official licensing
documents does not create such a relationship either.

Applied to the example: if Jerry needs a lawyer for a dispute over his
project, a demand letter, or advice about enforcing his own rights, Jerry
hires his own independent attorney. Nova does not act as Jerry's lawyer, does
not pay for one, and does not give legal opinions on the strength of his
case.

## 9. Support available from Nova

Every item below is something Nova can provide today from what is in this
repository, or is stated as limited. Nothing here promises a service that has
not been implemented. The support is documentary and administrative. It is
not legal representation, and an informal explanation is not a binding legal
opinion.

**A. Official license materials**

- the official license text (the LICENSE file);
- the version history ([versioning policy](versioning.md) and
  [changelog](../CHANGELOG.md));
- the checksum of the LICENSE, recorded in the README and in the
  [change report](change-report.md);
- the canonical repository reference, `github.com/segz7448/NASL`. A canonical
  website and download are not yet verified (see
  [release readiness](release-readiness.md), gates G and H).

**B. Official documentation**

- the [adoption guide](adoption-guide.md), the
  [redistribution guide](redistribution-guide.md), attribution guidance in
  Sections 4 and 5 of this document, and the [FAQ](faq.md);
- the published explanatory material in `docs/`, and the supporting
  templates in `templates/`.

**C. Administrative records**

- the published change records (the [changelog](../CHANGELOG.md) and the
  [change report](change-report.md));
- the other records Nova actually maintains in this repository, such as the
  decision register and the release readiness checklist, which Nova is
  authorized to disclose because they are published;
- verified version information, as the repository history shows it;
- documentary evidence that exists in the repository history. Nova does not
  create records that did not exist.

**D. Support for a project owner's lawyer**

- official copies of the documents above;
- clarification of which license version applies to a stated copy;
- authenticity and checksum information for the official LICENSE;
- records that Nova actually maintains and is authorized to disclose.

**E. Limits**

- no legal representation;
- no guarantee of enforcement;
- no automatic investigation;
- no promise of a court outcome;
- no invented evidence.

## 10. Requests from project owners' lawyers

This section is the support request procedure. A project owner, or a lawyer
the owner has authorized, may ask Nova for the official licensing documents
in Section 9. The channels this repository actually has are:

1. **Where to submit.** Open an issue in this repository using the
   license-text or documentation issue template. The issue is public. The
   owner stated on 2026-12-05 that the official licensing contact is
   osh@novamail.store. Delivery to that address was not tested, and it
   promises no response time. A request sent there is still a request for
   official documents only, and Nova answers it within the limits of this
   document.
   **BLOCKED: confidential requests.** The owner has not confirmed that this
   mailbox is suitable for confidential or personal material, and no
   separate private channel is verified. [SECURITY.md](../SECURITY.md) refers
   to a channel the owner publishes in the repository profile, and the public
   GitHub profile lists no email address. Owner action required to unblock:
   confirm in writing whether osh@novamail.store may receive confidential
   requests, and then record that in this document and in SECURITY.md. Until
   then, do not put confidential or personal information in a public issue
   or in an email to that address.
2. **What to include.** The lawyer's name and professional contact details;
   the identity of the client; confirmation of the lawyer's authority to make
   the request; the project repository URL; the applicable license and
   version; the relevant issue; the exact documents or records requested; the
   reason the records are relevant; and any applicable deadline. State whether
   the request comes from the owner or from authorized counsel. Do not send
   unnecessary sensitive information.
3. **Which license and project.** Name the license as NASL and the version
   (for example "NASL, Version 1.0") and give the project's repository URL.
   Nova can then say whether the request concerns a Nova license.
4. **If the matter involves a claim of ownership**, attach or describe the
   evidence of ownership. Nova requires verified evidence of ownership before
   treating an ownership claim as established. It does not accept a bare
   assertion, from a lawyer or from anyone else, and it does not certify that
   a person owns a project because they say so.
5. **Confirming receipt and recording.** Nova acknowledges the request by a
   comment in the same issue thread and the thread is the record of the
   request and of Nova's response. Nova promises no response time.
6. **How Nova checks the request.** Nova reviews whether the request
   concerns a Nova license, whether the requester has established
   appropriate identity and authority, whether the requested record exists,
   whether Nova is authorized to disclose it, whether confidentiality or
   privacy restrictions apply, and whether the request needs clarification.
7. **What Nova can provide.** Approved materials it actually possesses and is
   authorized to disclose: the license text, its versions, its checksums, the
   change history and the published documentation in this repository.
8. **What Nova cannot provide.** Legal advice, legal representation, a
   statement that a person owns a project, an opinion on the strength of a
   dispute, records that do not exist, records it cannot verify, records it
   is not authorized to disclose, and participation in court proceedings.
9. **Confidentiality and personal data.** Requests in a public issue are
   public. Nova asks requesters not to include confidential or personal
   information there, and Nova will not publish more personal data than the
   requester already put in the thread. The confidentiality of the
   official licensing contact is not confirmed (see item 1).
10. **If the request exceeds Nova's authority or capability.** Nova says so
    in the thread and explains the limit. If Nova does not possess a
    requested record, it says so. If Nova cannot verify a requested fact, it
    says so. Any additional help would need a separately agreed scope,
    applicable law and actual capability. Nothing in this document promises
    it.

**An example request.** **[Guidance]** This is an illustrative template, not
a mandatory legal form. It is meant to be adapted and pasted into an issue.

```
Subject: Official Nova License Documentation Request

Project name:
Project repository:
Project owner:
Applicable Nova license:
License version:
Requester's name:
Requester's role:
Law firm, if applicable:
Authorization confirmation:

Requested official documents:
1.
2.
3.

Purpose of request:

Relevant public repository references:

Preferred response method:

Declaration:
This request seeks official licensing documentation
and factual records available from Nova. It does not
constitute a request for Nova to provide legal
representation or legal advice.
```

Nova is not obligated to act as counsel for the project owner. It does not
decide ownership (Sections 3 and 7), and it promises no response deadline and
guarantees neither outcomes nor cooperation beyond what this document states.
The full list of what Nova does not do is in Section 12.

## 11. Evidence and document integrity

An official Nova document, such as the LICENSE, this framework, and the
guides, is published and maintained by Nova in this repository. An externally
supplied record, such as something a project owner, a lawyer or a platform
provides, is not a Nova document, and Nova does not vouch for it by receiving
it.

Where Nova supplies or cites a document, the relevant descriptors are, as
applicable: its title, version, publication date, source, SHA-256 checksum
(the LICENSE checksum is recorded in the README), the repository commit
reference, the retrieval date, whether it is a published original, a copy or
a supplied record, and its known limitations.

These descriptors have limits. A checksum proves that two copies of a file
match; it does not prove copyright ownership or authorship. A Git commit
reference proves that content existed in a repository at a point in the
repository's history; it does not prove every legal element of ownership.
Nova does not promise that any evidence will be admissible in court:
evidence is assessed under the applicable legal rules, which vary. Nova does
not fabricate evidence and does not create retrospective records that did not
exist.

## 12. Limits of Nova's support

To be explicit, Nova does not:

- provide legal representation or legal opinions, or create an
  attorney-client relationship with anyone (Section 8);
- automatically provide a lawyer to every adopter, pay an adopter's legal
  costs, or file lawsuits on behalf of license adopters;
- automatically represent license adopters or act as their enforcement agent,
  litigation team or private investigator;
- guarantee enforcement, litigation outcomes, or that an alleged infringer
  will be punished or prosecuted;
- investigate every alleged infringement, or contact an alleged violator on a
  project owner's behalf (Section 7);
- assume or acquire ownership of projects that merely use a Nova license;
- decide who owns a project (Sections 3 and 7);
- replace the project owner's independent legal advice;
- change the license of Jerry's project or of any project it does not own;
- monitor the internet for violations;
- modify the license text outside the documented owner-decision process;
- create legal obligations beyond the operative license through explanatory
  documentation alone, including this document.

## 13. Jurisdiction and legal review

Copyright, contract and enforcement rules differ by jurisdiction, and no one
country's rules automatically govern every project. For the NASL text
itself, Section 12 of the LICENSE chooses the laws of the State of Delaware
and applicable United States federal law, with the state and federal courts
located in Delaware having exclusive jurisdiction over disputes about the
License. That is an owner decision recorded in the decision register, not a
choice this document makes or can change; how it applies to any particular
project or dispute still depends on the facts and the applicable law.

The owner states that the attorney review of NASL is complete and passed
(reviewing attorney Caleb Williams (15 years of experience, law firm APEX; owner-stated, not independently verified); see [legal review status](legal-review-status.md)). No enforceability claim
is made for any particular dispute. This framework creates no new operative
legal obligation. It describes the license text as written. It is not a representation
that any court has construed it, and it is not legal advice.

## 14. Document versioning and governance

Nova maintains this document as part of the NASL repository documentation.
Revisions are recorded in the change report and the changelog, and anything
that would change what the LICENSE says is an owner decision under
[project governance](project-governance.md) and the
[versioning policy](versioning.md), not a documentation edit. The current
version of this document is the one on the repository's default branch;
historical versions are identified by their commit in the repository history,
and superseded verification records in the change report are labelled
historical. No approval, signing or certification process beyond the
repository's documented conventions is claimed or invented. If this document
and the LICENSE conflict, the LICENSE prevails, and the conflict is a defect
in this document to be corrected.
