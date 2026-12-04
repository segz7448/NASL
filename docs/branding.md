# Branding: the NOVA INC. logo

The animated NOVA INC. logo is the visual identity the owner chose for NASL. It is stored at `assets/nova-inc-logo.svg` and loaded from this raw GitHub URL on the `main` branch:

`https://raw.githubusercontent.com/segz7448/NASL/main/assets/nova-inc-logo.svg`

## Where it appears in this repository

- `README.md`, immediately under the main title.
- `README.md`, under the `## License` heading.
- `templates/readme-license-snippet.md`, the copyable snippet for adopters.

## What it is not

- It is not part of the license text. The `LICENSE` file contains no markup or image reference, so GitHub license detection and the operative text are not affected.
- It is not a trademark claim. Showing the logo does not claim or imply a trademark registration. The owner's declaration of rights in the Nova names is recorded in `docs/trademark-review.md`. No registration is established, no clearance has been done, and showing the logo does not imply either. The NOVA marks held by other parties recorded there remain unresolved.
- It is not legal review, endorsement, or certification of anyone's software.

## Adopter snippet

Copy `templates/readme-license-snippet.md` into your own README under `## License`. The snippet loads the logo from this repository, so it needs this repository's `main` branch to keep the file at the same path.

## Technical notes

- The SVG uses only CSS animation inside the file. It has no scripts and no external references.
- It carries a `c2pa` metadata block exactly as the owner supplied it. The block was not changed or validated here.
- Line indentation that arrived as non-breaking spaces in the owner's message was converted to normal spaces, because the file is not valid XML otherwise. Nothing else was changed.
- The supplied file has two stray lines of markdown code-fence marks (three backticks each) around the INC. wordmark paths. They were kept as supplied. They are text nodes that renderers ignore, and the logo renders correctly.
- Animation depends on the viewer. GitHub shows SVG images in a README as images, and browsers animate them. A viewer that renders still images shows the first frame.
