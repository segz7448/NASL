# Nova All-purpose Software License (NASL) 1.0

NASL is a new, independently named permissive software license. Its full
name is the **Nova All-purpose Software License**, abbreviated **NASL**.
Version 1.0 is the first version. The license identifies itself as
"NASL, Version 1.0".

## Project links

- Company: **Nova**
- Company website: https://novamail.store
- Official NASL website: https://license.novamail.store (not yet live)

## Why NASL was created

NASL was drafted from the actual published texts of two proven licenses:

- the **MIT License**, for its straightforward permission grant and its
  simplicity, and
- the **Apache License, Version 2.0**, for its detailed patent grant,
  patent retaliation rule, attribution, and redistribution concepts.

MIT and Apache 2.0 are drafting references only. NASL is the actual
license. It is not MIT, it is not Apache, it is not a dual license, and
it does not ask anyone to choose between the two. There is one
controlling document, one name, one version, and one set of terms. The
reference texts are kept unchanged in `references/` for study and
comparison.

## What NASL permits

Subject to its conditions, NASL permits, royalty-free and without any
additional permission:

- personal and commercial use,
- proprietary software, commercial products, and paid applications,
- enterprise deployment and commercial integrations,
- copying and redistribution, commercial or not,
- modification and derivative works, distributed under your own terms
  for your own changes,
- use in and incorporation into larger software products,
- hosting services, managed services, and SaaS platforms, and
- sublicensing and distribution as part of larger works.

No royalties are owed to Nova or the NASL authors for exercising the
rights the license grants.

## What NASL requires

- Give recipients a copy of the license (Section 4a).
- Mark modified files with a prominent notice that you changed them
  (Section 4b).
- Keep copyright, patent, trademark, and attribution notices in the
  source (Section 4c).
- If the project ships a `NOTICE` file, carry its attribution notices
  into your distributions (Section 4d).
- Contributions you submit to a NASL project are licensed under NASL
  unless you say otherwise; you keep your copyright (Section 5).
- Do not use the licensor's or contributors' trademarks, including the
  names "Nova", "Nova All-purpose Software License", and "NASL" as a
  product brand (Section 7).

## Patent protection

Each contributor grants a royalty-free patent license covering the
patent claims they own or control that are necessarily infringed by
their contribution, alone or combined with the work (Section 3). If you
file a patent claim, cross-claim, or counterclaim claiming the work
itself infringes your patent, your patent licenses for that work end on
the filing date. That termination affects
patent licenses only; your copyright license is unaffected (Section 3).

## Termination and cure

Break a condition of the license and your rights end automatically on
the date of the violation. Fix the violation within 30 days of becoming
aware of it and your rights are reinstated as of the date you fix it;
until then they stay terminated. Recipients who got the work from you
keep their rights as long as they stay in compliance (Section 11).
Patent retaliation under Section 3 is separate and has no cure period.

## Ownership

NASL grants permissions; it transfers no ownership. Adopters keep
ownership of their own software and their own modifications.
Contributors keep ownership of their contributions. Submitting a change
is a license, not an assignment, and applying NASL to software gives
the NASL authors, the licensor, and contributors no ownership of it
(Sections 5 and 6).

## Copyright in the NASL text

The official NASL license text is protected by copyright. **Nova** is
the intended copyright owner of the NASL license document. The
copyright notice in `LICENSE` must use Nova's exact registered legal
name; that name is not yet confirmed (`[NOVA'S EXACT REGISTERED LEGAL
NAME - TO BE CONFIRMED]`), so the notice keeps the clearly marked
placeholder `[OWNER OF THE NASL LICENSE TEXT - TO BE CONFIRMED BEFORE
OFFICIAL RELEASE]` until it is. The LICENSE grants everyone permission
to reproduce and distribute the official, complete, unmodified NASL 1.0
text verbatim to adopt the license. Altered versions must not be
presented as the official NASL, and the reproduction permission grants
no trademark rights. This document copyright is separate from the broad
software permissions NASL grants to recipients of software licensed
under it: adopters keep copyright in their own software. See the final
section of `LICENSE`.

## Warranty and liability

The work is provided "AS IS", without warranties of any kind, to the
fullest extent permitted by law (Section 8). Contributors are not liable
for damages arising from the license or the use of the work, to the
fullest extent permitted by law (Section 9). You may offer paid support
or warranties on your own behalf; that binds you, not other contributors
(Section 10).

## How to adopt NASL

1. Copy the complete `LICENSE` file into the root of your project.
2. Replace the placeholders in the copyright line with your own
   information:

   ```
   Copyright (c) [YEAR] [COPYRIGHT HOLDER]
   ```

   This line identifies the copyright holder of your project, not the
   owner of the NASL text.
3. Optionally add a short header to each source file. Ready-made headers
   for four comment styles are in `templates/`. A source header is a
   convenience only: it does not replace the full `LICENSE` file, which
   must stay in your project.
4. When you redistribute, follow the notice conditions in Section 4.

The full adoption walkthrough is in `docs/adoption-guide.md`.

## Project status

- NASL 1.0 is a **draft** awaiting owner review and legal review. It
  has not been tagged, published, or officially released. The release
  lifecycle is documented in `docs/versioning.md`.
- NASL is **not** OSI-approved and makes no claim of OSI approval.
- NASL has **no SPDX identifier** and makes no claim of one.
- NASL has **not** received qualified legal review. The review checklist
  for a lawyer is in `docs/legal-review-checklist.md`.
- NASL is a separate project from the Nova Source Available License
  (NSAL). Nothing here changes NSAL in any way.

## Repository layout

```
LICENSE                     the complete NASL 1.0 text (controlling document)
README.md                   this file
NOTICE                      attribution for the drafting foundations
CHANGELOG.md                version history
CONTRIBUTING.md             how to propose changes
SECURITY.md                 how to report security issues
CODE_OF_CONDUCT.md          expected behavior in the project
references/                 the actual MIT and Apache 2.0 texts, unchanged,
                            with sources and SHA-256 checksums in SOURCES.md
templates/                  source file header templates
docs/                       adoption guide, comparison, patent policy,
                            redistribution guide, FAQ, versioning,
                            governance, legal review checklist,
                            open issues, validation
.github/                    CODEOWNERS, pull request and issue templates,
                            and the validation workflow
```

## Proposing changes and reporting issues

See `CONTRIBUTING.md` for how to propose changes and `SECURITY.md` for
security reports. Changes to the legally operative text of the LICENSE
require explicit project owner approval; see
`docs/project-governance.md`.
