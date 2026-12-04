# Redistributing NASL-licensed software

This guide explains Section 4 of the license in plain language. The
controlling text is Section 4 of `LICENSE`; this document does not
change it.

## When Section 4 applies

Section 4 applies when you distribute copies of the work or derivative
works, in source or object (binary) form, whether standalone, inside a
larger work, or inside a commercial or proprietary product.

Providing the software as a hosted, managed, or SaaS offering is not by
itself distribution. If no copies change hands, conditions (a) to (d)
are not triggered by the service alone, but condition (e) is: a service
that presents the software, its license, or its documentation to its
users must make the Nova identity display there. Copies you do
distribute, for example a client application shipped to users, must
comply with every condition.

## The five conditions

1. **License copy (4a).** Give every recipient a copy of NASL 1.0.
   Shipping the LICENSE file in your distribution is the simplest way.
2. **Modified-file notices (4b).** If you changed files, mark them
   prominently as changed by you. A line at the top of each modified
   file is enough.
3. **Notice retention (4c).** Keep the copyright, patent, trademark, and
   attribution notices from the source of the work in the source of what
   you distribute. You may drop notices that do not pertain to any part
   of what you distribute.
4. **NOTICE file (4d).** If the work ships a `NOTICE` file, reproduce
   its attribution notices in your distribution: in a NOTICE file, in
   the source or documentation, or in a display where such notices
   normally appear. Notices that do not pertain to your distribution can
   be left out. You may add your own attribution notices alongside, as
   long as they cannot be read as changing the license.
5. **Nova identity display (4e).** Show the animated NOVA INC. logo and
   the statement "Licensed under the Nova All-purpose Software License
   (NASL), Version 1.0" wherever you present the software, its license,
   its documentation, or its credits to others: README license sections,
   About or Credits screens, user interfaces, websites, package pages.
   You may not remove, alter, hide, or replace them. Use
   `templates/readme-license-snippet.md` for the README and
   `templates/nova-identity-credits.txt` for credits;
   `tools/add-nasl-logo.py` inserts and checks both. A presentation that
   would not otherwise exist is not required.

## Modified versions and larger works

You may license your own modifications, and your derivative work as a
whole, under different terms. NASL does not require:

- derivative works to be released under NASL,
- publication of modifications,
- disclosure of source code.

The portions of the original work you carry into your derivative remain
under NASL, and recipients get rights in those portions from the
original copyright owners under NASL.

## Not the same as copying the license text

Section 4 concerns copies of the licensed software. Reproducing the NASL
license document itself is covered by a separate permission at the end
of `LICENSE`: complete, unchanged copies only, no altered text presented
as official NASL, no trademark rights. Neither permission substitutes for
the other. Third-party materials in your distribution keep their own
licenses.

## Practical checklist

- [ ] LICENSE file included in the distribution.
- [ ] Modified files carry change notices.
- [ ] Original notices preserved in source.
- [ ] NOTICE attributions reproduced, if a NOTICE file exists.
- [ ] No contributor trademarks used in your product branding.
