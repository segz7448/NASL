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
    if sorted(s) != list(range(1, 13)):
        fail("LICENSE sections found: %s" % sorted(s))
    titles = ["Definitions.", "Grant of Copyright License.", "Grant of Patent License.",
              "Redistribution.", "Submission of Contributions.", "Ownership.",
              "Trademarks.", "Disclaimer of Warranty.", "Limitation of Liability.",
              "Accepting Warranty or Additional Liability.", "Termination.", "Governing Law and Venue."]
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
            "docs/trademark-review.md", "docs/release-readiness.md",
            "docs/full-repository-audit.md", "docs/license-analysis.md", "docs/change-report.md",
            "docs/decision-register.md"]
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
    raw = read(".github/workflows/validate.yml")
    w = "\n".join(l for l in raw.splitlines() if not l.lstrip().startswith("#"))
    if re.search(r"(?m)^\s*if:\s*(false|\$\{\{\s*false\s*\}\})", w):
        fail("workflow has a disabled step or job")
    must = [r"(?m)^on:", r"(?m)^\s+push:", r"(?m)^\s+pull_request:", r"permissions:\s*\n\s+contents: read",
            r"run: bash tools/validate\.sh", r"run: bash tools/test-validate\.sh"]
    for pat in must:
        if not re.search(pat, w):
            fail("workflow lacks pattern %s" % pat)
    if not re.search(r"(?m)^\s+actions: read\s*$", w) or re.search(r"(?m)^\s+[a-z-]+: write\s*$", w):
        fail("workflow permissions must be read-only: contents read and actions read, no write permission")
    if not re.search(r"NASL_ONLINE: \"1\"", w) or not re.search(r"(?s)NASL_ONLINE: \"1\".{0,300}run: bash tools/validate\.sh", w):
        fail("workflow does not run tools/validate.sh with NASL_ONLINE=1, so the live verification would silently be offline")
    if re.search(r"(?i)\$\{\{\s*secrets\.", w) or re.search(r"GITHUB_TOKEN: (?!\$\{\{ github\.token \}\})", w):
        fail("workflow must use only the read-only github.token, never a secret")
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
    # Ownership of the NASL text (publisher Nova Inc.) is recorded as publicly verified, no invented entity.
    for f in ["README.md", "docs/faq.md", "docs/open-issues.md",
              "docs/project-governance.md", "docs/ownership-verification.md", "docs/release-readiness.md"]:
        t = flat(read(f))
        if not re.search(r"publicly verified", t, re.I):
            fail("%s does not record the Nova ownership as publicly verified" % f)
        if re.search(r"owner[- ]declared|not independently verified", t, re.I):
            fail("%s still carries an owner-declared or not-independently-verified qualifier on a current status line" % f)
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


def _site_verified():
    m = re.search(r"(?m)^## Website verification record \((\d{4}-\d{2}-\d{2})\)\n(.*?)(?=^## |\Z)", read("docs/release-readiness.md"), re.S)
    if not m:
        return False
    rows = {}
    for line in m.group(2).splitlines():
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if line.startswith("|") and len(cells) == 3:
            rows[cells[0]] = cells[1]
    return all(rows.get(k) == "PASSED" for k in ("DNS", "HTTPS", "Canonical text and download"))


def cmd_claims():
    # The attorney review is a recorded owner-stated milestone (docs/legal-review-status.md).
    # Claims about it are accepted only while that record exists and says so; other
    # claims (enforceability, trademark clearance) still need evidence.
    pats = [r"NASL (is|has been) (legally (enforceable|cleared)|trademark.cleared)",
            r"NASL is compatible with (all|every|any)",
            r"NASL (1\.0 )?(has been|was) (officially )?(released|published|announced)"]
    # A statement that the website is live is a claim that needs evidence: it is
    # accepted only while the dated website verification record shows DNS, HTTPS
    # and the canonical text as PASSED. Without that record it is unsupported.
    site_pats = [r"(official )?(NASL )?website is (now )?(live|published|available)",
                 r"(website|web site|site)[^.\n]{0,30}\b(is|are|went|now)\s+(now\s+)?(live|online|up and running|operational)"]
    if not _site_verified():
        pats = pats + site_pats
    sent_pats = [
        r"(trademark|name) (is|has been) (cleared|available)|no (trademark )?conflicts (were )?found",
        r"(this audit|the audit|the agent|the validator|the automated checks?|CI|the engineering (agent|review)) (conducted|performed|carried out) (the |an? )?(attorney|legal) review"]
    neg = re.compile(r"\b(not|no|never|neither|nor|pending|required|until|before|without|unless|if|whether|cannot|yet)\b|\?$", re.I)
    for f in list(md_files()) + ["LICENSE", "NOTICE"]:
        t = flat(read(f))
        for p in pats:
            if re.search(p, t, re.I):
                fail("unsupported claim in %s: %s" % (f, p))
        for sentence in re.split(r"(?<=[.?!])\s+", t):
            if neg.search(sentence):
                continue
            for p in sent_pats:
                if re.search(p, sentence, re.I):
                    fail("unsupported claim in %s: %s" % (f, sentence[:100]))
    if "https://license.novamail.store" not in read("README.md"):
        fail("README does not link the official website")


def cmd_no_invented_entity():
    pat = re.compile(r"Nova\s+((?i:LLC|L\.L\.C|Ltd|Limited|Corp|Corporation|GmbH|AG|SA|BV|Pty|PLC|LLP)\b|(?:Company|Holdings|Group|Systems|Technologies|Technology|Labs|Software|Foundation|Ventures|Studios|Solutions)\b)")
    for f in list(md_files()) + ["LICENSE", "NOTICE"]:
        if pat.search(read(f)):
            fail("invented legal entity name in %s" % f)
    lic = flat(read("LICENSE"))
    m = re.search(r"Copyright © 2026 (.*?) All rights reserved", lic)
    if not m or m.group(1) != "Nova Inc.":
        fail("LICENSE document notice does not name exactly Nova Inc.")
    if "on the owner's own declaration" not in lic:
        fail("LICENSE does not record the owner declaration")
    # Owner decision 2026-12-06 (preserve NASL 1.0): LICENSE on main is the
    # released 1.0 text, byte for byte. The notice sentence the released text
    # carries is therefore expected, and any other text is a change that needs
    # a separately authorized versioning process.
    import hashlib as _h
    if _h.sha256(open("LICENSE", "rb").read()).hexdigest() != "7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94":
        fail("LICENSE on main is not byte-identical to the released NASL 1.0 text (owner decision 2026-12-06: preserve NASL 1.0)")
    if "That declaration has not been independently verified." not in lic:
        fail("LICENSE does not carry the notice sentence of the released NASL 1.0 text")
    if re.search(r"Nova Inc\.?,? (is|are) (the )?(a )?(registered|incorporated|Delaware|Canadian|California)", lic, re.I):
        fail("LICENSE states invented entity details")
    for f in md_files():
        t = flat(read(f))
        for x in re.finditer(r"Nova Inc\.?,? (is|are) (a |an |the )?(registered|incorporated|Delaware|Canadian|California|located|based|headquartered)", t, re.I):
            fail("invented entity detail in %s" % f)
        if re.search(r"Nova Inc\.?[^.]{0,80}(address|registration number|incorporated in)\s*(is|:)\s*\w", t, re.I):
            fail("invented entity detail in %s" % f)
    for f in ["docs/ownership-verification.md", "README.md"]:
        if not re.search(r"publicly verified", flat(read(f)), re.I):
            fail("%s does not say Nova Inc. is publicly verified" % f)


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
    for u in ("https://www.apache.org/licenses/LICENSE-2.0.txt",):
        if u not in src:
            fail("SOURCES.md lacks %s" % u)
    if "MIT.txt" not in src:
        fail("SOURCES.md lacks the MIT reference row")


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
        fail("CHANGELOG lacks the 1.0 draft heading (history must be kept)")
    if not re.search(r"(?m)^## 1\.0 RC5", ch):
        fail("CHANGELOG lacks the 1.0 RC5 heading")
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


def cmd_no_nsal():
    for f in ["LICENSE"] + list(md_files()):
        t = flat(read(f))
        if f == "LICENSE" and re.search(r"Source[- ]Available|NSAL", t):
            fail("LICENSE contains NSAL or source-available language")
        if re.search(r"NASL\)?,? (is|means|stands for) (the )?(Nova )?Source[- ]Available", t):
            fail("%s defines NASL as the source-available license" % f)
        if re.search(r"NSAL[^.]{0,40}(is|are) (part of|the same as|included in) NASL", t):
            fail("%s merges NSAL into NASL" % f)


def cmd_placeholder():
    want = "[ACTUAL COPYRIGHT OWNER - TO BE CONFIRMED BEFORE OFFICIAL RELEASE]"
    for f in ["LICENSE"] + list(md_files()):
        t = flat(read(f))
        for m in re.finditer(r"\[ACTUAL COPYRIGHT OWNER", t):
            if not t[m.start():].startswith(want):
                fail("%s has a malformed owner placeholder" % f)
    lic = flat(read("LICENSE"))
    if lic.count("[YEAR] [COPYRIGHT HOLDER]") != 2:
        fail("LICENSE must carry the adopter placeholder exactly twice (header and Appendix)")


SURVIVAL = "Sections 1, 5, 6, 7, 8, 9, 10, 12, and this section"


def _license_survival():
    m = re.search(r"Sections [0-9, ]+, and this section", flat(read("LICENSE")))
    if not m:
        fail("LICENSE has no survival list")
    return m.group(0)


def cmd_gate_register():
    # Gate C must agree with the decision register.
    reg = read("docs/decision-register.md")
    undecided = []
    for l in reg.splitlines():
        c = [x.strip() for x in l.strip("|").split("|")]
        if len(c) == 8 and re.match(r"^[AC]\d+$", c[0]):
            if re.search(r"(?i)^(open|pending|undecided|tbd|not decided)|not (yet )?confirmed|unconfirmed|^default", c[5]):
                undecided.append(c[0])
    rows = [l for l in read("docs/release-readiness.md").splitlines() if l.startswith("| C |")]
    if len(rows) != 1:
        fail("gate C must appear exactly once")
    status = [x.strip() for x in rows[0].strip("|").split("|")][2]
    if undecided and status != "Open":
        fail("gate C is %r but register rows are undecided: %s" % (status, ", ".join(undecided)))
    if not undecided and status == "Open":
        fail("gate C is Open but every register row is decided")


def cmd_survival_docs():
    want = _license_survival()
    if want != SURVIVAL:
        fail("LICENSE survival list changed; update the validator and docs together: %s" % want)
    reg = read("docs/decision-register.md")
    rows = [l for l in reg.splitlines() if l.startswith("| C12 |")]
    if len(rows) != 1 or want not in flat(rows[0]):
        fail("decision register C12 does not carry the LICENSE survival list")
    fnd = read("docs/legal-review-findings.md").split("## Reconciliation", 1)[-1]
    rows = [l for l in fnd.splitlines() if l.startswith("| C12 ")]
    if len(rows) != 1 or want not in flat(rows[0]):
        fail("findings reconciliation C12 does not carry the LICENSE survival list")


_NUM = {"eleven": 11, "twelve": 12, "thirteen": 13, "ten": 10}


def cmd_section_count():
    n = len(sections())
    for f in list(md_files()):
        for line in read(f).splitlines():
            if "at the audit" in line:
                continue
            for m in re.finditer(r"(?i)\b(\d+|ten|eleven|twelve|thirteen) (numbered )?sections\b", line):
                v = _NUM.get(m.group(1).lower()) or int(m.group(1))
                if v != n and v > 9:
                    fail("%s says %s sections but LICENSE has %d" % (f, m.group(1), n))
            for m in re.finditer(r"(?i)\bsections 1 (to|through) (\d+)", line):
                if int(m.group(2)) != n:
                    fail("%s says sections 1 to %s but LICENSE has %d" % (f, m.group(2), n))
    if not re.search(r"\b%d (numbered )?sections\b" % n, flat(read("docs/validation.md"))):
        fail("docs/validation.md does not state the %d LICENSE sections" % n)


def cmd_no_pending_law():
    pend = re.compile(r"(?i)pending|undecided|not (yet )?decided|awaiting|to be decided|owner decision (is )?(needed|required)")
    topic = re.compile(r"(?i)governing law|delaware|\bC13\b|jurisdiction")
    for f in list(md_files()):
        if f.endswith("full-repository-audit.md"):
            continue
        for line in read(f).splitlines():
            if topic.search(line) and pend.search(line) and not re.search(r"(?i)\bno\b[^.]*pending|not pending", line):
                fail("%s still calls governing law pending: %s" % (f, line.strip()[:100]))


REPO = "segz7448/NASL"


def _verification_record():
    """Parse the current verification record from docs/change-report.md.

    Returns (sha, run_id, fields) or calls fail(). Offline structural checks
    only; no network and no claim about live GitHub state.
    """
    t = read("docs/change-report.md")
    if len(re.findall(r"(?m)^## Current verification\s*$", t)) != 1:
        fail("docs/change-report.md must have exactly one '## Current verification' section")
    sec = t.split("## Current verification", 1)[1]
    sec = re.split(r"(?m)^## ", sec)[0]
    cur, _, hist = sec.partition("### Historical records")
    if re.search(r"(?im)^Recorded main commit:", t):
        fail("obsolete current-record format 'Recorded main commit:' found; the current record uses 'Verified main commit:' and historical entries use 'Historical main commit'")
    # Verified main commit line: exactly one, well formed.
    lines = [l for l in cur.splitlines() if l.startswith("Verified main commit:")]
    if len(lines) != 1:
        fail("exactly one 'Verified main commit:' line is required, found %d" % len(lines))
    m = re.match(r"^Verified main commit: `([0-9a-f]{40})`", lines[0])
    if not m:
        fail("the 'Verified main commit:' value is missing or malformed (need 40 lowercase hex in backticks)")
    sha = m.group(1)
    # Table fields.
    fields = {}
    for row in cur.splitlines():
        cells = [c.strip().strip("`") for c in row.split("|")]
        if len(cells) >= 4 and cells[1] and cells[1] != "Item" and not set(cells[1]) <= set("-"):
            if cells[1] in fields:
                fail("current verification record has a duplicate or conflicting %r row" % cells[1])
            fields[cells[1]] = cells[2]
    for need in ["Main branch", "Main commit", "CI run", "CI commit", "CI conclusion",
                 "Workflow", "Required job", "Repository validation", "Regression tests",
                 "Tracked files", "Tags", "Releases", "Main ruleset",
                 "Required status check", "Tag ruleset", "LICENSE SHA-256"]:
        if need not in fields:
            fail("current verification record is missing the %r row" % need)
    if fields["Main branch"] != "main":
        fail("current verification record: Main branch must be 'main'")
    if fields["Main commit"] != sha:
        fail("current verification record: Main commit row disagrees with the Verified main commit line")
    if not re.fullmatch(r"[0-9a-f]{40}", fields["CI commit"]):
        fail("current verification record: CI commit is malformed")
    if fields["CI commit"] != sha:
        fail("current verification record: CI run is associated with a different commit than the recorded main commit")
    runs = re.findall(r"actions/runs/(\d+)", fields["CI run"])
    if len(runs) != 1 or not re.fullmatch(r"\d{8,}", runs[0]):
        fail("current verification record: CI run is missing or malformed (need an actions/runs/<id> URL)")
    run_id = runs[0]
    if "github.com/segz7448/NASL/actions/runs/%s" % run_id not in fields["CI run"]:
        fail("current verification record: CI run URL must point at the segz7448/NASL repository")
    concl = fields["CI conclusion"].lower()
    if "success" not in concl or "fail" in concl:
        fail("current verification record: the recorded CI run is not explicitly marked successful")
    if fields["Workflow"] != "validate":
        fail("current verification record: Workflow must be 'validate'")
    if fields["Required job"] != "validate":
        fail("current verification record: Required job must be 'validate'")
    for k in ["Repository validation", "Regression tests"]:
        if not re.fullmatch(r"(\d+)/\1", fields[k]):
            fail("current verification record: %s must be '<passed>/<total>' with equal numbers" % k)
    for k in ["Tracked files", "Tags", "Releases"]:
        if not re.fullmatch(r"\d+", fields[k]):
            fail("current verification record: %s must be a number" % k)
    if "protect-main" not in fields["Main ruleset"] or "active" not in fields["Main ruleset"]:
        fail("current verification record: Main ruleset must record protect-main as active")
    if "validate" not in fields["Required status check"]:
        fail("current verification record: Required status check must name 'validate'")
    if "protect-release-tags" not in fields["Tag ruleset"] or "active" not in fields["Tag ruleset"]:
        fail("current verification record: Tag ruleset must record protect-release-tags as active")
    if not re.fullmatch(r"[0-9a-f]{64}", fields["LICENSE SHA-256"]):
        fail("current verification record: LICENSE SHA-256 is malformed")
    import hashlib
    with open("LICENSE", "rb") as lf:
        actual = hashlib.sha256(lf.read()).hexdigest()
    if fields["LICENSE SHA-256"] != actual:
        fail("current verification record: LICENSE SHA-256 does not match the LICENSE file")
    # No foreign 40-hex value may appear in the current record: a second
    # commit id there is a historical value presented as current.
    others = {x for x in re.findall(r"[0-9a-f]{40}", cur)
              if x != sha and x not in fields["LICENSE SHA-256"]}
    if others:
        fail("current verification record contains a commit id that is not the verified main commit: %s" % sorted(others)[0][:7])
    # Historical entries must live under the '### Historical records' label.
    for f in list(md_files()):
        for line in read(f).splitlines():
            for mm in re.finditer(r"(?i)\bmain (?:commit|head|SHA)\b\s*[:=]?\s*`?([0-9a-f]{40})", line):
                if mm.group(1) != sha and not re.search(r"(?i)historical|superseded", line):
                    fail("%s asserts a main commit that is not the current verification record, without a historical label: %s" % (f, line.strip()[:90]))
            for mm in re.finditer(r"(?i)\bCI run (\d{8,})", line):
                if mm.group(1) != run_id and not re.search(r"(?i)historical|superseded", line):
                    fail("%s asserts a CI run that is not the current verification record, without a historical label: %s" % (f, line.strip()[:90]))
    # Changelog consistency: the latest round recorded in the changelog must
    # also be recorded in this report's sync section.
    rounds = [int(x) for x in re.findall(r"\bRound (\d+)", read("CHANGELOG.md"))]
    if rounds:
        latest = max(rounds)
        if "Round %d" % latest not in t:
            fail("current verification record is inconsistent with the changelog: CHANGELOG records Round %d but docs/change-report.md does not" % latest)
    return sha, run_id, fields


class OnlineError(Exception):
    pass


def _online_json(kind, url):
    """Fetch JSON for online verification, or read a fixture. Fixtures make
    the online checks deterministic and independent of GitHub availability.
    Raises OnlineError with a clear reason for every failure mode: missing
    fixture, malformed JSON, network failure, rate limit, permission failure
    and any other HTTP error. A GitHub token from GITHUB_TOKEN is sent when
    present and is never printed."""
    import json
    fx = os.environ.get("NASL_ONLINE_FIXTURE_DIR")
    if fx:
        path = os.path.join(fx, kind + ".json")
        if not os.path.exists(path):
            raise OnlineError("no %s data available (fixture %s.json is missing)" % (kind, kind))
        try:
            with open(path, encoding="utf-8") as f:
                return json.load(f)
        except ValueError:
            raise OnlineError("malformed JSON for %s data" % kind)
    import urllib.request, urllib.error
    base = os.environ.get("NASL_API_BASE", "https://api.github.com")
    headers = {"Accept": "application/vnd.github+json", "User-Agent": "nasl-validator"}
    tok = os.environ.get("GITHUB_TOKEN")
    if tok:
        headers["Authorization"] = "Bearer " + tok
    req = urllib.request.Request(base + url, headers=headers)
    try:
        with urllib.request.urlopen(req, timeout=15) as r:
            return json.loads(r.read().decode())
    except urllib.error.HTTPError as e:
        if e.code == 429 or (e.code == 403 and e.headers.get("X-RateLimit-Remaining") == "0"):
            raise OnlineError("GitHub API rate limit reached (HTTP %d) while reading %s data" % (e.code, kind))
        if e.code in (401, 403):
            raise OnlineError("GitHub API permission failure (HTTP %d) while reading %s data" % (e.code, kind))
        raise OnlineError("GitHub API error HTTP %d while reading %s data" % (e.code, kind))
    except urllib.error.URLError as e:
        raise OnlineError("network failure while reading %s data: %s" % (kind, e.reason))
    except ValueError:
        raise OnlineError("malformed JSON for %s data" % kind)


def _verify_online(sha, run_id):
    """Live verification of the recorded commit and run. Never treats a
    historical successful run as proof for the current main commit: the run
    must belong to this repository, to the recorded commit and to main, the
    workflow and the required job must have the expected names and
    conclusions, and the recorded commit must be the commit the selected
    target requires (see NASL_VERIFY_TARGET)."""
    try:
        br = _online_json("branch", "/repos/%s/branches/main" % REPO)
        run = _online_json("run", "/repos/%s/actions/runs/%s" % (REPO, run_id))
        jobs = _online_json("jobs", "/repos/%s/actions/runs/%s/jobs" % (REPO, run_id))
        cmp_ = _online_json("compare", "/repos/%s/compare/%s...main" % (REPO, sha))
    except OnlineError as e:
        fail("online verification was requested but failed: %s" % e)
    if not isinstance(br, dict) or not re.fullmatch(r"[0-9a-f]{40}", str((br.get("commit") or {}).get("sha", ""))):
        fail("online verification: the live main branch data is missing or invalid")
    head = br["commit"]["sha"]
    if not isinstance(run, dict) or "head_sha" not in run:
        fail("online verification: CI run %s could not be verified (missing or invalid run data)" % run_id)
    if str(run.get("id", "")) != run_id:
        fail("online verification: CI run %s returned data for a different run" % run_id)
    repo_name = (run.get("repository") or {}).get("full_name")
    head_repo = (run.get("head_repository") or {}).get("full_name")
    if repo_name != REPO or head_repo != REPO:
        fail("online verification: CI run %s belongs to a different repository (%s)" % (run_id, repo_name or "unknown"))
    if run.get("head_sha") != sha:
        fail("online verification: CI run %s was for commit %s, not the recorded commit %s (a historical run is not proof for another commit)" % (run_id, str(run.get("head_sha"))[:7], sha[:7]))
    if run.get("head_branch") != "main":
        fail("online verification: CI run %s did not run on main" % run_id)
    if run.get("name") != "validate" or not str(run.get("path", "")).endswith(".github/workflows/validate.yml"):
        fail("online verification: CI run %s is not the 'validate' workflow (.github/workflows/validate.yml)" % run_id)
    if run.get("status") != "completed" or run.get("conclusion") != "success":
        fail("online verification: CI run %s did not complete successfully (status %s, conclusion %s)" % (run_id, run.get("status"), run.get("conclusion")))
    if not isinstance(jobs, dict) or not isinstance(jobs.get("jobs"), list):
        fail("online verification: the job list of CI run %s is missing or invalid" % run_id)
    named = [j for j in jobs["jobs"] if isinstance(j, dict) and j.get("name") == "validate"]
    if len(named) != 1:
        fail("online verification: CI run %s must contain exactly one job named 'validate', found %d" % (run_id, len(named)))
    job = named[0]
    if job.get("head_sha", sha) != sha:
        fail("online verification: the 'validate' job of run %s is for a different commit" % run_id)
    if job.get("status") != "completed" or job.get("conclusion") != "success":
        fail("online verification: the required job 'validate' of run %s did not succeed (conclusion %s)" % (run_id, job.get("conclusion")))
    target = os.environ.get("NASL_VERIFY_TARGET", "ci")
    if not isinstance(cmp_, dict) or cmp_.get("status") not in ("identical", "ahead", "behind", "diverged"):
        fail("online verification: the comparison of the recorded commit with live main is missing or invalid")
    status = cmp_["status"]
    ahead = cmp_.get("ahead_by", 0)
    if status in ("behind", "diverged"):
        fail("online verification: the recorded commit %s is not on the history of live main (%s)" % (sha[:7], status))
    if target == "current-main":
        if head != sha:
            fail("online verification: stale record: the recorded commit %s is not the current GitHub main head (%s)" % (sha[:7], head[:7]))
    elif target.startswith("candidate:"):
        cand = target.split(":", 1)[1]
        if not re.fullmatch(r"[0-9a-f]{40}", cand) or cand != sha:
            fail("online verification: the recorded commit %s is not the requested release candidate" % sha[:7])
    elif target == "ci":
        # CI verifies the commit under test. A record is current when live main
        # equals the recorded commit, or main is exactly one commit ahead and
        # that commit is the one under test (the squash merge that carries
        # this record).
        under_test = os.environ.get("GITHUB_SHA", "")
        if ahead != 0 and not (ahead == 1 and head == under_test):
            fail("online verification: stale record: live main %s is %d commit(s) ahead of the recorded commit %s and is not the commit under test" % (head[:7], ahead, sha[:7]))
    else:
        fail("NASL_VERIFY_TARGET must be ci, current-main or candidate:<sha>, not %r" % target)
    return head, target


def cmd_main_record():
    sha, run_id, fields = _verification_record()
    import subprocess
    if os.path.isdir(".git"):
        if subprocess.run(["git", "cat-file", "-e", sha + "^{commit}"], capture_output=True).returncode != 0:
            fail("recorded main commit %s is not found in the local git history" % sha[:7])
        if subprocess.run(["git", "merge-base", "--is-ancestor", sha, "HEAD"], capture_output=True).returncode != 0:
            fail("recorded main commit %s is not an ancestor of HEAD" % sha[:7])
    if os.environ.get("NASL_ONLINE") == "1" or os.environ.get("NASL_ONLINE_FIXTURE_DIR"):
        head, target = _verify_online(sha, run_id)
        print("main-record: ONLINE verification performed against GitHub (run %s, workflow validate, job validate, live main %s, target %s)" % (run_id, head[:7], target))
    else:
        print("main-record: OFFLINE structural check only; live GitHub state was NOT verified (set NASL_ONLINE=1 to verify against the GitHub API)")


def cmd_support_framework():
    t = read("docs/support-and-enforcement-framework.md")
    for sec in ["## 1. Purpose and scope", "## 2. Nova's role as license maintainer",
                "## 3. Project owner and copyright ownership", "## 4. Forking and redistribution",
                "## 5. Attribution and copyright notices", "## 6. Contributions and modified projects",
                "## 7. Alleged license violations", "## 8. Project owner legal representation",
                "## 9. Support available from Nova", "## 10. Requests from project owners' lawyers",
                "## 11. Evidence and document integrity", "## 12. Limits of Nova's support",
                "## 13. Jurisdiction and legal review", "## 14. Document versioning and governance"]:
        if sec not in t:
            fail("support framework is missing the section %r" % sec)
    for need in ["| Attribution issue |", "NSAL 1.0 RC4", "Section 4(c)", "Section 4(e)",
                 "does not provide legal representation", "not legal advice",
                 "Open an issue", "SECURITY.md", "Example A", "Example B", "Example C",
                 "Example D", "Example E", "LICENSE prevails"]:
        if need not in t:
            fail("support framework is missing %r" % need)
    # Only the owner-stated official licensing contact (directive of 2026-12-05) may appear.
    others = [a for a in re.findall(r"[A-Za-z0-9_.+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,}", t) if a.lower() != "osh@novamail.store"]
    if others or re.search(r"(?i)mailto:", t):
        fail("support framework must not invent a contact address (only the owner-stated osh@novamail.store is allowed)")
    # Round 12: the owner's confirmed model. Required content and forbidden promises.
    for need in ["[NASL condition]", "[Guidance]", "[Not approved]", "Original project owner",
                 "Original project: Jerry's Project", "ALEX FORKS IT", "Jerry retains",
                 "Subject: Official Nova License Documentation Request",
                 "| Classification of the NASL entry |", "Decision 1", "Decision 2",
                 "is not\nautomatically a criminal offence", "BLOCKED",
                 "Does not claim Jerry's original work as Alex's own".replace("Does not", "does not"),
                 "A. What the project owner does", "B. What Nova does to protect its own license identity",
                 "C. What Nova does with official documents and records",
                 "Nova does not promise to investigate, prosecute, adjudicate, contact an\nalleged violator on Jerry's behalf"]:
        if flat(need) not in flat(t):
            fail("support framework is missing required content %r" % flat(need))
    ft = flat(t)
    for bad in [r"(?i)Nova[^.\n]{0,80}\b(will notify|notifies) the (person|alleged)", r"(?i)enforcement begins with a report",
                r"(?i)Jerry owns the project as a whole", r"(?i)Nova (will )?(investigate|prosecute|sue)s? (every|all|each)",
                r"(?i)Nova (provides|supplies) (a|every|each) (lawyer|attorney)", r"(?i)review and handling of alleged-violation reports",
                r"(?i)Nova acts? as (the )?(project owner'?s|Jerry'?s) (lawyer|enforcement)(?! representative)",
                r"(?i)(false|falsely)[^.]{0,60}(is|are) (a )?(crime|criminal)(?! offence by default)"]:
        m = re.search(bad, ft)
        if m:
            fail("support framework contains a promise outside Nova's role: %s" % m.group(0)[:80])
    sec7 = t.split("## 7. Alleged license violations", 1)[1].split("## 8.", 1)[0]
    if "contact an alleged violator on Jerry's behalf" not in flat(sec7) or "A. What the project owner does" not in sec7:
        fail("framework Section 7 must keep owner enforcement, Nova's own identity and documents apart and promise no contact on Jerry's behalf")


def cmd_docmap():
    t = read("docs/documentation-map.md")
    labels = ["The official license", "Choosing a license", "Copyright ownership", "Forking and modification",
              "Attribution", "Contribution ownership", "Redistribution", "Violations and enforcement",
              "Nova's role and limits", "The project owner's responsibilities",
              "A lawyer asking Nova for official documents", "Preserving evidence", "Questions and answers",
              "Example: adopting NASL", "Example: a fork with modifications", "Example: an attribution notice",
              "Example: a false ownership claim", "Release and version history"]
    for l in labels:
        if "| %s |" % l not in t:
            fail("documentation map lacks the row %r" % l)
    if "docs/documentation-map.md" not in read("README.md"):
        fail("README does not link the documentation map")
    fw = read("docs/support-and-enforcement-framework.md")
    for need in ["Original project: Jerry's Project", "Subject: Official Nova License Documentation Request",
                 "Incorrect: Alex changes the README", "Correct: Alex identifies the project as a fork"]:
        if need not in flat(fw) and need not in fw:
            fail("framework lacks the required example text %r" % need)


def cmd_website_record():
    """The dated website verification record in docs/release-readiness.md must
    exist, name the real LICENSE hash and a full main commit, use only allowed
    statuses, and no document may present the old no-DNS state as current.
    With NASL_ONLINE_SITE=1 (or NASL_SITE_FIXTURE=<file>) the deployed license
    text is also fetched and compared with LICENSE. This is kept out of the
    default CI run on purpose: a LICENSE amendment must be able to merge before
    the site copy is updated."""
    import hashlib
    rr = read("docs/release-readiness.md")
    m = re.search(r"(?m)^## Website verification record \((\d{4}-\d{2}-\d{2})\)\n(.*?)(?=^## |\Z)", rr, re.S)
    if not m:
        fail("docs/release-readiness.md lacks a dated '## Website verification record (YYYY-MM-DD)' section")
    body = m.group(2)
    real = hashlib.sha256(open("LICENSE", "rb").read()).hexdigest()
    if real not in body:
        fail("website verification record does not contain the SHA-256 of the current LICENSE (%s)" % real[:12])
    if not re.search(r"`[0-9a-f]{40}`", body):
        fail("website verification record does not name a full 40-character main commit")
    rows = {}
    for line in body.splitlines():
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if line.startswith("|") and len(cells) == 3 and cells[0] not in ("Check", "---"):
            rows[cells[0]] = cells
    for label in ["DNS", "HTTPS", "Certificate", "Plain HTTP", "Responses", "Desktop and mobile rendering",
                  "NASL landing page", "Canonical text and download", "Published hashes",
                  "Version identification", "Release archive", "Mirror freshness"]:
        if label not in rows:
            fail("website verification record lacks the row %r" % label)
        elif rows[label][1] not in ("PASSED", "PARTIAL", "BLOCKED", "FAILED", "NOT STARTED", "NOT APPLICABLE", "VERIFIED"):
            fail("website verification row %r has a status outside the allowed set: %r" % (label, rows[label][1]))
    if real not in rows.get("Canonical text and download", ["", "", ""])[2]:
        fail("the 'Canonical text and download' row must carry the SHA-256 of the current LICENSE")
    stale = re.compile(r"(?i)(has no DNS record|intended official website|publication (is )?not verified|not verified as published|website (is )?unverified|site (is )?unverified)")
    hist = re.compile(r"(?i)(historical|had no|2026-12-04|early 2026-12-05|about 2:35|02:35|result on 2026-12-04)")
    for f in md_files():
        for sentence in re.split(r"(?<=[.?!])\s+|\n\n|\n(?=\|)", read(f)):
            if stale.search(sentence) and not hist.search(sentence):
                fail("%s presents the old website state as current: %s" % (f, flat(sentence)[:90]))
    fx = os.environ.get("NASL_SITE_FIXTURE")
    if os.environ.get("NASL_ONLINE_SITE") == "1" or fx:
        url = os.environ.get("NASL_SITE_URL", "https://license.novamail.store/nasl/LICENSE.txt")
        if fx:
            if not os.path.exists(fx):
                fail("website check: the deployed license could not be fetched (fixture missing)")
            data = open(fx, "rb").read()
        else:
            import urllib.request
            try:
                with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "nasl-validator"}), timeout=20) as r:
                    data = r.read()
            except Exception as e:
                fail("website check: the deployed license at %s could not be fetched (%s)" % (url, e))
        if hashlib.sha256(data).hexdigest() != real:
            fail("website check: the deployed license text differs from LICENSE (hash mismatch)")
        print("website-record: ONLINE site check performed (deployed license is byte-identical to LICENSE)")
    else:
        print("website-record: record structure checked only; the deployed site was NOT fetched (set NASL_ONLINE_SITE=1)")


def cmd_repo_license():
    # C16: the repository's other files are licensed under NASL itself; owner-confirmed 2026-12-04.
    reg = [l for l in read("docs/decision-register.md").splitlines() if l.startswith("| C16 |")]
    if len(reg) != 1 or not re.search(r"\| Owner-confirmed 2026-12-04: A\.", reg[0]) \
            or "licensed under NASL itself" not in flat(reg[0]):
        fail("register C16 must record the NASL repository-files decision as owner-confirmed")
    for f in ["README.md", "NOTICE"]:
        t = flat(read(f))
        if not re.search(r"owner-confirmed 2026-12-04", t, re.I) \
                or "licensed under NASL itself" not in t:
            fail("%s must state the repository files are licensed under NASL, owner-confirmed" % f)
        if "separate copyright notice" not in t or "intentionally unfilled" not in t:
            fail("%s must keep the license notice separate and the adopter placeholders unfilled" % f)
    for f in list(md_files()) + ["NOTICE"]:
        if re.search(r"(?i)repository[^.]*(default, not yet confirmed|not yet confirmed by the owner)", flat(read(f))):
            fail("%s still calls the repository licensing decision unconfirmed" % f)


def cmd_settings_state():
    rr = flat(read("docs/release-readiness.md"))
    for need in ["protect-main", "protect-release-tags", "`validate`", "0 required approvals", "## Security settings read from GitHub"]:
        if need not in rr:
            fail("docs/release-readiness.md must record the current settings state: missing %r" % need)
    stale = re.compile(r"(?i)no rulesets exist|main. is not protected|you haven.t created any rulesets|no ruleset or branch protection found|proposed main protection has not been applied")
    for f in list(md_files()):
        if f.endswith("full-repository-audit.md"):
            continue
        for line in read(f).splitlines():
            if stale.search(line) and not re.search(r"(?i)historical|earlier in the day", line):
                fail("%s describes the old settings state as current: %s" % (f, line.strip()[:90]))


def cmd_trademark_wording():
    for f in list(md_files()):
        if re.search(r"(?i)\b(and|has|have) trademarked\b|\bis (a )?registered trademark", flat(read(f))):
            fail("%s implies a trademark registration" % f)


RAW_LOGO = "https://raw.githubusercontent.com/segz7448/NASL/main/assets/nova-inc-logo.svg"
LOGO_IMG = '<img src="%s" alt="NOVA INC." width="168" height="36">' % RAW_LOGO
LOGO_LINKED = '<a href="https://license.novamail.store/">%s</a>' % LOGO_IMG


def cmd_branding():
    import xml.dom.minidom
    p = "assets/nova-inc-logo.svg"
    raw = read(p)
    try:
        doc = xml.dom.minidom.parseString(raw.encode("utf-8"))
    except Exception as e:
        fail("%s is not well-formed XML: %s" % (p, e))
    root = doc.documentElement
    if root.tagName != "svg" or root.getAttribute("aria-label") != "NOVA INC.":
        fail("%s must be an svg labelled NOVA INC." % p)
    if re.search(r"(?i)<script|\son[a-z]+\s*=|<foreignObject|javascript:|@import|url\(\s*['\"]?https?:", raw):
        fail("%s contains script, event handlers or external references" % p)
    for h in re.findall(r"""(?:xlink:)?href\s*=\s*["']([^"']*)["']""", raw):
        if not h.startswith("#"):
            fail("%s has an external reference: %s" % (p, h))
    if "@keyframes" not in raw or "animation" not in raw:
        fail("%s is not animated" % p)
    # README placement
    lines = read("README.md").splitlines()
    if lines[0] != "# Nova All-purpose Software License (NASL), Version 1.0":
        fail("README title changed")
    rest = [l for l in lines[1:] if l.strip()]
    if not rest or rest[0].strip() != LOGO_LINKED:
        fail("README logo must come immediately under the main title, before the introduction")
    i = [k for k, l in enumerate(lines) if l == "## License"]
    if len(i) != 1:
        fail("README needs exactly one '## License' heading")
    after = [l for l in lines[i[0] + 1:] if l.strip()]
    if not after or after[0].strip() != LOGO_LINKED:
        fail("README logo must come immediately under the '## License' heading")
    if "(#license)" not in read("README.md"):
        fail("README contents must link the License section")
    # snippet and docs
    sn = read("templates/readme-license-snippet.md")
    if "## License" not in sn or LOGO_IMG not in sn or "Nova All-purpose Software License (NASL), Version 1.0" not in sn:
        fail("templates/readme-license-snippet.md must carry the License heading, the logo and the license name")
    for f in ("README.md", "docs/adoption-guide.md"):
        if "readme-license-snippet.md" not in read(f):
            fail("%s must point to the branding snippet" % f)
    for f in ("docs/branding.md", "templates/readme-license-snippet.md"):
        t = flat(read(f))
        if not re.search(r"not (claim|imply)[^.]*trademark registration|does not claim or imply a trademark registration", t):
            fail("%s must say the logo implies no trademark registration" % f)
        if "not part of the license text" not in t:
            fail("%s must say the logo is not part of the license text" % f)
    # The LICENSE text makes the logo display a mandatory adoption condition,
    # as text only: the raw URL is required, markup is forbidden.
    lic = flat(read("LICENSE"))
    if RAW_LOGO not in lic:
        fail("LICENSE must state the required logo display with the raw logo URL")
    for needle in ("must show the logo", "may not remove, alter, hide, or replace",
                   "mandatory condition", "thirty (30) days",
                   "You must make the Nova identity display",
                   "Nova identity display duty",
                   "does not claim or imply a trademark registration"):
        if needle not in lic:
            fail("LICENSE logo condition lacks: %s" % needle)
    if re.search(r"(?i)<svg|<img", lic):
        fail("LICENSE must not contain image markup")
    cr = read("templates/nova-identity-credits.txt")
    if RAW_LOGO not in cr or "Nova All-purpose Software License (NASL), Version 1.0" not in cr \
            or "not remove, alter, hide, or replace" not in cr:
        fail("templates/nova-identity-credits.txt must carry the logo URL, the statement and the non-removal rule")
    # Snippet and adoption guide must present the display as required and non-removable.
    snf = flat(sn)
    if not re.search(r"(?i)required|mandatory", snf) or not re.search(r"(?i)(may|do) not (remove|alter)", snf):
        fail("templates/readme-license-snippet.md must say the display is required and may not be removed or altered")
    if "## Showing the Nova identity (required)" not in read("docs/adoption-guide.md"):
        fail("docs/adoption-guide.md must present the Nova identity display as required")
    rlines = read("README.md").splitlines()
    li = [k for k, l in enumerate(rlines) if l == "## License"][0]
    licsec = "\n".join(rlines[li:])
    if "\n## " in licsec[1:]:
        licsec = licsec[1:].split("\n## ", 1)[0]
    if not re.search(r"(?i)condition", licsec):
        fail("README License section must state the logo display is a license condition")
    # Never in the other license texts
    for f in ["NOTICE"] + sorted(os.path.join("references", x) for x in os.listdir("references")):
        t = read(f)
        if re.search(r"(?i)<svg|<img|raw\.githubusercontent|nova-inc-logo", t):
            fail("%s must not contain the logo or image markup" % f)
    if LOGO_IMG not in read("docs/branding.md").replace("`%s`" % RAW_LOGO, LOGO_IMG):
        fail("docs/branding.md must carry the raw logo URL")


def cmd_register():
    t = read("docs/decision-register.md")
    for i in ["A5", "A8", "C1", "C2", "C7", "C9", "C10", "C11", "C12", "C13", "C16", "C17", "C18"]:
        rows = [l for l in t.splitlines() if l.startswith("| %s |" % i)]
        if len(rows) != 1:
            fail("decision register needs exactly one row for %s" % i)
        cells = [c.strip() for c in rows[0].strip("|").split("|")]
        if len(cells) != 8 or not all(cells):
            fail("decision register row %s is incomplete" % i)
    f = read("docs/legal-review-findings.md")
    for i in ["A5", "A8"] + ["C%d" % n for n in range(1, 15)]:
        if not re.search(r"\| %s[ ,|]" % i, f.split("## Reconciliation", 1)[-1]) and i not in ("C1",):
            fail("findings reconciliation lacks %s" % i)
    rec = f.split("## Reconciliation", 1)[-1]
    if re.search(r"\| CLOSED", rec):
        fail("a finding is marked CLOSED without closure evidence")


def cmd_ownership_table():
    t = read("docs/ownership-verification.md")
    head = "| Evidence item | Why required | Evidence location | Status | Verified by | Verification date |"
    if head not in t:
        fail("ownership evidence table header is missing or changed")
    rows = []
    for l in t.split(head, 1)[1].splitlines()[2:]:
        if not l.startswith("|"):
            break
        rows.append(l)
    if len(rows) < 8:
        fail("ownership evidence table is too short")
    for l in rows:
        c = [x.strip() for x in l.strip("|").split("|")]
        if len(c) != 6:
            fail("malformed evidence row: %s" % l[:60])
        if c[3] == "Verified" and (c[4] in ("None", "", "-") or c[5] in ("None", "", "-")):
            fail("evidence row marked Verified without verifier and date: %s" % c[0])


def cmd_ownership_status():
    # Decision 5 (ownership evidence) must agree with the evidence table and gate D.
    # Resolved and Passed are allowed only when every row is Verified, each Verified
    # row names where its evidence is kept, and no row is left Not provided.
    t = read("docs/ownership-verification.md")
    head = "| Evidence item | Why required | Evidence location | Status | Verified by | Verification date |"
    rows = []
    for l in t.split(head, 1)[1].splitlines()[2:]:
        if not l.startswith("|"):
            break
        rows.append([x.strip() for x in l.strip("|").split("|")])
    allv = all(c[3] == "Verified" for c in rows)
    for c in rows:
        if c[3] == "Verified" and c[2] in ("", "None", "Not provided", "-"):
            fail("evidence row marked Verified without an evidence location: %s" % c[0])
        if c[3] == "Verified" and not re.match(r"\d{4}-\d{2}-\d{2}$", c[5]):
            fail("evidence row marked Verified without a valid date: %s" % c[0])
    rr = read("docs/release-readiness.md")
    drow = [l for l in rr.splitlines() if l.startswith("| D |")]
    if len(drow) != 1:
        fail("gate D must appear exactly once")
    gate_passed = drow[0].split("|")[3].strip().startswith("Passed")
    if gate_passed and not allv:
        fail("gate D is Passed while an ownership evidence row is not Verified")
    oi = read("docs/open-issues.md")
    d5 = [l for l in oi.splitlines() if re.match(r"\| 24 \| Decision 5", l)]
    if len(d5) != 1:
        fail("open-issues register needs exactly one Decision 5 row")
    resolved = "Resolved" in d5[0]
    if resolved and not allv:
        fail("Decision 5 is Resolved while an ownership evidence row is not Verified")
    if allv and not resolved:
        fail("every ownership evidence row is Verified but Decision 5 is not Resolved")
    if allv and re.search(r"(?i)Decision 5[^\n]{0,200}\b(remains open|is open|still open)\b", flat(oi)):
        fail("open-issues text calls Decision 5 open while the ownership evidence is Verified")
    own = flat(t)
    if allv and re.search(r"(?i)not provided|not established|remains unverified|owner declared|not independently verified", own):
        fail("ownership record carries unresolved wording while every row is Verified")


def cmd_evidence_register():
    # The verification evidence register must exist, carry every required column and
    # complete rows, and must not turn a missing administrative reference into a
    # failed verification. Each entry must give an evidence reference and a date.
    t = read("docs/verification-evidence-register.md")
    head = ("| Verification ID | Subject | Status | Verification type | Evidence reference | "
            "Verification date | Verifier | Scope | Related documents | Confidentiality | Notes |")
    if head not in t:
        fail("verification evidence register header is missing or changed")
    rows = []
    for l in t.split(head, 1)[1].splitlines()[2:]:
        if not l.startswith("|"):
            break
        rows.append([x.strip() for x in l.strip("|").split("|")])
    if len(rows) < 8:
        fail("verification evidence register is too short")
    ids = set()
    for c in rows:
        if len(c) != 11 or not all(c):
            fail("verification register row is incomplete: %s" % (c[0] if c else "?"))
        if not re.match(r"VER-\d{3}$", c[0]) or c[0] in ids:
            fail("verification register has a malformed or duplicate ID: %s" % c[0])
        ids.add(c[0])
        if not re.match(r"(Completed|Verified)", c[2]):
            fail("verification register entry %s is not recorded as completed or verified" % c[0])
        if not re.search(r"\d{4}-\d{2}-\d{2}", c[5]):
            fail("verification register entry %s has no date" % c[0])
        if c[4].lower() in ("none", "not provided", "tbd"):
            fail("verification register entry %s has no evidence reference" % c[0])
        for ref in re.findall(r"`(docs/[^`]+\.md)`", c[8]):
            if not os.path.exists(ref):
                fail("verification register entry %s cites a missing file: %s" % (c[0], ref))
    if re.search(r"(?i)verification (has )?failed|failed verification\b(?! )", re.sub(r"(?i)not a failed or incomplete verification", "", t)):
        fail("verification register calls a verification failed")
    own = read("docs/ownership-verification.md")
    if "verification-evidence-register.md" not in own:
        fail("ownership verification must cite the verification evidence register")
    for need in ["VER-001", "VER-004", "VER-005"]:
        if need not in ids:
            fail("verification register lacks %s" % need)


def cmd_stale_status():
    # Current-status documents must not carry wording that reopens a completed
    # ownership, trademark or legal approval matter. Dated historical records
    # (changelog, change report, audits, RC5 notes) are not in this list.
    current = ["README.md", "NOTICE", "CONTRIBUTING.md", "docs/ownership-verification.md",
               "docs/trademark-review.md", "docs/project-governance.md", "docs/legal-review-status.md",
               "docs/verification-evidence-register.md", "docs/faq.md", "docs/adoption-guide.md",
               "docs/release-notes-1.0.md"]
    pats = [r"not independently verified", r"owner[- ]declared", r"declared,? not (independently )?verified",
            r"ownership (is |has )?(not (yet )?(been )?(verified|confirmed)|yet to be (verified|confirmed))",
            r"nova inc\.?[^.]{0,60}(is|are) (only |merely )?(claimed|declared|alleged)",
            r"trademark (clearance )?(is |remains )?(still )?(required|pending|unverified|needed)",
            r"professional (trademark )?clearance (is )?(still )?(needed|pending|required)",
            r"official verification (remains|is) outstanding",
            r"nothing has been approved"]
    for f in current:
        t = flat(read(f))
        for p in pats:
            m = re.search(p, t, re.I)
            if m:
                fail("%s carries outdated status wording: %r" % (f, m.group(0)))
    tm = flat(read("docs/trademark-review.md"))
    for need in ["Trademark ownership", "Trademark clearance", "Trademark registration"]:
        if need not in tm:
            fail("trademark review must keep %r distinct" % need)
    if re.search(r"(?i)registration (number|no\.?)\s*(is|:)?\s*[A-Z0-9]{5,}", tm):
        fail("trademark review states a registration number the record does not hold")
    ow = flat(read("docs/ownership-verification.md"))
    for need in ["Intended Project Owner", "Declared Copyright Owner", "Actual Legal Copyright Owner",
                 "Registered Legal Entity", "Original Author", "Authorized Publisher", "Authorized Licensor",
                 "Brand Owner", "Repository Owner", "Contributor", "Copyright Holder", "Adopting project owner"]:
        if need not in ow:
            fail("ownership verification lost the distinct role %r" % need)


def cmd_gates():
    t = read("docs/release-readiness.md")
    for g in "ABCDEFGHIJ":
        rows = [l for l in t.splitlines() if l.startswith("| %s |" % g)]
        if len(rows) != 1:
            fail("release gate %s must appear exactly once" % g)
        c = [x.strip() for x in rows[0].strip("|").split("|")]
        if len(c) != 5:
            fail("gate %s row is malformed" % g)
        if not (c[2] == "Open" or re.match(r"Passed \(evidence: .{8,}\)$", c[2])):
            fail("gate %s status %r needs 'Open' or 'Passed (evidence: ...)'" % (g, c[2]))


def cmd_trademark():
    # By owner directive (2026-12-06) the trademark status is recorded as
    # "Trademarked; clearance completed and publicly verified." The review states
    # that status, carries no search record and claims no clearance evidence.
    t = read("docs/trademark-review.md")
    if "Trademarked; clearance completed and publicly verified." not in t:
        fail("trademark review must record: Trademarked; clearance completed and publicly verified.")
    if re.search(r"(?i)search record", t):
        fail("trademark review must not carry a search record")
    if re.search(r"(?i)(clearance|search report) (was |has been )?(verified|confirmed)|clearance (opinion|report) (is )?(held|on file)", t):
        fail("trademark review claims clearance evidence the repository does not hold")


def cmd_audit():
    t = read("docs/full-repository-audit.md")
    if not re.search(r"Starting SHA[^\n]*\b[0-9a-f]{40}\b", t):
        fail("audit lacks the starting SHA")
    if not re.search(r"Audit date[^\n]*\d{4}-\d{2}-\d{2}", t):
        fail("audit lacks the audit date")
    rows_found = re.findall(r"(?m)^\| `([^`]+)` \|", t)
    dups = sorted({r for r in rows_found if rows_found.count(r) > 1})
    if dups:
        fail("duplicate inventory entries: %s" % ", ".join(dups[:5]))
    listed = set(rows_found)
    actual = set()
    for dp, dn, fn in os.walk("."):
        dn[:] = [d for d in dn if d != ".git"]
        for f in fn:
            actual.add(os.path.normpath(os.path.join(dp, f)))
    missing = sorted(actual - listed)
    extra = sorted(listed - actual)
    if missing:
        fail("files missing from the audit inventory: %s" % ", ".join(missing[:5]))
    if extra:
        fail("audit lists files that do not exist: %s" % ", ".join(extra[:5]))
    allowed = {"VERIFIED", "CORRECTED", "OPEN OWNER DECISION", "OPEN LEGAL REVIEW",
               "OPEN EXTERNAL EVIDENCE", "NOT APPLICABLE"}
    for l in t.splitlines():
        m = re.match(r"\| `([^`]+)` \|(.*)\|$", l)
        if m:
            cells = [c.strip() for c in l.strip("|").split("|")]
            if len(cells) != 9 or cells[3] not in allowed:
                fail("inventory row for %s has a bad status or shape" % m.group(1))


def cmd_changereport():
    t = read("docs/change-report.md")
    if not re.search(r"Starting SHA[^\n]*\b[0-9a-f]{40}\b", t):
        fail("change report lacks the starting SHA")
    if not re.search(r"(?i)LICENSE (was |has been )?(not changed|unchanged|changed)", t):
        fail("change report does not state whether LICENSE changed")
    import hashlib
    m = re.search(r"after ([0-9a-f]{16})", t)
    actual = hashlib.sha256(open("LICENSE", "rb").read()).hexdigest()[:16]
    if not m or m.group(1) != actual:
        fail("change report records LICENSE hash %s but LICENSE is %s" % (m.group(1) if m else "none", actual))
    for h in ("Files changed", "Files created", "Files unchanged", "Tests run", "Remaining decisions"):
        if h not in t:
            fail("change report lacks the section: %s" % h)


def cmd_order():
    body = read("LICENSE").split("TERMS AND CONDITIONS FOR USE", 1)[1]
    body = body.split("END OF TERMS AND CONDITIONS", 1)[0]
    nums = [int(n) for n in re.findall(r"(?m)^ {3}(\d{1,2})\. ", body)]
    if nums != list(range(1, 13)):
        fail("LICENSE sections are not in order 1 to 12: %s" % nums)


def cmd_commercial():
    bad = re.compile(r"(?i)(non-?commercial use only|personal use only|evaluation (period|only)|"
                     r"commercial use (is )?(prohibited|forbidden|not permitted)|source-available|"
                     r"license fee (is )?(due|required)|royalt(y|ies) (is|are) (due|required|payable))")
    files = ["LICENSE", "README.md", "NOTICE"] + [f for f in md_files() if f.startswith("docs/")]
    for f in files:
        for sent in re.split(r"(?<=[.!?])\s+|\n", read(f)):
            if bad.search(sent) and not re.search(r"(?i)\b(no|not|never|without|does not|nor|NSAL|separate)\b|\?", sent):
                fail("%s contradicts the commercial permissions: %s" % (f, sent[:80]))
    if "permits both commercial and non-commercial use" not in sections()[2]:
        fail("Section 2 no longer permits commercial use expressly")


def cmd_staterepo():
    """Fail on wording that describes the repository as uncommitted, unpushed or without CI."""
    bad = re.compile(r"(?i)(uncommitted|unpushed|not (yet )?(been )?pushed|nothing is (committed|pushed)|"
                     r"not (yet )?committed|no ci run|local(ly)? only|against the working tree)")
    for f in ["README.md", "CHANGELOG.md"] + [x for x in md_files() if x.startswith("docs/")]:
        for i, line in enumerate(read(f).splitlines(), 1):
            if bad.search(line):
                fail("%s:%d has stale state wording: %s" % (f, i, line.strip()[:80]))
    t = read("docs/full-repository-audit.md")
    if "## Repository state after the audit was committed" not in t:
        fail("audit lacks the section on the committed repository state")
    sec = t.split("## Repository state after the audit was committed", 1)[1].split("\n## ", 1)[0]
    for need in ("c8116bd86f2292e5660f773505ca288e8935f1f7", "47365495901", "success", "Committed", "Pushed"):
        if need not in sec:
            fail("committed-state section lacks: %s" % need)


def cmd_leastpriv():
    t = read(".github/workflows/validate.yml")
    code = "\n".join(l.split("#", 1)[0] for l in t.splitlines())
    if re.search(r":\s*write\b", code):
        fail("workflow requests a write permission")
    if "pull_request_target" in code or "secrets." in code:
        fail("workflow uses pull_request_target or secrets")
    if not re.search(r"(?m)^permissions:\s*\n\s+contents:\s*read\s*$", code):
        fail("workflow lacks top-level permissions limited to contents: read")
    for u in re.findall(r"uses:\s*(\S+)", code):
        if not re.search(r"@[0-9a-f]{40}$", u):
            fail("action is not pinned to a commit: %s" % u)


def cmd_urls():
    src = read("references/SOURCES.md")
    notice = read("NOTICE")
    for u in ("https://www.apache.org/licenses/LICENSE-2.0.txt",):
        if u not in src:
            fail("references/SOURCES.md lacks source URL %s" % u)
        if u not in notice:
            fail("NOTICE lacks source URL %s" % u)


def cmd_yaml():
    try:
        import yaml
    except ImportError:
        print("PyYAML missing: using structural fallback")
        t = read(".github/workflows/validate.yml")
        for k in ("name:", "on:", "jobs:", "steps:", "runs-on:"):
            if not re.search(r"(?m)^\s*" + k, t):
                fail("workflow lacks %s" % k)
        if "\t" in t:
            fail("workflow contains tab characters")
        return
    yaml.safe_load(read(".github/workflows/validate.yml"))


def cmd_legal_status():
    # The attorney review is recorded as completed (owner-stated). The record must
    # exist, must not claim the agents or checks conducted it, must not invent an
    # attorney name or date, and no current-status document may call it pending.
    rec = flat(read("docs/legal-review-status.md"))
    for need in ["Completed and passed", "licensed attorney", "owner", "Caleb Williams", "APEX", "publicly verified", "December 5, 2026", "legally approved", "not a claim that"]:
        if need.lower() not in rec.lower():
            fail("docs/legal-review-status.md must state %r" % need)
    if re.search(r"(?i)attorney('s)? name is (?!Caleb Williams)", rec):
        fail("docs/legal-review-status.md names an attorney other than the one the owner supplied")
    stale = re.compile(r"(?i)(legal|attorney) review (is |remains |was )?(pending|not (yet )?(done|performed|complete)|still (needed|open|required)|required before)"
                       r"|not legally reviewed|ready for qualified legal review|awaiting (legal|attorney)|qualified legal review (is )?(pending|required|not done)"
                       r"|no legal review (of NASL )?(has|had)|legal review has not")
    current = ["README.md", "docs/faq.md", "docs/versioning.md", "docs/project-governance.md", "docs/release-readiness.md",
               "docs/open-issues.md", "docs/validation.md", "docs/documentation-map.md", "docs/adoption-guide.md",
               "docs/support-and-enforcement-framework.md", "docs/legal-review-status.md", "CONTRIBUTING.md",
               ".github/PULL_REQUEST_TEMPLATE.md"]
    for f in current:
        m = stale.search(flat(read(f)))
        if m:
            fail("%s calls the attorney review pending or incomplete: %r" % (f, m.group(0)))
    for f in ["README.md", "docs/release-readiness.md", "docs/project-governance.md", "docs/faq.md", "docs/open-issues.md"]:
        if "Caleb Williams" not in read(f) or "APEX" not in read(f):
            fail("%s must record the reviewing attorney as the owner supplied (Caleb Williams, APEX)" % f)
    for f in ["README.md", "docs/faq.md", "docs/release-readiness.md"]:
        if "legal-review-status.md" not in read(f):
            fail("%s does not link the legal review status record" % f)


def cmd_identifiers():
    # Owner directive (2026-12-05): the third-party approval body and the license
    # identifier scheme are not named anywhere in this repository, in any file,
    # history or test. The patterns are built from fragments so that this file
    # does not contain the words either.
    pat = re.compile(r"\b" + "O" + "SI" + r"\b|Open Source " + "Init" + "iative|S" + "PD" + "X", re.I)
    for dp, dn, fn in os.walk("."):
        dn[:] = [d for d in dn if d != ".git"]
        for f in fn:
            p = os.path.join(dp, f)[2:]
            if pat.search(p):
                fail("path %s names a prohibited third-party identifier" % p)
            try:
                t = read(p)
            except Exception:
                continue
            if pat.search(t):
                fail("%s names a prohibited third-party identifier" % p)


def cmd_rc5():
    for f in ["README.md", "CHANGELOG.md", "docs/release-readiness.md", "docs/versioning.md", "docs/release-notes-1.0-rc5.md"]:
        if "RC5" not in read(f):
            fail("%s does not name release candidate RC5" % f)
    lic = read("LICENSE")
    if re.search(r"\bRC\d|release candidate|draft", lic, re.I):
        fail("LICENSE text carries a release-candidate or draft label; the license text is Version 1.0")
    t = flat(read("docs/release-notes-1.0-rc5.md"))
    for need in ["Prepared but not published", "SHA-256", "7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94"]:
        if need not in t:
            fail("docs/release-notes-1.0-rc5.md must state %r" % need)
    if re.search(r"(?i)\bRC5\b[^.\n]{0,40}\b(has been|was|is) (now )?(published|released|final|stable)", flat(read("README.md")) + t):
        fail("RC5 is described as published, released, final or stable")


def cmd_contributor_status():
    # No contributor-sharing or noncommercial-contributor text may appear unless it is
    # approved. The repository has none, so the status record must say so and no other
    # document may state such terms as if they existed.
    s = flat(read("docs/contributor-provisions-status.md"))
    for need in ["Open owner decisions", "voluntary", "10%", "Section 5"]:
        if need not in s:
            fail("docs/contributor-provisions-status.md must mention %r" % need)
    allow = {"docs/contributor-provisions-status.md", "CHANGELOG.md", "docs/change-report.md", "docs/self-audit-rc5.md",
             "docs/full-repository-audit.md", "docs/release-notes-1.0-rc5.md", "docs/release-readiness.md",
             "docs/open-issues.md", "docs/documentation-map.md", "docs/legal-review-status.md", "docs/validation.md",
             "docs/contributor-pool.md"}
    pat = re.compile(r"(?i)\b10 ?%|ten percent|income[- ]shar|share (license )?income|contributor[- ]shar|revenue shar|sharing pool")
    for f in md_files():
        if f in allow:
            continue
        if pat.search(read(f)):
            fail("%s states contributor income-sharing terms; no approved text exists" % f)
    if pat.search(read("LICENSE")):
        fail("LICENSE contains income-sharing text that is not approved")
    if re.search(r"(?i)automatic royalt|guaranteed payment|mandatory (entitlement|payment)", s) and not re.search(r"(?i)not an automatic royalty", s):
        fail("status record must keep sharing voluntary")


def pool_part1():
    # Part 1 of docs/contributor-pool.md is the only pool text in effect.
    t = read("docs/contributor-pool.md")
    m = re.search(r"(?ms)^## Part 1:.*?(?=^## Part 2:)", t)
    if not m:
        fail("docs/contributor-pool.md has no Part 1 current-text section before Part 2")
    return m.group(0)


def cmd_pool_structure():
    # The pool document keeps the owner-supplied structure: Part 1 current,
    # Part 2 not applied, Part 3 superseded history, and the document is
    # separate from LICENSE.
    t = read("docs/contributor-pool.md")
    for need in ["## Part 1: current text", "Owner decision of 2026-12-05"]:
        if need not in t:
            fail("docs/contributor-pool.md must state %r" % need)
    if not re.search(r"(?m)^## Part 2:.*NOT APPLIED", t):
        fail("Part 2 (earlier contributor terms) must be marked NOT APPLIED")
    if not re.search(r"(?m)^## Part 3:.*not in effect", t):
        fail("Part 3 (superseded pool text) must be marked not in effect")
    if "not part of `LICENSE`" not in t:
        fail("the pool document must state that it is not part of LICENSE")
    if pat_in_license():
        fail("LICENSE contains pool text; the pool is a separate document")


def pat_in_license():
    return re.search(r"(?i)income[- ]sharing pool|contributor[- ]sharing|ten percent", read("LICENSE")) is not None


def cmd_pool_has(*phrases):
    # Each phrase must appear in Part 1, the only pool text in effect.
    p1 = pool_part1()
    for ph in phrases:
        if ph not in p1:
            fail("contributor pool Part 1 must state %r" % ph)


RELEASED_LICENSE_SHA = "7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94"
RELEASE_COMMIT = "3dfde6377e5f96e115ff3675ffb27fe78ca83518"


def cmd_version_identity():
    # Round 27 (NASL-01, NASL-04): one unambiguous version identity. The
    # released 1.0 text is identified by its recorded checksum; the checksum of
    # LICENSE on main is recomputed here, so a stale hash cannot pass. The
    # lifecycle must not call NASL 1.0 a draft and an official release at once.
    import hashlib
    cur = hashlib.sha256(open("LICENSE", "rb").read()).hexdigest()
    v = read("docs/versioning.md")
    fv = flat(v)
    for f in ["docs/versioning.md", "README.md", "docs/release-readiness.md", "docs/open-issues.md"]:
        t = read(f)
        if cur != RELEASED_LICENSE_SHA and cur not in t:
            fail("%s does not state the SHA-256 of LICENSE on main (%s)" % (f, cur))
        if RELEASED_LICENSE_SHA not in t:
            fail("%s does not state the SHA-256 of the released 1.0 text" % f)
    for need in ["Post-release maintenance", "Future version development", "Current lifecycle state",
                 "byte-identical to the released 1.0 text", "No version number is invented"]:
        if need not in fv:
            fail("docs/versioning.md must state %r" % need)
    if re.search(r"(?i)current state of NASL 1\.0|NASL 1\.0 is at this state|NASL 1\.0 reached state 6", v):
        fail("docs/versioning.md puts NASL 1.0 in a draft, review or approval state as its current state")
    if cur != RELEASED_LICENSE_SHA:
        fail("LICENSE on main (%s) is not the released 1.0 text (%s)" % (cur, RELEASED_LICENSE_SHA))
    if RELEASE_COMMIT not in fv:
        fail("docs/versioning.md does not name the release commit")
    for f in ["README.md", "docs/legal-review-status.md"]:
        if RELEASED_LICENSE_SHA not in read(f):
            fail("%s does not distinguish the released text by its checksum" % f)
    if "does not cover the 2026-12-06 removal" not in flat(read("docs/release-readiness.md")) and "does not extend the review" not in fv:
        fail("the legal review scope must not be extended to the post-release change")


def cmd_validation_scope():
    # Round 27 (NASL-06): the validator is not an independent verification and
    # must not be described as proof that none occurred.
    t = flat(read("docs/validation.md"))
    if re.search(r"(?i)no document claims independent verification", t):
        fail("docs/validation.md says no document claims independent verification")
    for need in ["Automated validation versus independent verification", "performs no ownership, legal or independent verification itself",
                 "VER-002"]:
        if need not in t:
            fail("docs/validation.md must state %r" % need)


def cmd_gate_ledger():
    # Round 27 (NASL-08): every gate has a ledger row with a state and a
    # historical or actionable classification; post-release maintenance exists.
    t = read("docs/release-readiness.md")
    if "## Post-release maintenance" not in t or "## Gate ledger" not in t:
        fail("docs/release-readiness.md lacks the gate ledger or the post-release maintenance section")
    for g in "ABCDEFGHIJ":
        rows = [l for l in t.splitlines() if l.startswith("| Gate %s |" % g)]
        if len(rows) != 1:
            fail("gate ledger needs exactly one row for gate %s" % g)
        cells = [c.strip() for c in rows[0].strip("|").split("|")]
        if len(cells) != 8 or any(not c for c in cells):
            fail("gate ledger row for gate %s is incomplete" % g)
        if not re.search(r"Historical|Actionable", cells[-1]):
            fail("gate ledger row for gate %s does not say historical or actionable" % g)
    if re.search(r"(?m)^[0-9]\. Tag ruleset: applied.*To publish an approved release the owner must first", t):
        fail("release-readiness still lists the applied tag ruleset as an owner task")


CMDS = {k[4:]: v for k, v in globals().items() if k.startswith("cmd_")}

if __name__ == "__main__":
    name = sys.argv[1].replace("-", "_")
    CMDS[name](*sys.argv[2:])
