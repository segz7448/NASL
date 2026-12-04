# Adopting NASL 1.0 in your project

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
section of LICENSE). Filling in the placeholders is expected. Altering
the license text, or distributing an altered document as "NASL", is not
covered by that permission.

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

## Common mistakes to avoid

- Replacing the LICENSE file with only a source header.
- Reading the MIT and Apache files in `references/` as license options.
  They are drafting research material. The only license is NASL 1.0.
- Assuming the copyright placeholder names the NASL authors. It names
  your project.
- Assuming adoption transfers ownership. It does not (Section 6).
