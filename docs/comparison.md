# How the MIT and Apache 2.0 texts informed NASL 1.0

The comparison below was made against the actual published texts preserved
in `references/MIT.txt` and `references/Apache-2.0.txt`, not against
summaries or remembered versions. One caution applies throughout: similar
wording can have different legal consequences when placed in a different
document, so this comparison describes drafting lineage, not proof that
NASL provisions will be read exactly as the MIT or Apache originals are.

## Provision-by-provision map

| NASL 1.0 | MIT source | Apache 2.0 source | Treatment |
| --- | --- | --- | --- |
| Title and identity ("NASL, Version 1.0") | none | none | Independently introduced. Neither reference is named as the license. |
| Copyright placeholder line at top | The MIT copyright line with `<YEAR> <COPYRIGHT HOLDER>` | Appendix boilerplate | Adapted from both; placeholder retained, with an explanation that it names the adopter's project, not the owner of the license text. |
| Section 1, Definitions | none (MIT has no definitions) | Section 1 | Retained with light trimming. Same defined terms: License, Licensor, Legal Entity, You, Source, Object, Work, Derivative Works, Contribution, Contributor. NASL adds "Copyright Owner" and states that being the Licensor or a Contributor does not make a person the owner. |
| Section 2, copyright grant | "Permission is hereby granted, free of charge... to use, copy, modify, merge, publish, distribute, sublicense, and/or sell" | Section 2 grant architecture (perpetual, worldwide, non-exclusive, no-charge, royalty-free, irrevocable) | Combined. The verb list follows MIT (use, copy, reproduce, modify, merge, publish, sublicense, sell, distribute) plus Apache's (prepare Derivative Works, publicly display, publicly perform). The grant structure follows Apache. |
| Section 2, commercial scope | implied by "without restriction" | implied by "use" | Independently introduced as explicit text: commercial, proprietary, paid, enterprise, integration, hosting, managed service, SaaS, commercial redistribution and modification, royalty-free, no field-of-use restrictions. Neither reference states this out loud. |
| Section 2, third-party rights | none | none | Independently introduced: a Contributor grants only rights it owns or is legally authorized to license; an authorized Licensor grants only within its authority; third-party materials keep their own licenses. |
| Section 3, patent grant | none | Section 3, first paragraph | Retained. Limited to claims licensable by the Contributor that are necessarily infringed by the Contribution alone or combined with the Work. Added one clarifying sentence that a Contributor grants only what they own or have authority to license. |
| Section 3, patent retaliation | none | Section 3, final paragraph | Retained with clarification. Trigger defined (filing a patent infringement claim, cross-claim, or counterclaim; defense excluded). Scope: patent licenses only, for the Work that is the subject of the litigation, effective on the filing date. Copyright license unaffected. Not curable under Section 11. |
| Section 4 (a)-(e), redistribution conditions | "The above copyright notice and this permission notice shall be included in all copies" | Section 4 (a)-(d) | Retained from Apache, which subsumes MIT's notice rule: license copy, modified-file notices, notice retention excluding irrelevant notices, optional NOTICE file handling with the same placement rules. NASL adds condition (e), the Nova identity display. |
| Section 4, hosted services | none | none | Independently introduced: providing the Work as a hosted, managed, or SaaS offering is not by itself distribution and does not by itself trigger condition (a). |
| Section 4, proprietary derivatives | implied ("sublicense", "sell") | Section 4 final paragraph | Retained from Apache and made explicit: no copyleft, no publication duty, no source-disclosure duty; the original Work's portions remain under NASL. |
| Section 5, contributions | none | Section 5 | Retained, plus clarifications: the submitter grants only rights it owns or may license, and the actual owner keeps ownership; submission is a license, not an assignment; exclusion by "Not a Contribution" marking; separate agreements supersede. |
| Section 6, ownership | none | none | Independently introduced: NASL transfers no ownership; each Copyright Owner keeps what it actually owns; an authorized Licensor does not become the owner; modifying a Work does not transfer ownership of the original. |
| Section 7, trademarks | none | Section 6 | Retained and extended: covers logos, branding, and the names "Nova", "Nova All-purpose Software License", and "NASL" as a product brand; states no trademark registration is claimed. |
| Section 8, warranty disclaimer | "THE SOFTWARE IS PROVIDED 'AS IS'..." | Section 7 | Combined: MIT's all-caps warranty categories (TITLE, NON-INFRINGEMENT, MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE) inside Apache's structure, limited "to the fullest extent permitted by applicable law", with a sentence that non-waivable statutory rights stand. |
| Section 9, limitation of liability | merged into MIT's disclaimer paragraph | Section 8 | Retained from Apache nearly verbatim, with "to the fullest extent permitted by applicable law" added. Flagged for legal review. |
| Section 10, accepting warranty or liability | none | Section 9 | Retained; added that offering such terms does not bind other Contributors without their authority. |
| Section 11, termination and cure | none | none (Apache 2.0 has no general termination clause) | Independently introduced. Automatic termination on violation; 30-day cure window measured from awareness, with reinstatement as of the cure date; the cure period is not a period of continued rights; downstream recipients unaffected; Section 3 retaliation excluded from cure; protective sections survive. The cure-window approach follows the model used by later licenses (GPLv3 section 8) as a concept, not copied text. |
| Final section, copyright in the NASL text | none | none | Independently introduced: the NASL text is protected by copyright; verbatim reproduction for adoption is permitted; altered versions cannot be presented as official NASL; no trademark rights. The notice names Nova Inc. by the owner's declaration, not independently verified. |
| Appendix, how to apply | MIT's adoption practice | Appendix | Adapted from Apache's appendix; points to the project's LICENSE file (no canonical URL is verified yet; see `docs/release-readiness.md`, gate G). |

## Concepts excluded

- MIT's brevity alone: NASL is short but adopts Apache's definitional
  precision where brevity would leave the patent and redistribution rules
  ambiguous.
- Apache's name, URL, and any representation that NASL is the Apache
  License. The Apache Software Foundation permits reuse and modification of
  its license text but requires that a modified license not be represented
  as the Apache License; see `NOTICE`.
- Any dual-licensing or alternative-path structure.
- Any field-of-use restriction, commercial approval requirement, or
  mandatory payment condition.

## Wording differences and intended effect

- NASL Section 2 uses "free of charge and royalty-free" plus an explicit
  no-additional-permission sentence; intended to remove any argument that
  commercial use needs a separate agreement.
- NASL Section 3 adds the ownership-limit sentence; intended to prevent a
  reading that a contributor grants patents they do not control.
- NASL Section 11 is new; intended to give a predictable breach rule
  without the harshness of permanent termination for an honest, promptly
  cured mistake.

## NASL text versus the reference texts

- **NASL's own text** is the root `LICENSE`. It is the only controlling
  license in this repository.
- **MIT reference** (`references/MIT.txt`) and **Apache 2.0 reference**
  (`references/Apache-2.0.txt`) are unchanged copies kept for study.
  Their checksums are in `references/SOURCES.md`. They are not options
  for adopters and NASL is not offered under them.

## Material differences from each reference

| Area | MIT | Apache 2.0 | NASL 1.0 |
| --- | --- | --- | --- |
| Defined terms | None | Yes | Yes, plus "Copyright Owner" |
| Express patent grant | No | Yes | Yes, limited to claims the Contributor owns or may license |
| Patent retaliation | No | Yes | Yes, triggered by filing, scoped to the Work in suit |
| Termination | None stated | Patent retaliation only | Automatic on violation, reinstated if cured within 30 days after awareness (Section 11) |
| Authority to license | Not addressed | Not addressed | Grants limited to rights owned or authorized |
| Adopter logo display | None | None | Required (Section 4 condition (e)): anyone who presents the software, its license, docs, or credits to others must show the NOVA INC. logo there and may not remove it; adopters must also show it in their README license section ("About this document" condition). Purely private use carries no display duty. |

## Unverified compatibility questions

No compatibility with any other license has been assessed or is claimed.
Open questions include whether NASL code can be combined with MIT code,
Apache 2.0 code, or copyleft code in one work, and in which direction.
Each combination needs its own review. NASL has no OSI approval and no
SPDX identifier, so tools that rely on either will not recognize it.
