#!/usr/bin/env python3
"""Helper for tools/validate.sh. Exit 0 = pass, 1 = fail (message on stderr).

These checks test wording and structure. They cannot judge legal meaning;
see docs/validation.md for what remains a manual review.
"""
import os, re, sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
os.chdir(ROOT)


def flat(text):
    return re.sub(r"\s+", " ", text).strip()


def read(path):
    with open(path, encoding="utf-8") as f:
        return f.read()


def sections():
    """Return {number: flattened text} for LICENSE sections 1..11."""
    text = read("LICENSE")
    body = text.split("TERMS AND CONDITIONS FOR USE", 1)[1]
    body = body.split("END OF TERMS AND CONDITIONS", 1)[0]
    parts = re.split(r"(?m)^ {3}(\d{1,2})\. ", body)
    out = {}
    for i in range(1, len(parts), 2):
        out[int(parts[i])] = flat(parts[i + 1])
    return out


def fail(msg):
    print(msg, file=sys.stderr)
    sys.exit(1)


def md_files():
    for dp, dn, fn in os.walk("."):
        dn[:] = [d for d in dn if d not in (".git", "references")]
        for f in fn:
            if f.endswith(".md"):
                yield os.path.join(dp, f)[2:]


def slug(heading):
    h = heading.strip().lower()
    h = re.sub(r"[`*_\[\]()]", "", h) if False else h
    h = re.sub(r"[^\w\- ]", "", h)
    return h.replace(" ", "-")


def anchors(path):
    out = set()
    in_code = False
    for line in read(path).splitlines():
        if line.startswith("```"):
            in_code = not in_code
        if not in_code and re.match(r"#{1,6} ", line):
            out.add(slug(re.sub(r"^#+\s*", "", line)))
    return out


def cmd_sec_has(n, needle):
    if flat(needle) not in sections()[int(n)]:
        fail("Section %s lacks: %s" % (n, needle))


def cmd_sec_lacks(n, needle):
    if flat(needle) in sections()[int(n)]:
        fail("Section %s still contains: %s" % (n, needle))


def cmd_sections():
    s = sections()
    if sorted(s) != list(range(1, 12)):
        fail("LICENSE sections found: %s" % sorted(s))
    titles = ["Definitions.", "Grant of Copyright License.", "Grant of Patent License.",
              "Redistribution.", "Submission of Contributions.", "Ownership.",
              "Trademarks.", "Disclaimer of Warranty.", "Limitation of Liability.",
              "Accepting Warranty or Additional Liability.", "Termination."]
    for i, t in enumerate(titles, 1):
        if not s[i].startswith(t):
            fail("Section %d title is not %r" % (i, t))


def cmd_links():
    bad = []
    for f in md_files():
        d = os.path.dirname(f)
        in_code = False
        for line in read(f).splitlines():
            if line.startswith("```"):
                in_code = not in_code
                continue
            if in_code:
                continue
            for link in re.findall(r"\]\(([^)\s]+)\)", line):
                if re.match(r"(https?:|mailto:)", link):
                    continue
                path, _, frag = link.partition("#")
                target = os.path.normpath(os.path.join(d, path)) if path else f
                if not os.path.exists(target):
                    bad.append("%s -> %s (missing target)" % (f, link))
                elif frag and target.endswith(".md") and frag not in anchors(target):
                    bad.append("%s -> %s (missing anchor)" % (f, link))
    if bad:
        fail("\n".join(bad))


def cmd_readme_nav():
    text = read("README.md")
    need = ["LICENSE", "NOTICE", "CHANGELOG.md", "docs/adoption-guide.md", "docs/faq.md",
            "docs/comparison.md", "docs/patent-policy.md", "docs/redistribution-guide.md",
            "docs/versioning.md", "docs/project-governance.md", "docs/legal-review-checklist.md",
            "docs/open-issues.md", "docs/validation.md", "CONTRIBUTING.md", "SECURITY.md",
            "CODE_OF_CONDUCT.md", "templates/README.md", "references/SOURCES.md",
            "docs/ownership-verification.md", "docs/legal-review-findings.md",
            "docs/trademark-review.md", "docs/release-readiness.md"]
    missing = [n for n in need if "](%s)" % n not in text]
    if missing:
        fail("README lacks links to: %s" % ", ".join(missing))
    if "## Contents" not in text:
        fail("README lacks a table of contents")


def cmd_templates():
    lic = read("LICENSE")
    app = lic.split("APPENDIX:", 1)[1]
    m = re.search(r"Copyright \(c\) \[YEAR\] \[COPYRIGHT HOLDER\]\s+(Licensed under.*?under the License\.)",
                  app, re.S)
    if not m:
        fail("cannot find the Appendix notice")
    want = flat(m.group(1))
    for t in ("slash-star", "hash", "double-dash", "xml"):
        raw = read("templates/header-%s.txt" % t)
        raw = re.sub(r"<!--|-->|/\*|\*/", " ", raw)
        raw = re.sub(r"(?m)^\s*(#|--|\*)", " ", raw)
        got = flat(raw)
        if want not in got:
            fail("template %s does not match the Appendix notice" % t)
        if "Copyright (c) [YEAR] [COPYRIGHT HOLDER]" not in got:
            fail("template %s lacks the adopter placeholder" % t)


def cmd_workflow():
    w = read(".github/workflows/validate.yml")
    must = [r"(?m)^on:", r"(?m)^\s+push:", r"(?m)^\s+pull_request:", r"permissions:\s*\n\s+contents: read",
            r"run: bash tools/validate\.sh", r"run: bash tools/test-validate\.sh"]
    for pat in must:
        if not re.search(pat, w):
            fail("workflow lacks pattern %s" % pat)
    if re.search(r"actions/checkout@v[1-4]\b", w):
        fail("workflow uses a deprecated checkout version")
    if not re.search(r"actions/checkout@[0-9a-f]{40}\s+#\s*v\d", w):
        fail("checkout is not pinned to a full commit SHA with a version comment")
    if re.search(r"continue-on-error|\|\|\s*true", w):
        fail("workflow can hide failures")
    if re.search(r"(?i)legal(ly)? (approved|cleared|reviewed)", w.replace("not legal", "")):
        fail("workflow claims legal approval")


def cmd_badge():
    t = read("README.md")
    want = "https://github.com/segz7448/NASL/actions/workflows/validate.yml"
    if want + "/badge.svg" not in t:
        fail("README CI badge does not point at this repository's validate workflow")
    if not os.path.exists(".github/workflows/validate.yml"):
        fail("badge points at a missing workflow")


def cmd_ownership():
    # Settled policy present, ownership unconfirmed everywhere, no invented entity.
    unconfirmed = re.compile(r"not (yet )?(confirmed|verified)|to be confirmed|unconfirmed|not established", re.I)
    for f in ["README.md", "docs/faq.md", "docs/open-issues.md", "docs/legal-review-checklist.md",
              "docs/project-governance.md", "docs/ownership-verification.md", "docs/release-readiness.md"]:
        t = flat(read(f))
        if not unconfirmed.search(t):
            fail("%s does not say ownership is unconfirmed" % f)
        if not re.search(r"intended", t, re.I) and f not in ("docs/release-readiness.md",):
            fail("%s does not use 'intended' for the Nova ownership statement" % f)
    for f in ["README.md", "docs/faq.md", "docs/open-issues.md", "docs/legal-review-checklist.md",
              "docs/project-governance.md", "CHANGELOG.md"]:
        t = read(f)
        if re.search(r"(?i)(ownership|owner) (is|has been) (now )?(confirmed|verified)", t):
            fail("%s claims ownership is confirmed" % f)


def cmd_stale():
    pats = [r"who owns the NASL copyright", r"may (people|others|anyone) reproduce the (license|NASL) text",
            r"reproduction (permission )?(is |remains )?(undecided|not yet decided|to be decided)",
            r"(not|never) been committed", r"Not yet confirmed\. The LICENSE has a marked"]
    for f in md_files():
        t = flat(read(f))
        for p in pats:
            if re.search(p, t, re.I):
                fail("stale statement in %s: %s" % (f, p))


def cmd_claims():
    pats = [r"NASL (is|has been) (now )?(OSI.approved|approved by (the )?OSI)",
            r"NASL (has|was) (been )?(assigned )?(an )?SPDX (identifier|registered)",
            r"NASL is (SPDX.registered|registered with SPDX)",
            r"(has|have) been (legally )?(reviewed|approved|cleared) by (a )?(lawyer|counsel|attorney)",
            r"NASL (is|has been) (legally (approved|enforceable|cleared)|trademark.cleared)",
            r"NASL is compatible with (all|every|any)",
            r"(official )?(NASL )?website is (now )?(live|published|available)",
            r"NASL (1\.0 )?(has been|was) (officially )?(released|published|announced)"]
    for f in list(md_files()) + ["LICENSE", "NOTICE"]:
        t = flat(read(f))
        for p in pats:
            if re.search(p, t, re.I):
                fail("unsupported claim in %s: %s" % (f, p))
    if "https://license.novamail.store" not in read("README.md"):
        fail("README does not link the official website")


def cmd_no_invented_entity():
    pat = re.compile(r"Nova\s+(Inc|LLC|Ltd|Limited|Corp|Corporation|GmbH|Technologies|Labs|Software)\b\.?", re.I)
    for f in list(md_files()) + ["LICENSE", "NOTICE"]:
        if pat.search(read(f)):
            fail("invented legal entity name in %s" % f)
    lic = flat(read("LICENSE"))
    m = re.search(r"Copyright © 2026 (.*?) All rights reserved", lic)
    if not m or "ACTUAL COPYRIGHT OWNER - TO BE CONFIRMED BEFORE OFFICIAL RELEASE" not in m.group(1):
        fail("LICENSE document notice does not keep the owner placeholder")


def cmd_no_dual():
    lic = flat(read("LICENSE"))
    for p in [r"at Your option", r"choose between", r"or the Apache", r"or the MIT", r"dual.licen"]:
        if re.search(p, lic, re.I):
            fail("LICENSE contains dual-license language: %s" % p)
    for f in os.listdir("."):
        if re.match(r"(?i)(COPYING|UNLICENSE|LICEN[SC]E[.\-].+|MIT|APACHE.*)$", f):
            fail("competing root license file %s" % f)
    for t in ("MIT.txt", "Apache-2.0.txt"):
        if re.search(r"NASL|Nova", read("references/" + t)):
            fail("reference %s contains NASL wording" % t)


def cmd_reference_identity():
    mit = read("references/MIT.txt")
    ap = read("references/Apache-2.0.txt")
    if not mit.startswith("Copyright <YEAR> <COPYRIGHT HOLDER>"):
        fail("MIT reference does not start with the canonical notice")
    if "THE SOFTWARE IS PROVIDED" not in mit:
        fail("MIT reference lacks the warranty disclaimer")
    if "Apache License" not in ap or "Version 2.0, January 2004" not in ap or "END OF TERMS AND CONDITIONS" not in ap:
        fail("Apache reference is incomplete")
    src = read("references/SOURCES.md")
    for u in ("https://opensource.org/license/mit", "https://www.apache.org/licenses/LICENSE-2.0.txt"):
        if u not in src:
            fail("SOURCES.md lacks %s" % u)


def cmd_version():
    lic = read("LICENSE")
    if "NASL, Version 1.0" not in lic:
        fail("LICENSE lacks 'NASL, Version 1.0'")
    for f in list(md_files()) + ["LICENSE", "NOTICE"] + ["templates/header-hash.txt"]:
        for m in re.finditer(r"(NASL|Software License)[^.\n]{0,40}?(?:Version|version|v)\s*(\d+\.\d+)", read(f)):
            if m.group(2) != "1.0":
                fail("%s mentions a NASL version other than 1.0: %s" % (f, m.group(0)))
    ch = read("CHANGELOG.md")
    if not re.search(r"(?m)^## 1\.0 - draft", ch):
        fail("CHANGELOG lacks the 1.0 draft heading")
    if not re.search(r"(?m)^# .*\(NASL\)(,)? (Version )?1\.0", read("README.md")):
        fail("README title does not name NASL Version 1.0")


def cmd_distinction():
    # Document copyright and software permissions must be separated in key docs.
    for f in ["README.md", "docs/faq.md", "docs/adoption-guide.md", "docs/redistribution-guide.md"]:
        t = flat(read(f)).lower()
        if "software" not in t or not re.search(r"separate|two different|not the same", t):
            fail("%s does not separate document copyright from software permissions" % f)
        if "unchanged" not in t and "verbatim" not in t:
            fail("%s does not mention verbatim/unchanged reproduction" % f)


def cmd_licensor_terms():
    # Every sentence in LICENSE that says the Licensor owns or retains the Work is a defect.
    t = flat(read("LICENSE"))
    for p in [r"Licensor retains ownership", r"Licensor (owns|is the owner)",
              r"You retain copyright ownership of Your Contributions"]:
        if re.search(p, t):
            fail("LICENSE still treats a role as automatic owner: %s" % p)
    d = flat(read("docs/faq.md") + read("README.md") + read("docs/adoption-guide.md"))
    if re.search(r"the licensor (owns|retains ownership)", d, re.I):
        fail("docs treat the Licensor as automatic owner")


CMDS = {k[4:]: v for k, v in globals().items() if k.startswith("cmd_")}

if __name__ == "__main__":
    name = sys.argv[1].replace("-", "_")
    CMDS[name](*sys.argv[2:])
