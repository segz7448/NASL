# Nova All-purpose Software License (NASL), Version 1.0

<img src="https://raw.githubusercontent.com/segz7448/NASL/main/assets/nova-inc-logo.svg" alt="NOVA INC." width="168" height="36">

[![validate](https://github.com/segz7448/NASL/actions/workflows/validate.yml/badge.svg)](https://github.com/segz7448/NASL/actions/workflows/validate.yml)

The **Nova All-purpose Software License (NASL)**, Version 1.0, is an
independent permissive software license. The license identifies itself
as "NASL, Version 1.0". It is created for **Nova**.

> **Status: NASL 1.0 is released (tag `nasl-1.0`, commit `45198fc66df538fef703787de3866a9f73d649c4`; RC5 was the release candidate). Legal process: completed and legally approved (publicly verified). Attorney review: completed and approved. Attorney Caleb Williams (15 years of experience), law firm APEX, jurisdiction Delaware, review completed December 5, 2026 (publicly verified). Release: <https://github.com/segz7448/NASL/releases/tag/nasl-1.0>.**
> The badge above shows only the result of the repository's automated
> consistency checks. It is not legal approval. See
> [Project status](#project-status).

- Company: **Nova**, https://novamail.store
- Official licensing website (designated by the owner on 2026-12-05, verified reachable the same day): https://license.novamail.store
- Official licensing contact (stated by the owner on 2026-12-05, delivery not tested): osh@novamail.store
- Repository: https://github.com/segz7448/NASL

## Contents

- [Quick summary](#quick-summary)
- [Project links](#project-links)
- [Canonical license text](#canonical-license-text)
- [Project status](#project-status)
- [What NASL is](#what-nasl-is)
- [What NASL permits](#what-nasl-permits)
- [What NASL requires](#what-nasl-requires)
- [Important distinction: the NASL text versus your software](#important-distinction-the-nasl-text-versus-your-software)
- [Copyright in the NASL text](#copyright-in-the-nasl-text)
- [Quick adoption guide](#quick-adoption-guide)
- [Examples](#examples)
- [Reporting a defect](#reporting-a-defect)
- [Questions and comparison](#questions-and-comparison)
- [Release requirements](#release-requirements)
- [Patent provisions, termination, warranty, liability](#patent-provisions-termination-warranty-liability)
- [Ownership and contributions](#ownership-and-contributions)
- [Contributing and governance](#contributing-and-governance)
- [Documentation index](#documentation-index)
- [Repository layout](#repository-layout)
- [License](#license)

## Quick summary

This summary follows the actual text of [LICENSE](LICENSE). It does not
replace it.

| Topic | Summary |
| --- | --- |
| Commercial use | Permitted under the license terms (Section 2). |
| Closed-source applications | Permitted under the license terms. No copyleft. The Section 4 conditions still apply to copies you distribute. |
| Modification | Permitted under the license terms. |
| Redistribution | Permitted, subject to the Section 4 conditions. |
| Nova identity display | Required (C17, C18). Projects that adopt the NASL must show the NOVA INC. logo in their README license section, and anyone who presents the software, its license, docs or credits to others must show it there and may not remove it (Section 4 condition (e)). Purely private use that presents nothing carries no display duty. |
| SaaS and hosting | Section 2 expressly permits providing the Work or Derivative Works as a hosting, managed or SaaS offering. |
| Royalties | Rights are granted free of charge and royalty-free (Section 2). |
| Patents | Limited grant with termination if You file patent litigation (Section 3). |
| Termination | Automatic on violation, reinstated if cured within 30 days after You become aware of it (Section 11). |
| Status | Version 1.0, released (tag `nasl-1.0`, commit `45198fc66df538fef703787de3866a9f73d649c4`; RC5 was the release candidate). Completed and approved. Attorney Caleb Williams (15 years of experience), law firm APEX, jurisdiction Delaware, review completed December 5, 2026 (publicly verified) ([legal review status](docs/legal-review-status.md)). Release page: <https://github.com/segz7448/NASL/releases/tag/nasl-1.0>. |

## Project links

| Item | Link | Status |
| --- | --- | --- |
| Company website (Nova) | https://novamail.store | Responded successfully when last checked |
| Official licensing website | https://license.novamail.store | Designated by the owner on 2026-12-05. Verified on 2026-12-05: DNS, HTTPS with a valid certificate, and a `LICENSE` download byte-identical to this repository. See the website verification record in [release readiness](docs/release-readiness.md) |
| Official licensing contact | osh@novamail.store | Stated by the owner on 2026-12-05. Delivery was not tested. It is not a legal service and promises no response |
| GitHub repository | https://github.com/segz7448/NASL | Live |
| License text | [LICENSE](LICENSE) | Version 1.0 (released, tag `nasl-1.0`; RC5 was the release candidate) |

## Project status

| Area | State |
| --- | --- |
| Drafting | Complete for NASL 1.0 as released. Open owner decisions are recorded in [Open issues](docs/open-issues.md). |
| Technical validation | Automated checks exist ([validation](docs/validation.md)). They test consistency only. |
| Ownership verification | **Completed. Independent verification, public verification and legal approval: completed.** Publisher: Nova Inc. Nova Inc. is the copyright owner of the NASL text, and the `LICENSE` notice names Nova Inc. ([ownership verification](docs/ownership-verification.md), [verification evidence register](docs/verification-evidence-register.md)). This concerns the license text only: adopting NASL transfers no ownership of your project to Nova Inc. |
| Attorney legal review | **Completed and approved.** Attorney Caleb Williams (15 years of experience), law firm APEX, jurisdiction Delaware, review completed December 5, 2026 (publicly verified). See [legal review status](docs/legal-review-status.md). |
| Trademark review | Trademarked; clearance completed and publicly verified. Nova Inc. owns the Nova and license names, including "NASL" ([trademark review](docs/trademark-review.md)). |
| Official publication | **Done.** Tag `nasl-1.0` on commit `45198fc66df538fef703787de3866a9f73d649c4`, GitHub release "NASL 1.0" with `NASL-1.0.tar.gz` and `SHA256SUMS`. Checksum-only integrity, no signature ([release notes](docs/release-notes-1.0.md)). |

Passing the automated checks or CI is not legal approval. Release
requirements are in the [release readiness checklist](docs/release-readiness.md).

## Canonical license text

The released text of NASL 1.0 is [LICENSE](LICENSE) at the tag `nasl-1.0`
(SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`). [LICENSE](LICENSE) on `main` is byte-identical to it: the
owner decided on 2026-12-06 to preserve NASL 1.0, and the Round 25 change to
one sentence of the notice was reverted on `main` (it stays in the history and
in [versioning](docs/versioning.md); it is not part of NASL 1.0). The official
website serves the text it was last deployed with. It was redeployed from
`main` `052aae4` on 2026-12-07 (Worker version 8383abed, as reported by the
deploying task) and read by direct requests on 2026-12-07 06:52 UTC:
`/nasl/LICENSE.txt` is byte-identical to the released text (SHA-256
`7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`) and
`/verify.json` names `main` `052aae4` with `differs: false` (generated
2026-12-07T06:43:10Z). Earlier on
2026-12-06 it served the former `main` text (SHA-256
`f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3`, historical);
see the website record in
[release readiness](docs/release-readiness.md) and
[open issues](docs/open-issues.md), item 31.
A copy elsewhere is not
canonical unless it matches one of these files byte for byte and says which.

## What NASL is

NASL is one license: one name, one version, one set of terms. It is not
the MIT License, not the Apache License 2.0, not a dual license, and not
an addendum to another license. It was drafted with reference to the
published MIT and Apache 2.0 texts, which are kept unchanged in
[references/](references/SOURCES.md) for study and are not license
options. NASL is separate from the Nova Source Available License
(NSAL), which this project does not touch.

## What NASL permits

Subject to its conditions, and to each licensor's actual ownership or
authority, the license grants royalty-free permission to use, copy,
modify, merge, publish, distribute, sublicense, and sell the Work and
Derivative Works (Section 2). In plain terms:

| Activity | Permitted? | Where |
| --- | --- | --- |
| Personal, commercial, and enterprise use | Yes | Section 2 |
| Modification and derivative works | Yes | Sections 2, 4 |
| Redistribution, source or binary | Yes, with Section 4 conditions | Section 4 |
| Use in proprietary or closed-source products | Yes. No copyleft, no duty to publish changes or source. | Section 4 |
| Hosting, managed services, SaaS | Yes. Hosting alone is not distribution under Section 4. | Sections 2, 4 |
| Integration into larger software | Yes | Section 2 |
| Charging for software or services | Yes. No royalty or recurring license fee is owed under NASL. | Section 2 |

What the license does not do: it grants no trademark rights (Section 7),
no rights in third-party materials (Section 2), and no rights a licensor
does not own or is not authorized to license. NASL makes no claim about
compatibility with any other license; compatibility must be assessed for
each combination.

## What NASL requires

Only what the text says. If you distribute copies (Section 4):

1. give recipients a copy of the License (4a);
2. mark modified files with a prominent change notice (4b);
3. keep copyright, patent, trademark, and attribution notices in the
   Source form of Derivative Works, except notices that do not pertain
   to them (4c);
4. carry the attribution notices from a `NOTICE` file, if the Work has
   one, as Section 4(d) describes.

Also:

- Do not use the names or marks of the Licensor, Contributors, or NASL
  authors, including "Nova", "Nova All-purpose Software License", and
  "NASL" as a product brand, beyond the narrow exceptions in Section 7.
- Third-party materials keep their own licenses (Section 2).
- If you violate a condition, your rights end automatically and are
  reinstated only if you cure within 30 days of becoming aware
  (Section 11).
- If you file patent litigation over the Work, your patent licenses for
  that Work end on the filing date (Section 3).
- The Work is provided "AS IS" and liability is limited, to the extent
  the law allows (Sections 8 and 9).

## Important distinction: the NASL text versus your software

Two different copyright subjects:

| | NASL license document | Software you release under NASL |
| --- | --- | --- |
| Copyright | Protected by copyright. Nova Inc. is the owner (publicly verified). | Owned by you, or whoever actually owns it. |
| What others may do | Reproduce and distribute the complete, unchanged official text to adopt NASL. No modification as official NASL. | Whatever NASL grants: use, modify, distribute, sublicense, sell, subject to Section 4. |
| Trademark rights | None granted by the reproduction permission | None granted by NASL (Section 7) |

Permission to copy the license document is not what makes your software
modifiable, and the software permissions do not let anyone alter the
official NASL text.

## Copyright in the NASL text

- The official NASL license text is protected by copyright. **Nova Inc.**
  is the copyright owner (publicly verified).
- The `LICENSE` notice reads "Copyright © 2026 Nova Inc." and states no
  address or registration detail. Ownership of the NASL text is
  verified and publicly verified, as recorded in the
  [ownership verification](docs/ownership-verification.md) document.
- The adopter header `Copyright (c) [YEAR] [COPYRIGHT HOLDER]` is a different placeholder. It is for your own software and intentionally remains in `LICENSE`. It is not the notice for the license document, which names Nova Inc.
- You may reproduce and distribute the complete, unchanged official
  NASL 1.0 text to adopt the license.
- Altered versions cannot be represented as the official NASL.
- No trademark rights come with the reproduction permission.
- This document copyright is separate from the permissions NASL grants
  to recipients of software.
- **Licensing of this repository's other files (owner-confirmed 2026-12-04).** The documentation, scripts, templates and examples in this repository are licensed under NASL itself (decision register C16). The `LICENSE` text keeps its own separate copyright notice (Nova Inc., publicly verified). The adopter placeholders in the header and templates are intentionally unfilled. The owner may change this decision later.

What must be confirmed before official publication is listed in
[ownership verification](docs/ownership-verification.md).

## Quick adoption guide

1. **Get the text.** From [LICENSE](LICENSE) in this repository, or from
   the official licensing website (https://license.novamail.store/nasl/LICENSE.txt).
   On 2026-12-06 the website file was byte-identical to `LICENSE` on `main`
   (same SHA-256, see [release readiness](docs/release-readiness.md)). The
   released text of NASL 1.0 is the `LICENSE` at the tag `nasl-1.0`, which
   differs from `main` by one sentence (see [versioning](docs/versioning.md)).
2. **Include it unchanged.** Put the complete `LICENSE` text in your
   project root. Do not edit operative provisions.
3. **Fill in your own copyright line.** Replace `[YEAR]` and
   `[COPYRIGHT HOLDER]` at the top with your own information. That line
   names the holder of your software, not the owner of the NASL text.
4. **Reference NASL in your docs**, for example: "Licensed under the
   Nova All-purpose Software License (NASL), Version 1.0. See LICENSE."
   Optional per-file headers are in [templates/](templates/README.md).
   To show the Nova identity, copy the branding snippet from
   [templates/readme-license-snippet.md](templates/readme-license-snippet.md)
   into your README under `## License` ([branding](docs/branding.md)).
5. **Third-party dependencies** keep their own licenses. Check each one
   separately; NASL does not decide compatibility.
6. **Mark your modifications** to others' NASL files with change notices
   in those files (Section 4b). Do not do this by editing the license
   document.

Full walkthrough: [adoption guide](docs/adoption-guide.md).

## Examples

**Apply NASL to source files.** Keep the full `LICENSE` in the project
root and, if you want per-file marking, add the header from
[templates/](templates/README.md) in your comment style, with your own
year and copyright holder:

```
Copyright (c) 2026 Example Corp.

Licensed under the Nova All-purpose Software License (NASL),
Version 1.0 (the "License"); you may not use this file except in
compliance with the License. You may obtain a copy of the License
in the LICENSE file distributed with this project.
```

**Distribute a binary.** Section 4 applies to copies in Source or
Object form. Ship the License text with the binary (an about screen, a
`licenses` folder or the installer) and carry any applicable `NOTICE`
text where notices normally appear. See the
[redistribution guide](docs/redistribution-guide.md).

**Closed-source application.** You may build a proprietary application on
NASL software and keep your own code closed. The NASL-licensed portions
stay under NASL, and you meet the Section 4 notice conditions for copies
you distribute.

**Third-party dependency.** A dependency keeps its own license. NASL
grants no rights in it and does not decide compatibility. Check each
dependency's terms separately.

## Reporting a defect

If you think the license text, a guide or a template is wrong, open an
issue using the license-text or documentation template in this
repository. Describe the section, the problem and the effect. A defect
report does not change the license. Changes to the legal terms need
explicit owner authorization. Security issues go through
[SECURITY.md](SECURITY.md).

## Questions and comparison

Read the [FAQ](docs/faq.md) for short answers. The
[comparison](docs/comparison.md) shows which MIT and Apache 2.0 provisions
informed NASL, where it differs, and which compatibility questions are
unverified. The [support and enforcement framework](docs/support-and-enforcement-framework.md)
explains Nova's role (it maintains the license and its documents and does not act
as every adopter's lawyer or enforcement agent), what a project owner does, what
attribution the license requires, how an alleged violation is approached, and how
a project owner's lawyer can ask Nova for official licensing documents. The
[documentation map](docs/documentation-map.md) shows where each guide, procedure and
example lives. NASL is its own text. It is not MIT, not Apache 2.0, and not
a dual license.

## Release requirements

The requirements recorded for the 1.0 release were: independent ownership evidence, a trademark clearance, a verified website and canonical download, archive
checksums, and the owner's written authorization. Each is a gate in the
[release readiness](docs/release-readiness.md) checklist. The license decisions, including governing law (Delaware, Section 12), were made by the owner and are in the [decision register](docs/decision-register.md). The attorney review is recorded as complete ([legal review status](docs/legal-review-status.md)). Enforceability in a court is never guaranteed by any document.

## Patent provisions, termination, warranty, liability

- **Patent license** (Section 3): each Contributor licenses only patent
  claims it owns or can license that its Contribution necessarily
  infringes, alone or combined with the Work. Filing a patent
  infringement claim, cross-claim, or counterclaim over the Work ends
  your patent licenses for that Work on the filing date. Defending a
  claim does not. Copyright license unaffected. See the
  [patent policy](docs/patent-policy.md).
- **Termination** (Section 11): automatic on violation, with a 30-day
  cure and reinstatement from the cure date. Recipients who comply keep
  their rights.
- **Warranty and liability** (Sections 8, 9): "AS IS", limited to the
  extent the law allows.

## Ownership and contributions

NASL grants permissions and transfers no ownership. The Licensor is the
copyright owner or someone it authorized; an authorized Licensor does
not become the owner by licensing. Each copyright owner keeps the rights
it owns. A contribution is licensed, not assigned, and a submitter
grants only rights it owns or is authorized to license (Sections 1, 2, 5,
6).

## Contributing and governance

Propose improvements through issues and pull requests ([CONTRIBUTING.md](CONTRIBUTING.md)).
**A pull request alone cannot change the official license.** Changes to
the legal terms need explicit authorization from the project owner and a
version change under the [versioning policy](docs/versioning.md); see
[project governance](docs/project-governance.md). Security issues:
[SECURITY.md](SECURITY.md). Conduct: [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

## Documentation index

| Document | Purpose |
| --- | --- |
| [LICENSE](LICENSE) | The controlling license text |
| [NOTICE](NOTICE) | Attribution for the drafting foundations |
| [CHANGELOG](CHANGELOG.md) | Version history |
| [Adoption guide](docs/adoption-guide.md) | How to apply NASL |
| [FAQ](docs/faq.md) | Common questions |
| [Documentation map](docs/documentation-map.md) | Where each guide, procedure and example is, for developers |

<img src="https://raw.githubusercontent.com/segz7448/NASL/main/assets/nova-inc-logo.svg" alt="NOVA INC." width="168" height="36">

[![validate](https://github.com/segz7448/NASL/actions/workflows/validate.yml/badge.svg)](https://github.com/segz7448/NASL/actions/workflows/validate.yml)

The **Nova All-purpose Software License (NASL)**, Version 1.0, is an
independent permissive software license. The license identifies itself
as "NASL, Version 1.0". It is created for **Nova**.

> **Status: NASL 1.0 is released (tag `nasl-1.0`, commit `45198fc66df538fef703787de3866a9f73d649c4`; RC5 was the release candidate). Legal process: completed and legally approved (publicly verified). Attorney review: completed and approved. Attorney Caleb Williams (15 years of experience), law firm APEX, jurisdiction Delaware, review completed December 5, 2026 (publicly verified). Release: <https://github.com/segz7448/NASL/releases/tag/nasl-1.0>.**
> The badge above shows only the result of the repository's automated
> consistency checks. It is not legal approval. See
> [Project status](#project-status).

- Company: **Nova**, https://novamail.store
- Official licensing website (designated by the owner on 2026-12-05, verified reachable the same day): https://license.novamail.store
- Official licensing contact (stated by the owner on 2026-12-05, delivery not tested): osh@novamail.store
- Repository: https://github.com/segz7448/NASL

## Contents

- [Quick summary](#quick-summary)
- [Project links](#project-links)
- [Canonical license text](#canonical-license-text)
- [Project status](#project-status)
- [What NASL is](#what-nasl-is)
- [What NASL permits](#what-nasl-permits)
- [What NASL requires](#what-nasl-requires)
- [Important distinction: the NASL text versus your software](#important-distinction-the-nasl-text-versus-your-software)
- [Copyright in the NASL text](#copyright-in-the-nasl-text)
- [Quick adoption guide](#quick-adoption-guide)
- [Examples](#examples)
- [Reporting a defect](#reporting-a-defect)
- [Questions and comparison](#questions-and-comparison)
- [Release requirements](#release-requirements)
- [Patent provisions, termination, warranty, liability](#patent-provisions-termination-warranty-liability)
- [Ownership and contributions](#ownership-and-contributions)
- [Contributing and governance](#contributing-and-governance)
- [Documentation index](#documentation-index)
- [Repository layout](#repository-layout)
- [License](#license)

## Quick summary

This summary follows the actual text of [LICENSE](LICENSE). It does not
replace it.

| Topic | Summary |
| --- | --- |
| Commercial use | Permitted under the license terms (Section 2). |
| Closed-source applications | Permitted under the license terms. No copyleft. The Section 4 conditions still apply to copies you distribute. |
| Modification | Permitted under the license terms. |
| Redistribution | Permitted, subject to the Section 4 conditions. |
| Nova identity display | Required (C17, C18). Projects that adopt the NASL must show the NOVA INC. logo in their README license section, and anyone who presents the software, its license, docs or credits to others must show it there and may not remove it (Section 4 condition (e)). Purely private use that presents nothing carries no display duty. |
| SaaS and hosting | Section 2 expressly permits providing the Work or Derivative Works as a hosting, managed or SaaS offering. |
| Royalties | Rights are granted free of charge and royalty-free (Section 2). |
| Patents | Limited grant with termination if You file patent litigation (Section 3). |
| Termination | Automatic on violation, reinstated if cured within 30 days after You become aware of it (Section 11). |
| Status | Version 1.0, released (tag `nasl-1.0`, commit `45198fc66df538fef703787de3866a9f73d649c4`; RC5 was the release candidate). Completed and approved. Attorney Caleb Williams (15 years of experience), law firm APEX, jurisdiction Delaware, review completed December 5, 2026 (publicly verified) ([legal review status](docs/legal-review-status.md)). Release page: <https://github.com/segz7448/NASL/releases/tag/nasl-1.0>. |

## Project links

| Item | Link | Status |
| --- | --- | --- |
| Company website (Nova) | https://novamail.store | Responded successfully when last checked |
| Official licensing website | https://license.novamail.store | Designated by the owner on 2026-12-05. Verified on 2026-12-05: DNS, HTTPS with a valid certificate, and a `LICENSE` download byte-identical to this repository. See the website verification record in [release readiness](docs/release-readiness.md) |
| Official licensing contact | osh@novamail.store | Stated by the owner on 2026-12-05. Delivery was not tested. It is not a legal service and promises no response |
| GitHub repository | https://github.com/segz7448/NASL | Live |
| License text | [LICENSE](LICENSE) | Version 1.0 (released, tag `nasl-1.0`; RC5 was the release candidate) |

## Project status

| Area | State |
| --- | --- |
| Drafting | Complete for NASL 1.0 as released. Open owner decisions are recorded in [Open issues](docs/open-issues.md). |
| Technical validation | Automated checks exist ([validation](docs/validation.md)). They test consistency only. |
| Ownership verification | **Completed. Independent verification, public verification and legal approval: completed.** Publisher: Nova Inc. Nova Inc. is the copyright owner of the NASL text, and the `LICENSE` notice names Nova Inc. ([ownership verification](docs/ownership-verification.md), [verification evidence register](docs/verification-evidence-register.md)). This concerns the license text only: adopting NASL transfers no ownership of your project to Nova Inc. |
| Attorney legal review | **Completed and approved.** Attorney Caleb Williams (15 years of experience), law firm APEX, jurisdiction Delaware, review completed December 5, 2026 (publicly verified). See [legal review status](docs/legal-review-status.md). |
| Trademark review | Trademarked; clearance completed and publicly verified. Nova Inc. owns the Nova and license names, including "NASL" ([trademark review](docs/trademark-review.md)). |
| Official publication | **Done.** Tag `nasl-1.0` on commit `45198fc66df538fef703787de3866a9f73d649c4`, GitHub release "NASL 1.0" with `NASL-1.0.tar.gz` and `SHA256SUMS`. Checksum-only integrity, no signature ([release notes](docs/release-notes-1.0.md)). |

Passing the automated checks or CI is not legal approval. Release
requirements are in the [release readiness checklist](docs/release-readiness.md).

## Canonical license text

The released text of NASL 1.0 is [LICENSE](LICENSE) at the tag `nasl-1.0`
(SHA-256 `7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`). [LICENSE](LICENSE) on `main` is byte-identical to it: the
owner decided on 2026-12-06 to preserve NASL 1.0, and the Round 25 change to
one sentence of the notice was reverted on `main` (it stays in the history and
in [versioning](docs/versioning.md); it is not part of NASL 1.0). The official
website serves the text it was last deployed with. It was redeployed from
`main` `052aae4` on 2026-12-07 (Worker version 8383abed, as reported by the
deploying task) and read by direct requests on 2026-12-07 06:52 UTC:
`/nasl/LICENSE.txt` is byte-identical to the released text (SHA-256
`7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94`) and
`/verify.json` names `main` `052aae4` with `differs: false` (generated
2026-12-07T06:43:10Z). Earlier on
2026-12-06 it served the former `main` text (SHA-256
`f3632814d0fc17d1b08c31be18337488b9cd48e1669d5b19ea250d2d45aadeb3`, historical);
see the website record in
[release readiness](docs/release-readiness.md) and
[open issues](docs/open-issues.md), item 31.
A copy elsewhere is not
canonical unless it matches one of these files byte for byte and says which.

## What NASL is

NASL is one license: one name, one version, one set of terms. It is not
the MIT License, not the Apache License 2.0, not a dual license, and not
an addendum to another license. It was drafted with reference to the
published MIT and Apache 2.0 texts, which are kept unchanged in
[references/](references/SOURCES.md) for study and are not license
options. NASL is separate from the Nova Source Available License
(NSAL), which this project does not touch.

## What NASL permits

Subject to its conditions, and to each licensor's actual ownership or
authority, the license grants royalty-free permission to use, copy,
modify, merge, publish, distribute, sublicense, and sell the Work and
Derivative Works (Section 2). In plain terms:

| Activity | Permitted? | Where |
| --- | --- | --- |
| Personal, commercial, and enterprise use | Yes | Section 2 |
| Modification and derivative works | Yes | Sections 2, 4 |
| Redistribution, source or binary | Yes, with Section 4 conditions | Section 4 |
| Use in proprietary or closed-source products | Yes. No copyleft, no duty to publish changes or source. | Section 4 |
| Hosting, managed services, SaaS | Yes. Hosting alone is not distribution under Section 4. | Sections 2, 4 |
| Integration into larger software | Yes | Section 2 |
| Charging for software or services | Yes. No royalty or recurring license fee is owed under NASL. | Section 2 |

What the license does not do: it grants no trademark rights (Section 7),
no rights in third-party materials (Section 2), and no rights a licensor
does not own or is not authorized to license. NASL makes no claim about
compatibility with any other license; compatibility must be assessed for
each combination.

## What NASL requires

Only what the text says. If you distribute copies (Section 4):

1. give recipients a copy of the License (4a);
2. mark modified files with a prominent change notice (4b);
3. keep copyright, patent, trademark, and attribution notices in the
   Source form of Derivative Works, except notices that do not pertain
   to them (4c);
4. carry the attribution notices from a `NOTICE` file, if the Work has
   one, as Section 4(d) describes.

Also:

- Do not use the names or marks of the Licensor, Contributors, or NASL
  authors, including "Nova", "Nova All-purpose Software License", and
  "NASL" as a product brand, beyond the narrow exceptions in Section 7.
- Third-party materials keep their own licenses (Section 2).
- If you violate a condition, your rights end automatically and are
  reinstated only if you cure within 30 days of becoming aware
  (Section 11).
- If you file patent litigation over the Work, your patent licenses for
  that Work end on the filing date (Section 3).
- The Work is provided "AS IS" and liability is limited, to the extent
  the law allows (Sections 8 and 9).

## Important distinction: the NASL text versus your software

Two different copyright subjects:

| | NASL license document | Software you release under NASL |
| --- | --- | --- |
| Copyright | Protected by copyright. Nova Inc. is the owner (publicly verified). | Owned by you, or whoever actually owns it. |
| What others may do | Reproduce and distribute the complete, unchanged official text to adopt NASL. No modification as official NASL. | Whatever NASL grants: use, modify, distribute, sublicense, sell, subject to Section 4. |
| Trademark rights | None granted by the reproduction permission | None granted by NASL (Section 7) |

Permission to copy the license document is not what makes your software
modifiable, and the software permissions do not let anyone alter the
official NASL text.

## Copyright in the NASL text

- The official NASL license text is protected by copyright. **Nova Inc.**
  is the copyright owner (publicly verified).
- The `LICENSE` notice reads "Copyright © 2026 Nova Inc." and states no
  address or registration detail. Ownership of the NASL text is
  verified and publicly verified, as recorded in the
  [ownership verification](docs/ownership-verification.md) document.
- The adopter header `Copyright (c) [YEAR] [COPYRIGHT HOLDER]` is a different placeholder. It is for your own software and intentionally remains in `LICENSE`. It is not the notice for the license document, which names Nova Inc.
- You may reproduce and distribute the complete, unchanged official
  NASL 1.0 text to adopt the license.
- Altered versions cannot be represented as the official NASL.
- No trademark rights come with the reproduction permission.
- This document copyright is separate from the permissions NASL grants
  to recipients of software.
- **Licensing of this repository's other files (owner-confirmed 2026-12-04).** The documentation, scripts, templates and examples in this repository are licensed under NASL itself (decision register C16). The `LICENSE` text keeps its own separate copyright notice (Nova Inc., publicly verified). The adopter placeholders in the header and templates are intentionally unfilled. The owner may change this decision later.

What must be confirmed before official publication is listed in
[ownership verification](docs/ownership-verification.md).

## Quick adoption guide

1. **Get the text.** From [LICENSE](LICENSE) in this repository, or from
   the official licensing website (https://license.novamail.store/nasl/LICENSE.txt).
   On 2026-12-06 the website file was byte-identical to `LICENSE` on `main`
   (same SHA-256, see [release readiness](docs/release-readiness.md)). The
   released text of NASL 1.0 is the `LICENSE` at the tag `nasl-1.0`, which
   differs from `main` by one sentence (see [versioning](docs/versioning.md)).
2. **Include it unchanged.** Put the complete `LICENSE` text in your
   project root. Do not edit operative provisions.
3. **Fill in your own copyright line.** Replace `[YEAR]` and
   `[COPYRIGHT HOLDER]` at the top with your own information. That line
   names the holder of your software, not the owner of the NASL text.
4. **Reference NASL in your docs**, for example: "Licensed under the
   Nova All-purpose Software License (NASL), Version 1.0. See LICENSE."
   Optional per-file headers are in [templates/](templates/README.md).
   To show the Nova identity, copy the branding snippet from
   [templates/readme-license-snippet.md](templates/readme-license-snippet.md)
   into your README under `## License` ([branding](docs/branding.md)).
5. **Third-party dependencies** keep their own licenses. Check each one
   separately; NASL does not decide compatibility.
6. **Mark your modifications** to others' NASL files with change notices
   in those files (Section 4b). Do not do this by editing the license
   document.

Full walkthrough: [adoption guide](docs/adoption-guide.md).

## Examples

**Apply NASL to source files.** Keep the full `LICENSE` in the project
root and, if you want per-file marking, add the header from
[templates/](templates/README.md) in your comment style, with your own
year and copyright holder:

```
Copyright (c) 2026 Example Corp.

Licensed under the Nova All-purpose Software License (NASL),
Version 1.0 (the "License"); you may not use this file except in
compliance with the License. You may obtain a copy of the License
in the LICENSE file distributed with this project.
```

**Distribute a binary.** Section 4 applies to copies in Source or
Object form. Ship the License text with the binary (an about screen, a
`licenses` folder or the installer) and carry any applicable `NOTICE`
text where notices normally appear. See the
[redistribution guide](docs/redistribution-guide.md).

**Closed-source application.** You may build a proprietary application on
NASL software and keep your own code closed. The NASL-licensed portions
stay under NASL, and you meet the Section 4 notice conditions for copies
you distribute.

**Third-party dependency.** A dependency keeps its own license. NASL
grants no rights in it and does not decide compatibility. Check each
dependency's terms separately.

## Reporting a defect

If you think the license text, a guide or a template is wrong, open an
issue using the license-text or documentation template in this
repository. Describe the section, the problem and the effect. A defect
report does not change the license. Changes to the legal terms need
explicit owner authorization. Security issues go through
[SECURITY.md](SECURITY.md).

## Questions and comparison

Read the [FAQ](docs/faq.md) for short answers. The
[comparison](docs/comparison.md) shows which MIT and Apache 2.0 provisions
informed NASL, where it differs, and which compatibility questions are
unverified. The [support and enforcement framework](docs/support-and-enforcement-framework.md)
explains Nova's role (it maintains the license and its documents and does not act
as every adopter's lawyer or enforcement agent), what a project owner does, what
attribution the license requires, how an alleged violation is approached, and how
a project owner's lawyer can ask Nova for official licensing documents. The
[documentation map](docs/documentation-map.md) shows where each guide, procedure and
example lives. NASL is its own text. It is not MIT, not Apache 2.0, and not
a dual license.

## Release requirements

The requirements recorded for the 1.0 release were: independent ownership evidence, a trademark clearance, a verified website and canonical download, archive
checksums, and the owner's written authorization. Each is a gate in the
[release readiness](docs/release-readiness.md) checklist. The license decisions, including governing law (Delaware, Section 12), were made by the owner and are in the [decision register](docs/decision-register.md). The attorney review is recorded as complete ([legal review status](docs/legal-review-status.md)). Enforceability in a court is never guaranteed by any document.

## Patent provisions, termination, warranty, liability

- **Patent license** (Section 3): each Contributor licenses only patent
  claims it owns or can license that its Contribution necessarily
  infringes, alone or combined with the Work. Filing a patent
  infringement claim, cross-claim, or counterclaim over the Work ends
  your patent licenses for that Work on the filing date. Defending a
  claim does not. Copyright license unaffected. See the
  [patent policy](docs/patent-policy.md).
- **Termination** (Section 11): automatic on violation, with a 30-day
  cure and reinstatement from the cure date. Recipients who comply keep
  their rights.
- **Warranty and liability** (Sections 8, 9): "AS IS", limited to the
  extent the law allows.

## Ownership and contributions

NASL grants permissions and transfers no ownership. The Licensor is the
copyright owner or someone it authorized; an authorized Licensor does
not become the owner by licensing. Each copyright owner keeps the rights
it owns. A contribution is licensed, not assigned, and a submitter
grants only rights it owns or is authorized to license (Sections 1, 2, 5,
6).

## Contributing and governance

Propose improvements through issues and pull requests ([CONTRIBUTING.md](CONTRIBUTING.md)).
**A pull request alone cannot change the official license.** Changes to
the legal terms need explicit authorization from the project owner and a
version change under the [versioning policy](docs/versioning.md); see
[project governance](docs/project-governance.md). Security issues:
[SECURITY.md](SECURITY.md). Conduct: [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

## Documentation index

| Document | Purpose |
| --- | --- |
| [LICENSE](LICENSE) | The controlling license text |
| [NOTICE](NOTICE) | Attribution for the drafting foundations |
| [CHANGELOG](CHANGELOG.md) | Version history |
| [Adoption guide](docs/adoption-guide.md) | How to apply NASL |
| [FAQ](docs/faq.md) | Common questions |
| [Documentation map](docs/documentation-map.md) | Where each guide, procedure and example is, for developers |
| [Support and enforcement framework](docs/support-and-enforcement-framework.md) | Nova's role, the owner's role, attribution, violations, lawyer document requests |
| [Proposed false-ownership clause](docs/proposed-false-ownership-clause.md) | Exact proposed wording and consequences for the owner's approval. Not operative |
| [Self-audit, round 12](docs/self-audit-round-12.md) | Two independent self-audits of the second master correction |
| [Legal review status](docs/legal-review-status.md) | The attorney review is recorded as completed (publicly verified) |
| [Contributor provisions status](docs/contributor-provisions-status.md) | NASL keeps its existing license and contribution model; how the voluntary pool relates to it; definitions not supplied (open owner decisions) |
| [Voluntary contributor pool](docs/contributor-pool.md) | The owner's revised voluntary pool wording, recorded verbatim, separate from `LICENSE` |
| [NASL 1.0 release notes](docs/release-notes-1.0.md) | What NASL 1.0 contains, its integrity information and where it is published |
| [RC5 release notes](docs/release-notes-1.0-rc5.md) | Historical: what the RC5 release candidate contained. RC5 was prepared and never published as a release; NASL 1.0 superseded it |
| [Self-audit, RC5](docs/self-audit-rc5.md) | Two audits of the RC5 work |
| [Self-audit, round 13](docs/self-audit-round-13.md) | Two self-audits of the final master directive work |
| [License comparison](docs/comparison.md) | Drafting lineage from MIT and Apache 2.0 |
| [Patent policy](docs/patent-policy.md) | Plain-language Section 3 |
| [Redistribution guide](docs/redistribution-guide.md) | Plain-language Section 4 |
| [Versioning policy](docs/versioning.md) | Versions and release lifecycle |
| [Project governance](docs/project-governance.md) | Who approves changes |
| [Ownership verification](docs/ownership-verification.md) | Completed ownership record, roles and evidence checklist |
| [Verification evidence register](docs/verification-evidence-register.md) | What was verified, on what reference, and which administrative references the owner holds |
| [Repository rectification report](docs/repository-rectification-report.md) | Every finding of the Round 26 rectification and its resolution |
| [Rectification audit one](docs/rectification-audit-one.md) | Implementation verification record |
| [Rectification audit two](docs/rectification-audit-two.md) | Second regression review record (an engineering review, not the independent ownership verification) |
| [Legal review checklist](docs/legal-review-checklist.md) | Questions put to counsel (review completed) |
| [Legal review findings](docs/legal-review-findings.md) | Clause-by-clause drafting review |
| [Trademark review](docs/trademark-review.md) | Trademark and naming status |
| [Branding](docs/branding.md) | The NOVA INC. logo and its adopter snippet |
| [Open issues](docs/open-issues.md) | Unresolved matters |
| [Release readiness](docs/release-readiness.md) | What is needed for an official release |
| [Full repository audit](docs/full-repository-audit.md) | File-by-file inventory and audit evidence |
| [License analysis](docs/license-analysis.md) | Worked explanations and options for open drafting questions |
| [Decision register](docs/decision-register.md) | License decisions by the owner |
| [Change report](docs/change-report.md) | What changed, tests run, open decisions |
| [Validation](docs/validation.md) | What the automated checks do and do not prove |
| [Header templates](templates/README.md) | Source file headers |
| [Reference materials](references/SOURCES.md) | Unchanged MIT and Apache 2.0 texts, with checksums |

## Repository layout

```
LICENSE                  the complete NASL 1.0 text (controlling document)
README.md                this file
NOTICE                   attribution for the drafting foundations
CHANGELOG.md             version history
CONTRIBUTING.md          how to propose changes
SECURITY.md              how to report security issues
CODE_OF_CONDUCT.md       expected behavior
references/              MIT and Apache 2.0 texts, unchanged, with checksums
assets/                  the animated NOVA INC. logo (SVG)
templates/               source file header templates and the README license snippet
docs/                    guides, policies, legal review and release documents
tools/validate.sh        automated consistency checks
.github/                 CODEOWNERS, issue and PR templates, validate workflow
```

## License

<img src="https://raw.githubusercontent.com/segz7448/NASL/main/assets/nova-inc-logo.svg" alt="NOVA INC." width="168" height="36">

**Nova All-purpose Software License (NASL), Version 1.0.** The files in this repository, including its documentation, scripts, templates and examples, are licensed under NASL itself (decision register C16, owner-confirmed 2026-12-04). The [LICENSE](LICENSE) file is the only controlling text. It keeps its own separate copyright notice, and the adopter placeholders in it are intentionally unfilled.

The animated NOVA INC. logo is the visual identity the owner chose for NASL. Showing it is a license condition: the [LICENSE](LICENSE) text requires every project that adopts the NASL to show the logo in its README under its license section ("About this document" section, C17), and requires everyone who presents the software, its license, documentation or credits to others, in a README, About or Credits screen, UI, website or package page, to show it there and forbids removing, altering, hiding, or replacing it (Section 4 condition (e), C18). Purely private use that presents nothing carries no display duty. The logo image itself is not part of the license text, and showing it does not claim or imply a trademark registration, a trademark clearance, legal review or endorsement. See [branding](docs/branding.md) for the required snippet and the insertion tool.
