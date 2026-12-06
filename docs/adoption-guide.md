# Adopting NASL 1.0 in your project

NASL 1.0 is owner-approved for release (RC5 was the release candidate) and has
not yet been tagged or officially released. The attorney review is recorded as completed and passed (owner-stated,
`docs/legal-review-status.md`; reviewing attorney Caleb Williams (15 years of experience, law firm APEX; owner-stated, not independently verified)). The official licensing website is
https://license.novamail.store (designated by the owner on 2026-12-05;
reachability and a byte-identical `LICENSE` download were verified that day,
see `docs/release-readiness.md`). The controlling text is still the
`LICENSE` file in this repository.

This guide walks through adopting the Nova All-purpose Software License
(NASL), Version 1.0. The controlling text is the `LICENSE` file in the
root of this project; this guide explains it but does not replace it.

## Step 1: copy the LICENSE file

Copy the complete `LICENSE` file, unchanged, into the root of your
project. The full text must stay in your project. Do not copy only the
appendix, only the grant section, or a summary.

## Step 2: fill in the copyright line

At the top of the LICENSE file, replace the placeholders:

```
Copyright (c) [YEAR] [COPYRIGHT HOLDER]
```

with the year and the copyright holder of your project, for example:

```
Copyright (c) 2026 Example Corp.
```

This line identifies the copyright holder of your software. It does not
identify, and does not make you, the owner of the NASL license text.

Copy the LICENSE verbatim. You may reproduce and distribute the
official, complete, unmodified NASL text for adoption (see the final
section of LICENSE). Filling in the placeholders is expected. The `[YEAR] [COPYRIGHT HOLDER]` placeholder is yours to fill and intentionally remains in the file you copy; it is a different thing from the license document's own notice, which names Nova Inc. Altering
the license text, or distributing an altered document as "NASL", is not
covered by that permission.

Two different copyrights are involved. The NASL document is protected by
copyright (Nova Inc. is the owner by the owner's declaration, not independently verified), and you may
reproduce it unchanged to adopt the license. The software you release
under NASL is yours (or its actual owner's), and the permissions NASL
grants to its recipients are a separate matter from the permission to
copy the license text.

## Step 3: optionally add source file headers

Short headers for four comment styles are in `templates/`. Add one to
each source file if you want per-file marking. A header is a convenience
and a pointer; it never replaces the LICENSE file.

## Step 4: keep your notices when you modify others' NASL software

If you modify files in a NASL-licensed project, mark the files you
changed with a prominent notice that you changed them (Section 4b).
Keep existing copyright, patent, trademark, and attribution notices in
the source (Section 4c). If the project ships a `NOTICE` file, carry its
attribution notices into your distributions (Section 4d).

## Step 5: understand what you can do

- Use the software commercially, in proprietary products, in paid
  applications, and in enterprise deployments.
- Host it or offer it as a managed service or SaaS. That is not
  distribution; the Section 4 conditions apply to copies you actually
  distribute.
- Modify it and distribute your modified versions under your own terms
  for your own changes. There is no copyleft, no duty to publish
  modifications, and no duty to disclose source.
- Sublicense it and include it in larger works.
- All of the above royalty-free, with no additional permission needed.

## Step 6: understand what you must do

- Give recipients a copy of the license with copies you distribute.
- Preserve notices and mark your modifications.
- Respect the trademark boundary (Section 7): no using "Nova", "Nova
  All-purpose Software License", "NASL", or contributor marks as a
  product brand.
- Accept the warranty disclaimer and liability limit (Sections 8 and 9).

## Third-party dependencies

Dependencies and bundled third-party material keep their own licenses.
NASL does not grant rights in them (Section 2). Check each dependency's
license and obligations separately, and do not assume compatibility
between NASL and any other license.

## Referencing NASL in your documentation

For example: "Licensed under the Nova All-purpose Software License
(NASL), Version 1.0. See the LICENSE file." Do not alter the license text
to add project-specific terms; put them in your own documents. To mark
your changes to someone else's NASL-licensed files, use change notices in
those files (Section 4b), not edits to the license document.

## Showing the Nova identity (required)

Showing the animated NOVA INC. logo is a mandatory condition stated in the license text itself (decision register C17 and C18). Two duties:

- Your README: copy the snippet in `templates/readme-license-snippet.md` into your README under `## License`. It shows the logo and the statement "Licensed under the Nova All-purpose Software License (NASL), Version 1.0". This is the adoption condition (`LICENSE`, "About this document" section).
- Everywhere you present the software: Section 4 condition (e) requires the logo and the statement wherever you present the software, its license, its documentation, or its credits to others, including About or Credits screens, user interfaces, websites, and package pages, and including hosted or SaaS presentations. Carry `templates/nova-identity-credits.txt` into those places.

You may not remove, alter, hide, or replace the logo or the statement while your project is presented as licensed under the NASL. Dropping the display ends the permission to reproduce the license text and violates the software license; curing the omission within thirty (30) days after becoming aware of it reinstates the permission, consistent with Section 11. Do not put the logo in your `LICENSE` file. `tools/add-nasl-logo.py` inserts the README block, appends the credits notice with `--credits`, and `--check` verifies either form. See `docs/branding.md` for what the logo does and does not mean.

## Common mistakes to avoid

- Replacing the LICENSE file with only a source header.
- Reading the MIT and Apache files in `references/` as license options.
  They are drafting research material. The only license is NASL 1.0.
- Assuming the copyright placeholder names the NASL authors. It names
  your project.
- Assuming adoption transfers ownership. It does not (Section 6).
- Editing the license text and still calling it NASL. Altered versions
  must not be presented as the official NASL.
- Confusing permission to copy the license text with permission to modify
  the software it covers. They are separate.
- Removing or hiding the NOVA INC. logo from your README, About screen,
  or package page. It is a required condition, not decoration.

## Worked examples

- **Closed-source app.** You build a paid desktop app that uses a
  NASL-licensed library. Keep your own code closed. Ship the License text
  and applicable NOTICE text with the app (about screen or `licenses`
  folder). Do not use "Nova" or "NASL" as your product brand.
- **Binary distribution.** You compile a NASL-licensed tool and publish
  the binary. Include the License text next to the download. If you
  changed the source and also distribute it, mark the changed files.
- **Third-party dependency.** Your NASL project depends on a library under
  another license. That library keeps its license. List it in your own
  notices and check its terms. NASL does not say the two are compatible.
