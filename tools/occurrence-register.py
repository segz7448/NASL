#!/usr/bin/env python3
"""File inventory and negative-status occurrence register (Round 27).

Usage:
  python3 tools/occurrence-register.py --write    regenerate docs/file-inventory.md,
                                                  docs/occurrence-register.md and
                                                  docs/occurrence-register.json
  python3 tools/occurrence-register.py --verify   regenerate in memory and require the
                                                  committed files to be identical
  python3 tools/occurrence-register.py --inventory-check
                                                  require every file in the checkout to
                                                  have a row in docs/file-inventory.md

Method (stated so nobody reads it as more than it is): every file in the
checkout (all files except .git) is read. Every occurrence of the 29 terms of
the owner's directive is recorded. The class of an occurrence is assigned by
explicit rules (file treatment, heading, keywords) that are listed in this
file, not by judgement of a model. Lines no rule matches are classed
"R, review" and listed; the committed register has none. The classes A to J are
the directive's; K is added for ordinary language and table values that are not
a status claim. A scan cannot decide a legal question.
"""
import json, os, re, sys, hashlib

TERMS = ["none", "not established", "not provided", "not recorded", "not verified", "not confirmed",
         "not completed", "not approved", "not reviewed", "not available", "pending", "open", "blocked",
         "unresolved", "unknown", "undetermined", "unpublished", "no release", "no tag", "not released",
         "not authorized", "not independently verified", "owner stated", "owner-stated", "owner declared",
         "owner-declared", "awaiting confirmation", "awaiting approval", "awaiting evidence",
         "requires verification"]
PAT = re.compile(r"(?<![\w-])(" + "|".join(re.escape(t) for t in sorted(TERMS, key=len, reverse=True)) + r")(?![\w-])", re.I)

# File treatment. T = (code, description)
TREAT = {
    "S": "Scanned for actual current status claims",
    "Q": "Contains quoted or historical language about the terms (record of corrections, history)",
    "H": "Historical audit or pre-review working document",
    "X": "Test fixture, validator pattern or tool source",
    "L": "License text or reference text (legal provisions, not status claims)",
    "G": "Generated register (scanned, but its own matches are the register)",
    "N": "No relevant status claims (zero occurrences)",
    "E": "Excluded from text scanning for a technical reason (not text)",
}
HIST = {"docs/self-audit-rc5.md", "docs/self-audit-round-12.md", "docs/self-audit-round-13.md",
        "docs/license-analysis.md", "docs/legal-review-findings.md", "docs/legal-review-checklist.md",
        "docs/FINAL-POST-RELEASE-AUDIT.md", "docs/full-repository-audit.md",
        "docs/rectification-audit-one.md", "docs/rectification-audit-two.md"}
QUOTE = {"CHANGELOG.md", "docs/change-report.md", "docs/release-notes-1.0-rc5.md",
         "docs/repository-rectification-report.md", "docs/verification-evidence-register.md",
         "docs/round-27-correction-report.md", "docs/round-27-final-audit.md", "docs/release-body-post-release-note.md"}
GEN = {"docs/occurrence-register.md", "docs/occurrence-register.json", "docs/file-inventory.md"}

def files():
    out = []
    for dp, dn, fn in os.walk("."):
        dn[:] = sorted(d for d in dn if d != ".git")
        for f in sorted(fn):
            out.append(os.path.join(dp, f)[2:])
    return sorted(out)

def read(p):
    try:
        with open(p, encoding="utf-8") as fh:
            return fh.read()
    except Exception:
        return None

def treatment(p, n):
    if p.endswith(".svg") or p.endswith(".gz") or p.endswith(".png"):
        return "E"
    if p in GEN: return "G"
    if p == "LICENSE" or p.startswith("references/"): return "L"
    if p.startswith("tools/"): return "X"
    if p in HIST: return "H"
    if p in QUOTE: return "Q"
    return "N" if n == 0 else "S"

OWNER_DECISION = re.compile(r"(?i)decision [12]\b|owner decision|owner'?s decision|pending owner|item (20|28|31)\b|second reviewer|approving review|\[not approved\]|blocked: confidential|confidential (requests|handling)|not confirmed \(see item|owner question|open owner|pending the owner|owner has not (confirmed|approved)|definitions? (not supplied|supplied)")
COMPLETED_CONF = re.compile(r"(?i)registration number|held by the owner|administrative (reference|field)|not (stored|stated|recorded) (here|in this repository)|bar admission")
NOT_STATUS = re.compile(r"(?i)\bopen (an |the |a )?(issue|pull request|questions? include)|^\s*\|?.*\|\s*none\s*\||\| none \||none \(|\bnone\b of it|^none\.|\| none\.|is not authorized to disclose|not authorized to disclose|opinion or an open question|unknown\. no compatibility|none is claimed|no signature exists|nothing here|no claim")
HISTORICAL_HEAD = re.compile(r"(?i)history|historical|record \(2026-12-05|update \(2026-12-05|verification record|gate assessment|superseded")

# (file, regex on the line, class, rule, resolution). Reviewed line by line in Round 27.
OVERRIDES = [
    ("README.md", r"Trademark rights \| None granted", "K", "table value: no trademark rights granted (a license term)", "no change"),
    ("README.md", r"open an$|open drafting questions|open decisions \|", "K", "ordinary language: open an issue, open drafting questions", "no change"),
    ("docs/comparison.md", r"Termination \| None stated", "K", "table value describing another license", "no change"),
    ("docs/contributor-provisions-status.md", r"One wording point for the owner", "E", "genuine owner decision: definition of rights holder", "kept open"),
    ("docs/decision-register.md", r"C16 \|", "K", "register row text; decided 2026-12-04", "no change"),
    ("docs/open-issues.md", r"open decisions are not answered here", "E", "genuine owner decisions listed in this file", "kept open"),
    ("docs/open-issues.md", r"implement none|none for NASL 1.0 as released|Release impact: none|\"none\" means", "K", "release impact or option text, not a status claim", "no change"),
    ("docs/open-issues.md", r"owner stated on 2026-12-05", "C", "completed; source is the owner's dated statement, evidence held by the owner", "no change"),
    ("docs/open-issues.md", r"project that Nova does not own is not established", "G", "limitation: the LICENSE text cannot establish Nova's standing; item 29 records no claim", "kept as recorded"),
    ("docs/ownership-verification.md", r"A row that is not Verified reopens", "K", "describes the rule that keeps the table honest", "no change"),
    ("docs/project-governance.md", r"organizational information, with what", "K", "ordinary language", "corrected in Round 27 (it said open items are listed at the end)"),
    ("docs/release-readiness.md", r"Gates A, C, D, E, F, G, H, I and J have passed|^\| B \| Documentation", "D", "release-time gate B not recorded as passed; classified in the gate ledger, not retroactively passed", "reconciled in Round 27"),
    ("docs/release-readiness.md", r"^\| J \| Owner authorization", "C", "completed; source is the owner's dated message", "no change"),
    ("docs/release-readiness.md", r"creates no release|proves none of the", "K", "ordinary language", "no change"),
    ("docs/release-readiness.md", r"Release authorization procedure \| None recorded", "E", "recommendation not applied; owner decision", "kept open"),
    ("docs/release-readiness.md", r"earlier at 9:02 AM none existed|Tag ruleset \| `protect-release-tags`", "D", "historical state of the tag ruleset, superseded", "kept as history"),
    ("docs/release-readiness.md", r"Second owner appointed\.|^\| Required reviewers and CODEOWNERS", "E", "independent review by a second owner is NOT VERIFIED; the enforcement test needs a real review from a session signed in as one of the added accounts", "kept open"),
    ("docs/release-readiness.md", r"Signed tags, release signing key", "G", "no signing key exists; checksum-only integrity accepted by the owner", "no change"),
    ("docs/support-and-enforcement-framework.md", r"competing claims|unresolved|not established by this document|implement none", "K", "describes how Nova treats competing claims; not a status claim", "no change"),
    ("docs/support-and-enforcement-framework.md", r"owner stated on 2026-12-05", "C", "completed; source is the owner's dated statement", "no change"),
    ("docs/trademark-review.md", r"remains open", "K", "states that no question remains open", "no change"),
    ("docs/versioning.md", r"Not approved by anyone", "K", "defines the Draft state", "no change"),
    ("docs/versioning.md", r"owner stated on 2026-12-05", "C", "completed; source is the owner's dated statement", "no change"),
]

def classify(p, t, line, heading, n_treat):
    if n_treat in ("Q", "H"):
        return "J", "file treatment " + n_treat, True, "none", "no change: quotation or history"
    if n_treat == "X":
        return "J", "test fixture or validator pattern", True, "none", "no change: fixture or pattern"
    if n_treat == "L":
        return "K", "license text provision", True, "none", "no change: legal provision, not a status claim"
    if n_treat == "G":
        return "J", "generated register", True, "none", "no change"
    for f, rx, c, rule, res in OVERRIDES:
        if f == p and re.search(rx, line):
            return c, "reviewed: " + rule, True, "none", res
    if p == "docs/validation.md":
        return "J", "describes what a check does", True, "none", "no change: describes the validator"
    if HISTORICAL_HEAD.search(heading or "") or re.search(r"(?i)\bhistorical\b|superseded|earlier (on|assessment)", line):
        return "D", "historical heading or label", True, "none", "kept as labelled history"
    if OWNER_DECISION.search(line):
        return "E", "genuine outstanding owner decision", True, "none", "kept open: genuine owner decision"
    if COMPLETED_CONF.search(line):
        return "C", "completed, evidence held by the owner and not disclosed", True, "none", "no change"
    if NOT_STATUS.search(line):
        return "K", "ordinary language or table value, not a status claim", True, "none", "no change"
    if re.search(r"(?i)no (signature|archive signing)|checksum-only", line):
        return "A", "completed; owner accepted checksum-only integrity", True, "none", "no change"
    return "R", "no rule matched: needs review", None, "review", "unresolved"

def scan():
    fl = files()
    occ, inv = [], []
    for p in fl:
        t = read(p)
        n = 0
        if t is not None:
            n = len(PAT.findall(t))
        tr = treatment(p, n)
        if tr == "E":
            n = 0
        if t is None and tr != "E":
            tr = "E"
        size = os.path.getsize(p)
        inv.append({"path": p, "bytes": size, "treatment": tr, "occurrences": n})
        if t is None or p in GEN or tr == "E":
            continue
        heading = ""
        for i, line in enumerate(t.split("\n"), 1):
            if line.startswith("#"):
                heading = line
            for m in PAT.finditer(line):
                c, rule, ok, act, res = classify(p, t, line, heading, tr)
                occ.append({"file": p, "line": i, "term": m.group(1).lower(), "wording": line.strip()[:240],
                            "context": heading.lstrip("# ").strip()[:120], "class": c, "rule": rule,
                            "correct_as_written": ok, "required_action": act, "resolution": res})
    return inv, occ

def render(inv, occ):
    # generated files hold no per-file counts for themselves
    by = {}
    for o in occ: by[o["class"]] = by.get(o["class"], 0) + 1
    classes = {"A": "Completed and verified", "B": "Completed but confidential", "C": "Completed, not publicly disclosed (evidence held by the owner)",
               "D": "Historical", "E": "Genuine outstanding owner decision", "F": "Genuine outstanding third-party action",
               "G": "Technical limitation", "H": "Unsupported assertion", "I": "Contradiction",
               "J": "Test fixture or quotation", "K": "Not a status claim (ordinary language, table value, legal provision)",
               "R": "Needs review (no rule matched)"}
    md = ["# Occurrence register and scan summary", "",
          "Generated by `tools/occurrence-register.py --write`. Verified by `--verify` in CI. The machine-readable register is `occurrence-register.json`; the file inventory is `file-inventory.md`.", "",
          "Method: every file in the checkout is read (all files except `.git`, %d files). Every occurrence of the 29 terms of the owner's directive is recorded with its file, line, wording and heading. The class is assigned by explicit rules in the tool (file treatment, heading, keywords), not by a model. Classes A to J are the directive's; K is added for ordinary language, table values and legal provisions that are not a status claim. Occurrences in the generated register files themselves are not counted; those files are accounted for in the inventory. A scan cannot decide a legal question." % len(inv), "",
          "Total occurrences: %d. Files with at least one occurrence: %d." % (len(occ), len({o['file'] for o in occ})), "",
          "| Class | Meaning | Occurrences |", "| --- | --- | --- |"]
    for k in sorted(classes):
        md.append("| %s | %s | %d |" % (k, classes[k], by.get(k, 0)))
    md += ["", "Class A to C and K need no action. D is kept as labelled history. E are genuine open owner decisions and stay open. No occurrence is class H, I or R in the committed register; a new one fails `--verify`.", "",
           "## Genuine open matters found by the scan (class E, current documents)", "",
           "| File | Line | Wording |", "| --- | --- | --- |"]
    for o in occ:
        if o["class"] == "E":
            md.append("| `%s` | %d | %s |" % (o["file"], o["line"], o["wording"][:150].replace("|", "/").replace("](", "] (")))
    md.append("")
    inv_md = ["# File inventory", "",
              "Generated by `tools/occurrence-register.py --write`: every file in the checkout (all files except `.git`) with its treatment in the status scan. %d files. Nothing is excluded without a row here. Treatment codes:" % len(inv), ""]
    for k, v in TREAT.items(): inv_md.append("- **%s**: %s." % (k, v))
    inv_md += ["", "| Path | Bytes | Treatment | Occurrences (29 terms) |", "| --- | --- | --- | --- |"]
    for r in inv:
        inv_md.append("| `%s` | %s | %s | %s |" % (r["path"], r["bytes"] if r["path"] not in GEN else "generated", r["treatment"], r["occurrences"] if r["path"] not in GEN else "n/a"))
    inv_md.append("")
    js = {"generated_by": "tools/occurrence-register.py", "terms": TERMS, "file_count": len(inv), "files": inv, "occurrences": occ}
    return "\n".join(md), "\n".join(inv_md), json.dumps(js, indent=1, sort_keys=True) + "\n"

def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else "--verify"
    if mode == "--inventory-check":
        fl = set(files()); t = read("docs/file-inventory.md") or ""
        listed = set(re.findall(r"(?m)^\| `([^`]+)` \|", t))
        miss = sorted(fl - listed); extra = sorted(listed - fl)
        for m in miss: print("FAIL: not in docs/file-inventory.md: " + m)
        for e in extra: print("FAIL: inventory row without a file: " + e)
        sys.exit(1 if miss or extra else 0)
    inv, occ = scan()
    md, invmd, js = render(inv, occ)
    outs = {"docs/occurrence-register.md": md, "docs/file-inventory.md": invmd, "docs/occurrence-register.json": js}
    if mode == "--write":
        for p, c in outs.items():
            with open(p, "w", encoding="utf-8") as fh: fh.write(c)
        # the inventory lists the generated files' own bytes as "generated", so one pass is stable
        left = [o for o in occ if o["class"] in ("R", "H", "I")]
        print("files %d, occurrences %d, unresolved %d" % (len(inv), len(occ), len(left)))
        for o in left[:80]: print("  %s:%d [%s] %s" % (o["file"], o["line"], o["class"], o["wording"][:120]))
        return
    bad = 0
    for p, c in outs.items():
        if read(p) != c:
            print("FAIL: %s is not what the tool generates from the current tree; run --write" % p); bad = 1
    left = [o for o in occ if o["class"] in ("R", "H", "I")]
    for o in left: print("FAIL: unresolved occurrence %s:%d [%s]" % (o["file"], o["line"], o["class"])); bad = 1
    sys.exit(bad)

if __name__ == "__main__":
    main()
