# Changelog

All notable changes to the NASL project are recorded here. The release
lifecycle (draft, owner-reviewed draft, legal-review candidate, legally
reviewed candidate, owner-approved release, official NASL release) is
defined in `docs/versioning.md`. Nothing on this page is an official
release.

## 1.0 - draft (not released)

Current status: **draft**, awaiting owner review. No tag, no release, no
publication.

- Initial draft of the Nova All-purpose Software License (NASL),
  Version 1.0, prepared from the actual published texts of the MIT
  License and the Apache License, Version 2.0 (kept unchanged in
  `references/`).
- Official name applied consistently: Nova All-purpose Software License
  (NASL), Version 1.0.
- Permissive scope stated explicitly (Section 2): commercial and
  proprietary software, paid applications, enterprise deployment,
  commercial integrations, hosting, managed services, SaaS, commercial
  redistribution and modification, royalty-free, with no field-of-use
  restrictions.
- Apache-style patent grant (Section 3), limited to claims the
  contributor owns or has authority to license, with a defensive
  termination (patent retaliation) clause scoped to patent licenses for
  the Work that is the subject of the litigation.
- Redistribution conditions (Section 4): license copy, modified-file
  notices, notice retention, optional NOTICE file handling; explicit
  note that hosted or SaaS provision is not distribution; explicit
  permission for proprietary derivatives without copyleft, publication,
  or source-disclosure duties.
- Contribution provision (Section 5) states that submissions are a
  license, not an assignment.
- Ownership provision (Section 6) states that NASL transfers no
  copyright ownership.
- Warranty disclaimer (Section 8) and limitation of liability (Section
  9), each to the fullest extent permitted by applicable law.
- Termination (Section 11): automatic on violation, 30-day cure with
  reinstatement as of the cure date, downstream recipients unaffected,
  patent retaliation excluded from the cure window.
- Adoption appendix with the copyright placeholder and adopter
  instructions.
- Reference texts with sources and SHA-256 checksums, adoption
  templates for four comment styles, and documentation under `docs/`.
- Repository validation workflow under `.github/workflows/`.

- Final draft corrections: (1) copyright notice and verbatim
  reproduction permission for the NASL text, owner left as a marked
  placeholder; (2) Section 6 last sentence rewritten so it no longer
  points to Section 5; (3) Section 3 trigger reconciled: litigation is
  instituted by filing, and the filing date is the termination date.
  Validator gained checks for all three.

Pending before any release: owner review, then qualified legal review
(see `docs/legal-review-checklist.md`).
