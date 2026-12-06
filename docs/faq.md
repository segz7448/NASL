# NASL 1.0 FAQ

## Who owns the copyright in the NASL license text?

Nova Inc., by the owner's declaration. The LICENSE notice reads
"Copyright © 2026 Nova Inc." That is not independently verified: no
address, registration number or ownership evidence has been
established. The `[YEAR] [COPYRIGHT HOLDER]` placeholder in the adopter
header is a different thing. It is for your own project and intentionally
remains. See `docs/ownership-verification.md`.

## Can I copy the NASL text into my project?

Yes. The NASL text is protected by copyright, and you may reproduce and
distribute the official, complete, unmodified text verbatim to adopt NASL.
You may not alter it or present an altered text as the official NASL, and
the permission grants no trademark rights. That permission concerns the
license document only. It is separate from the permissions NASL gives you
for the software released under it.

## Must my project show the NOVA INC. logo?

Yes, if your project adopts the NASL, and yes whenever you present NASL software to others. By the owner's decisions (C17 and C18), the license text makes the logo display a mandatory condition twice over. Adopting the license text requires the logo in your README, immediately under your license-section heading, with the statement "Licensed under the Nova All-purpose Software License (NASL), Version 1.0" (`LICENSE`, "About this document" section). And Section 4 condition (e) requires everyone who uses, copies, modifies, distributes, hosts, or ships the software to show the logo and the statement wherever they present the software, its license, its documentation, or its credits: READMEs, About or Credits screens, user interfaces, websites, package pages, and hosted or SaaS presentations. You may not remove, alter, hide, or replace them while the project is presented as licensed under the NASL. If the display is dropped, the permission to reproduce the license text ends and the software license is violated; curing the omission within thirty (30) days after becoming aware of it reinstates the permission, consistent with Section 11. The snippet in `templates/readme-license-snippet.md` has the exact README block, `templates/nova-identity-credits.txt` is the credits form, and `tools/add-nasl-logo.py` inserts and checks both. The logo image is not part of the license text: keep it out of your `LICENSE` file. Showing it does not claim or imply a trademark registration or clearance. A person who only uses the software privately and presents nothing to others has no display duty; the clause reaches presentations, and whether it is enforceable has not had legal review. The software permissions in Sections 2 and 3 are otherwise unchanged and stay permissive.

## What is NASL?

The Nova All-purpose Software License, Version 1.0: a new, permissive
software license drafted from the actual texts of the MIT License and the
Apache License, Version 2.0.

## Is NASL the MIT License or the Apache License?

No. It is one independently named license with its own terms. MIT and
Apache 2.0 were used as drafting references; the copies in `references/`
are research material, not license options.

## Is NASL a dual license? Do I choose between MIT and Apache?

No. There is one license, one name, one version, one set of terms. There
is nothing to choose.

## Can I use NASL software commercially?

Yes. Commercial software, proprietary software, paid applications,
enterprise deployment, commercial integrations, hosting, managed
services, SaaS, commercial redistribution, and commercial modification
are all permitted (Section 2). Royalty-free, with no additional
permission needed.

## Can I use NASL software in a closed-source product?

Yes. You may distribute modified versions under your own terms. There is
no copyleft and no source-disclosure duty. The original work's portions
remain under NASL, and you must still meet the Section 4 notice
conditions for copies you distribute.

## Do I owe Nova or the NASL authors anything?

No royalties and no fees for exercising the rights the license grants.

## What must I do when I redistribute?

Give recipients a copy of the license, mark files you modified, preserve
notices, reproduce NOTICE file attributions if a NOTICE file exists, and
make the Nova identity display: show the NOVA INC. logo and the license
statement wherever you present the software, its license, or its docs
(Section 4 condition (e)). See `docs/redistribution-guide.md`.

## What happens if I sue over patents?

If you sue anyone alleging the work or a contribution in it infringes
your patent, your patent licenses for that work end on the filing date
(Section 3). Your copyright license is unaffected by that rule.

## What happens if I break the license conditions?

Your rights terminate automatically on the date of the violation. Fix
the violation within 30 days of becoming aware of it and your rights are
reinstated as of the fix date (Section 11). People who received the
software from you keep their own rights while they comply.

## What is the difference between a Licensor and the copyright owner?

The Licensor is the copyright owner or someone the owner authorized to
grant the License. An authorized Licensor does not become the owner by
licensing, and it grants only rights the owner has authorized (Sections
1, 2, 6).

## Do I own my modifications?

Yes, to the extent you own them. NASL transfers no ownership (Section
6). You own what you independently author; the original owners keep what
they own.

## If I contribute to a NASL project, do I lose my copyright?

No. Submitting a contribution licenses it under NASL; it does not assign
it (Section 5). The copyright owner keeps ownership. If you submit
something as an employee or contractor, you license only the rights you
are authorized to license, and the actual owner keeps the rest.

## Can I call my product "NASL-powered" or use the Nova name?

No, not as branding. Section 7 keeps "Nova", "Nova All-purpose Software
License", "NASL", and contributor marks out of product branding.
Ordinary attribution, saying your project is licensed under NASL 1.0, is
fine.

## Is NASL compatible with other licenses?

Unknown. No compatibility analysis has been done and none is claimed.
Check each combination yourself or with counsel.

## Where is the official NASL website?

https://license.novamail.store, designated by the owner on 2026-12-05. On that date the license file on the site was byte-identical to `LICENSE` in this repository (see the website verification record in `docs/release-readiness.md`). The controlling text is the `LICENSE` file on `main`.

## Has NASL been reviewed by a lawyer?

Yes. The owner states that NASL completed review by a licensed attorney and
passed it. This is recorded as a project milestone. The repository holds
no review document and no review date is recorded. The owner names the attorney as Caleb Williams (15 years of experience) of the law firm APEX; this is owner-stated and not independently verified. See
`docs/legal-review-status.md`.

## How is NASL different from NSAL?

NASL (Nova All-purpose Software License) is permissive. NSAL (Nova
Source Available License) is a separate, source-available project with a
commercial permission requirement. The two share no terms and neither
changes the other.

## Can I ship a binary built from NASL software?

Yes. Give recipients a copy of the License with the binary, for example
in an about screen, a `licenses` folder or the installer, and carry
applicable NOTICE text where notices normally appear (Section 4). Source
notices (4c) are limited to the Source form of Derivative Works.

## Does NASL cover my dependencies?

No. Third-party software keeps its own license, and NASL grants no
rights in it (Section 2). Check each dependency separately.

## How do I report a defect in the license or the docs?

Open an issue with the license-text or documentation template. A report
does not change the license; changes need owner authorization.
