#!/usr/bin/env bash
# NASL repository validation.
# What this proves: required files exist and are non-empty, the license
# identity and version are consistent, the reference texts match their
# recorded SHA-256 checksums, templates carry the required elements, and
# relative Markdown links resolve.
# What it does NOT prove: legal correctness, enforceability, or legal
# review. Passing this script is not legal approval of any kind.
set -u
cd "$(dirname "$0")/.."
fail=0
check() { # check <description> <command...>
  local desc="$1"; shift
  if "$@" >/dev/null 2>&1; then
    echo "PASS: $desc"
  else
    echo "FAIL: $desc"
    fail=1
  fi
}

echo "== Required files and directories =="
for f in LICENSE README.md NOTICE CHANGELOG.md CONTRIBUTING.md SECURITY.md \
         CODE_OF_CONDUCT.md references/MIT.txt references/Apache-2.0.txt \
         references/SOURCES.md templates/README.md \
         templates/header-slash-star.txt templates/header-hash.txt \
         templates/header-double-dash.txt templates/header-xml.txt \
         docs/comparison.md docs/open-issues.md docs/validation.md \
         docs/adoption-guide.md docs/patent-policy.md \
         docs/redistribution-guide.md docs/faq.md docs/versioning.md \
         docs/project-governance.md docs/legal-review-checklist.md \
         .github/workflows/validate.yml .github/CODEOWNERS \
         .github/PULL_REQUEST_TEMPLATE.md; do
  check "$f exists and is non-empty" test -s "$f"
done

echo "== License identity =="
check "LICENSE names Nova All-purpose Software License (NASL)" \
  grep -q "Nova All-purpose Software License (NASL)" LICENSE
check "LICENSE identifies Version 1.0" grep -q "Version 1.0" LICENSE
check "LICENSE carries the adopter placeholder" \
  grep -q "Copyright (c) \[YEAR\] \[COPYRIGHT HOLDER\]" LICENSE
check "LICENSE has 11 sections" \
  bash -c 'test "$(grep -cE "^   (1?[0-9])\." LICENSE)" -eq 11'
check "LICENSE has the adoption appendix" \
  grep -q "APPENDIX: How to apply the NASL to your work" LICENSE

echo "== Single controlling license file =="
check "no competing root license files" \
  bash -c '! ls | grep -qiE "^(COPYING|LICEN[SC]E[.-].+|UNLICENSE)$"'

echo "== Reference integrity =="
check "MIT.txt matches SOURCES.md checksum" bash -c '
  recorded=$(grep "MIT.txt" references/SOURCES.md | grep -o "[0-9a-f]\{64\}")
  actual=$(sha256sum references/MIT.txt | cut -d" " -f1)
  test -n "$recorded" && test "$recorded" = "$actual"'
check "Apache-2.0.txt matches SOURCES.md checksum" bash -c '
  recorded=$(grep "Apache-2.0.txt" references/SOURCES.md | grep -o "[0-9a-f]\{64\}")
  actual=$(sha256sum references/Apache-2.0.txt | cut -d" " -f1)
  test -n "$recorded" && test "$recorded" = "$actual"'
check "MIT.txt is the real MIT grant" \
  grep -q "Permission is hereby granted, free of charge" references/MIT.txt
check "Apache-2.0.txt is the real Apache 2.0 text" \
  grep -q "Apache License" references/Apache-2.0.txt

echo "== Naming and version consistency (project files, not references) =="
check "NASL is never expanded as the NSAL name" \
  bash -c '! grep -rIE "Nova Source Available License \(NASL\)|NASL \(Nova Source Available" --exclude-dir=references --exclude=validate.sh .'
check "README states draft status" grep -qi "draft" README.md
check "README disclaims OSI approval" grep -q "not.*OSI-approved" README.md
check "README disclaims SPDX identifier" grep -q "no SPDX identifier" README.md
check "no file claims NASL is OSI approved" \
  bash -c '! grep -rIl "NASL is OSI-approved" --exclude-dir=references --exclude=validate.sh .'
check "templates use the official name" bash -c '
  grep -L "Nova All-purpose Software License (NASL)" templates/header-*.txt | (! grep .)'
check "templates carry the placeholder" bash -c '
  grep -L "Copyright (c) \[YEAR\] \[COPYRIGHT HOLDER\]" templates/header-*.txt | (! grep .)'

echo "== Relative Markdown links resolve =="
check "all relative links resolve" bash -c '
  bad=0
  while IFS= read -r -d "" f; do
    d=$(dirname "$f")
    grep -o "](\([^) )]*\))" "$f" | sed "s/^](//; s/))$//" | while read -r link; do
      case "$link" in
        http*|"#"*|"mailto:"*) ;;
        *) test -e "$d/$link" || { echo "broken: $f -> $link"; exit 1; } ;;
      esac
    done || bad=1
  done < <(find . -name "*.md" -not -path "./references/*" -print0)
  test "$bad" -eq 0'

echo "== Final draft corrections (document copyright, Section 6, Section 3) =="
flat() { tr -s ' \n' ' ' < "$1"; }
has() { flat "$2" | grep -qF -- "$1"; }
check "LICENSE has document copyright section with confirm placeholder" \
  has "OWNER OF THE NASL LICENSE TEXT - TO BE" LICENSE
check "LICENSE permits verbatim reproduction for adoption" \
  has "reproduce and distribute the official, complete, unmodified text" LICENSE
check "LICENSE excludes altered documents presented as official NASL" \
  has "nor distributing an altered document as though it were the official NASL" LICENSE
check "LICENSE states reproduction grants no trademark rights" \
  has "grants no trademark rights" LICENSE
check "Section 6 no longer cites Section 5 for adopter software" \
  bash -c '! grep -q "beyond the license You grant them under" LICENSE'
check "Section 6 says applying NASL transfers no ownership" \
  has "does not transfer ownership of that software" LICENSE
check "Section 6 says contributing does not transfer copyright" \
  has "Contributing or submitting code does not by itself transfer copyright ownership" LICENSE
check "Section 3 trigger is filing, with filing date as termination date" \
  has "that filing date is the termination date" LICENSE
check "no document says patent trigger is filing or serving" \
  bash -c '! grep -rIiE "filing or serving|or serving" --exclude-dir=references --exclude=validate.sh .'
check "README documents the NASL text copyright and placeholder" \
  grep -q "TO BE" README.md

echo
if [ "$fail" -eq 0 ]; then
  echo "ALL CHECKS PASSED"
  echo "Reminder: this is a consistency check, not legal review or approval."
else
  echo "SOME CHECKS FAILED"
fi
exit "$fail"
