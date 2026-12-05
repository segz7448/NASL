# Branding: the NOVA INC. logo

The animated NOVA INC. logo is the visual identity the owner chose for NASL. It is stored at `assets/nova-inc-logo.svg` and loaded from this raw GitHub URL on the `main` branch:

`https://raw.githubusercontent.com/segz7448/NASL/main/assets/nova-inc-logo.svg`

## Where it appears in this repository

- `README.md`, immediately under the main title.
- `README.md`, under the `## License` heading.
- `templates/readme-license-snippet.md`, the copyable snippet for adopters.

## A required condition of adoption and use

By the owner's decisions (decision register C17 and C18, 2026-12-04), showing the logo is a mandatory condition stated in the license text itself. Two duties work together:

- Adopting the license text (`LICENSE`, "About this document" section): every project that adopts the NASL must show the logo image from the raw URL above in its README, immediately under the heading of its license section, together with the statement "Licensed under the Nova All-purpose Software License (NASL), Version 1.0".
- Using the software (`LICENSE`, Section 4 condition (e) and its "Nova identity display" paragraph): anyone who uses, copies, modifies, distributes, hosts, or ships NASL software must show the logo and the statement wherever they present the software, its license, its documentation, or its credits to others, including a README, an About or Credits screen, a user interface, a website, or a package page. Hosted and SaaS presentations count.

In both cases the adopter or user may not remove, alter, hide, or replace the logo or the statement while the project is presented as licensed under the NASL. Dropping the display ends the permission to reproduce the license text and violates the software license; curing the omission within thirty (30) days after becoming aware of it reinstates the permission, consistent with Section 11. A person who only uses the software privately and presents nothing to others has no display duty: the clause reaches presentations, and the text says so. No claim is made about how a court would treat it in a particular dispute.

`tools/add-nasl-logo.py` inserts the README block into an adopter's README, appends the credits notice (`templates/nova-identity-credits.txt`) with `--credits`, and `--check` verifies either form is present.

## What it is not

- The logo image is not part of the license text. The `LICENSE` file names the logo by its URL as a condition, but no image or markup goes inside the `LICENSE` file, so GitHub license detection and the operative text are not affected.
- It is not a registered trademark claim. Showing the logo does not claim or imply a trademark registration. The owner's declaration of rights in the Nova names, including the logo as part of the licensing identity the owner declares, is recorded in `docs/trademark-review.md`. No registration is established, no clearance has been done, and showing the logo does not imply either. The NOVA marks held by other parties recorded there remain unresolved.
- It is not legal review, endorsement, or certification of anyone's software. Whether the condition is enforceable has not had legal review.

## Adopter snippet

Copy `templates/readme-license-snippet.md` into your own README under `## License`, and carry `templates/nova-identity-credits.txt` into your About or Credits screen, docs, or package page. This is required by the license conditions above, not optional. The snippet loads the logo from this repository, so it needs this repository's `main` branch to keep the file at the same path.

## Technical notes

- The SVG uses only CSS animation inside the file. It has no scripts and no external references.
- It carries a `c2pa` metadata block exactly as the owner supplied it. The block was not changed or validated here.
- Line indentation that arrived as non-breaking spaces in the owner's message was converted to normal spaces, because the file is not valid XML otherwise. Nothing else was changed.
- The supplied file has two stray lines of markdown code-fence marks (three backticks each) around the INC. wordmark paths. They were kept as supplied. They are text nodes that renderers ignore, and the logo renders correctly.
- Animation depends on the viewer. GitHub shows SVG images in a README as images, and browsers animate them. A viewer that renders still images shows the first frame.
