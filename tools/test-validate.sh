#!/usr/bin/env bash
# Regression and failure-mode tests for tools/validate.sh.
# Each test copies the repository to a temporary directory, applies one
# deliberate defect, and requires tools/validate.sh to FAIL there. Then it
# confirms the untouched copy still passes. The real working tree is never
# modified. A passing run proves the validator detects these defects; it is
# not legal review.
set -u
here="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
fail=0
n=0

fresh() { rm -rf "$work/r"; mkdir "$work/r"; (cd "$here" && tar --exclude=.git -cf - .) | tar -xf - -C "$work/r"; }
runs_ok() { (cd "$work/r" && bash tools/validate.sh >/dev/null 2>&1); }

# mut FILE TEXT REPLACEMENT: replace TEXT (whitespace-flexible, so wrapped
# lines match) with REPLACEMENT; fails loudly if TEXT is not found, so a
# stale test cannot pass silently.
mut() {
  python3 - "$@" <<'PY'
import re, sys
f, old, new = sys.argv[1:4]
s = open(f, encoding="utf-8").read()
pat = r"\s+".join(re.escape(w) for w in old.split())
s2, n = re.subn(pat, lambda m: new, s, count=1)
if n != 1:
    sys.exit("mutation target not found: " + old)
open(f, "w", encoding="utf-8").write(s2)
PY
}

expect_fail() { # expect_fail <description> <mutation command run inside the copy>
  local desc="$1"; shift
  n=$((n + 1))
  fresh
  (cd "$work/r" && eval "$@") >/dev/null 2>&1
  if runs_ok; then
    echo "NOT DETECTED: $desc"; fail=1
  else
    echo "detected: $desc"
  fi
}

n=$((n + 1))
fresh
if runs_ok; then echo "baseline: untouched copy passes"; else echo "BASELINE FAILS"; fail=1; fi

expect_fail "required file removed"                rm docs/faq.md
expect_fail "empty required file"                  ': > docs/patent-policy.md'
expect_fail "broken internal link"                 "echo '[x](docs/nope.md)' >> docs/faq.md"
expect_fail "broken anchor"                        "echo '[x](README.md#no-such-section)' >> docs/faq.md"
expect_fail "reference checksum changed"           "sed -i 's/[0-9a-f]\{64\}/0000000000000000000000000000000000000000000000000000000000000000/' references/SOURCES.md"
expect_fail "MIT reference text altered"           "echo 'NASL' >> references/MIT.txt"
expect_fail "Apache reference text altered"        "echo 'x' >> references/Apache-2.0.txt"
expect_fail "stale NASL version reference"         "sed -i '0,/NASL 1.0/s//NASL 1.1/' docs/faq.md; echo 'Nova All-purpose Software License, Version 1.1' >> docs/faq.md"
expect_fail "Licensor treated as owner (Section 6)" "sed -i 's/the Copyright Owner of the original Work retains/the Licensor retains ownership of the original Work, and the owner retains/' LICENSE"
expect_fail "Section 5 assumes every submitter owns" "mut LICENSE 'does not state or assume that every submitter owns' 'states that every submitter owns'"
expect_fail "Copyright Owner definition removed"   "sed -i 's/\"Copyright Owner\" shall mean/\"Owner\" shall mean/' LICENSE"
expect_fail "Section 2 grant no longer limited"    "mut LICENSE 'under the copyright rights that Contributor owns or is legally authorized to license,' 'under all copyright rights,'"
expect_fail "invented legal entity in README"      "echo 'Copyright owner: Nova Inc.' >> README.md"
expect_fail "owner placeholder replaced in LICENSE" "mut LICENSE '[ACTUAL COPYRIGHT OWNER - TO BE CONFIRMED BEFORE OFFICIAL RELEASE]' 'Nova'"
expect_fail "All rights reserved removed"          "sed -i 's/All rights reserved\./Some rights reserved./' LICENSE"
expect_fail "verbatim reproduction permission removed" "mut LICENSE 'reproduce and distribute verbatim, unmodified copies' 'do nothing with copies'"
expect_fail "ownership claimed as confirmed in FAQ" "echo 'Ownership has been confirmed.' >> docs/faq.md"
expect_fail "stale undecided reproduction question" "echo 'Reproduction permission is undecided.' >> docs/open-issues.md"
expect_fail "stale 'not committed' status line"    "echo 'It has not been committed.' >> docs/versioning.md"
expect_fail "OSI approval claimed"                 "echo 'NASL is OSI-approved.' >> docs/faq.md"
expect_fail "SPDX registration claimed"            "echo 'NASL has been assigned an SPDX identifier.' >> README.md"
expect_fail "legal approval claimed"               "echo 'NASL has been legally approved.' >> docs/faq.md"
expect_fail "website claimed live"                 "echo 'The official website is live.' >> README.md"
expect_fail "official website link removed"        "sed -i 's#https://license.novamail.store#https://example.invalid#g' README.md"
expect_fail "dual-license language added"          "sed -i 's/Throughout this document/You may choose between this License and the MIT License. Throughout this document/' LICENSE"
expect_fail "competing root license file"          "cp LICENSE COPYING"
expect_fail "header template differs from Appendix" "sed -i 's/AS IS/AS-IS/' templates/header-hash.txt"
expect_fail "README link to a required doc removed" "sed -i 's#(docs/faq.md)#(docs/faq-missing.md)#' README.md"
expect_fail "CI badge points at the wrong workflow" "sed -i 's#workflows/validate.yml/badge.svg#workflows/other.yml/badge.svg#' README.md"
expect_fail "workflow reverts to deprecated checkout" "sed -i -E 's#actions/checkout@[0-9a-f]{40} +\# v7.0.1#actions/checkout@v4#' .github/workflows/validate.yml"
expect_fail "workflow stops running the validator"  "sed -i 's#bash tools/validate.sh#echo skipped#' .github/workflows/validate.yml"
expect_fail "workflow hides failures"               "sed -i 's#run: bash tools/validate.sh#run: bash tools/validate.sh || true#' .github/workflows/validate.yml"
expect_fail "validation doc states a wrong check count" "sed -i -E 's/[0-9]+ checks/3 checks/g' docs/validation.md"
expect_fail "document copyright mixed up with software" "mut LICENSE 'Permission to reproduce this document is not permission to modify software that is licensed under it' 'Permission to reproduce this document is permission to modify its software'"

# Restoring correct content must pass again.
n=$((n + 1))
fresh
(cd "$work/r" && rm docs/faq.md)
(cd "$here" && cp docs/faq.md "$work/r/docs/faq.md")
if runs_ok; then echo "restored: putting the removed file back passes again"; else echo "RESTORE FAILED"; fail=1; fi

echo
if [ "$fail" -eq 0 ]; then echo "ALL $n VALIDATOR TESTS PASSED"; else echo "SOME VALIDATOR TESTS FAILED"; fi
exit "$fail"
