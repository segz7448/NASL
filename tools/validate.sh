#!/usr/bin/env bash
# NASL repository validation.
# What this proves: required files exist and are non-empty, the license
# identity and version are consistent, the reference texts match their
# recorded SHA-256 checksums, templates carry the required elements,
# relative Markdown links and anchors resolve, the ownership and status
# wording is consistent across the documents, and the workflow is intact.
# What it does NOT prove: legal correctness, enforceability, or legal
# review. Passing this script is not legal approval of any kind. Wording
# checks match text; they cannot judge legal meaning. The remaining
# manual review is described in docs/validation.md.
set -u
cd "$(dirname "$0")/.."
fail=0
total=0
passed=0
x() { python3 tools/validate_extra.py "$@"; }
# SHA-256 that works with GNU coreutils (sha256sum) and BSD/macOS (shasum).
sha() { if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | cut -d" " -f1; else shasum -a 256 "$1" | cut -d" " -f1; fi; }
export -f sha 2>/dev/null || true
check() { # check <description> <command...>
  local desc="$1"; shift
  total=$((total + 1))
  if "$@" >/dev/null 2>&1; then
    echo "PASS: $desc"
    passed=$((passed + 1))
  else
    echo "FAIL: $desc"
    fail=1
    # Show why, so a failure is understandable in logs.
    "$@" 2>&1 >/dev/null | head -5 | sed 's/^/      /'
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
         .github/PULL_REQUEST_TEMPLATE.md \
         .github/ISSUE_TEMPLATE/documentation.md \
         .github/ISSUE_TEMPLATE/license-text.md \
         docs/ownership-verification.md docs/legal-review-findings.md \
         docs/trademark-review.md docs/release-readiness.md \
         docs/full-repository-audit.md docs/license-analysis.md \
         assets/nova-inc-logo.svg docs/branding.md templates/readme-license-snippet.md \
         templates/nova-identity-credits.txt \
         docs/decision-register.md docs/change-report.md \
         tools/validate.sh tools/validate_extra.py tools/test-validate.sh \
         tools/add-nasl-logo.py docs/documentation-map.md docs/self-audit-round-12.md docs/self-audit-round-13.md docs/proposed-false-ownership-clause.md docs/legal-review-status.md docs/contributor-provisions-status.md docs/release-notes-1.0-rc5.md docs/self-audit-rc5.md; do
  check "$f exists and is non-empty" test -s "$f"
done

echo "== License identity =="
check "LICENSE names Nova All-purpose Software License (NASL)" \
  grep -q "Nova All-purpose Software License (NASL)" LICENSE
check "LICENSE identifies Version 1.0" grep -q "Version 1.0" LICENSE
check "LICENSE carries the adopter placeholder" \
  grep -q "Copyright (c) \[YEAR\] \[COPYRIGHT HOLDER\]" LICENSE
check "LICENSE has 12 sections" \
  bash -c 'test "$(grep -cE "^   (1?[0-9])\." LICENSE)" -eq 12'
check "LICENSE has the adoption appendix" \
  grep -q "APPENDIX: How to apply the NASL to your work" LICENSE

echo "== Single controlling license file =="
check "no competing root license files" \
  bash -c '! ls | grep -qiE "^(COPYING|LICEN[SC]E[.-].+|UNLICENSE)$"'

echo "== Reference integrity =="
check "MIT.txt matches SOURCES.md checksum" bash -c '
  recorded=$(grep "MIT.txt" references/SOURCES.md | grep -o "[0-9a-f]\{64\}")
  actual=$(sha references/MIT.txt)
  test -n "$recorded" && test "$recorded" = "$actual"'
check "Apache-2.0.txt matches SOURCES.md checksum" bash -c '
  recorded=$(grep "Apache-2.0.txt" references/SOURCES.md | grep -o "[0-9a-f]\{64\}")
  actual=$(sha references/Apache-2.0.txt)
  test -n "$recorded" && test "$recorded" = "$actual"'
check "MIT.txt is the real MIT grant" \
  grep -q "Permission is hereby granted, free of charge" references/MIT.txt
check "Apache-2.0.txt is the real Apache 2.0 text" \
  grep -q "Apache License" references/Apache-2.0.txt

echo "== Naming and version consistency (project files, not references) =="
check "NASL is never expanded as the NSAL name" \
  bash -c '! grep -rIE "Nova Source Available License \(NASL\)|NASL \(Nova Source Available" --exclude-dir=references --exclude=validate.sh .'
check "README names RC5 as the earlier release candidate" grep -q "RC5" README.md
check "named third-party identifiers appear nowhere in the repository (files, history records, tests)" x identifiers
check "attorney review is recorded as completed (publicly verified) and no document calls it pending" x legal-status
check "RC5 is named consistently, LICENSE text carries no RC label, nothing claims publication" x rc5
check "contributor income-sharing terms are not invented and the gap is recorded" x contributor-status
check "contributor pool keeps its owner-supplied structure (Part 1 current, Parts 2 and 3 not in effect, separate from LICENSE)" x pool-structure
check "contributor pool: ten percent is the absolute aggregate maximum and the pool never exceeds it" \
  x pool-has "absolute aggregate maximum" "The aggregate pool must never exceed this limit"
check "contributor pool: the maximum does not scale with contributors, contributions or project size" \
  x pool-has "regardless of the number of contributors, the number of contributions, or the size of the project"
check "contributor pool: no separate individual monetary cap" \
  x pool-has "There is no separate individual monetary cap"
check "contributor pool: the sharing period is exactly six months" \
  x pool-has "shall be exactly six (6) months" "shall not be shorter than six months or longer than six months"
check "contributor pool: participation is voluntary, at the sole discretion of the Licensor or rights holder" \
  x pool-has "sole discretion" "Participation in this arrangement by the applicable Licensor or rights holder is voluntary"
check "contributor pool: no automatic royalty, guaranteed payment, recurring obligation or ownership interest" \
  x pool-has "does not independently create an automatic royalty, guaranteed payment, recurring compensation obligation, or ownership interest"
check "contributor pool: it does not amend LICENSE, transfer ownership or grant commercial permissions" \
  x pool-has "does not transfer copyright ownership, grant commercial permissions, amend the underlying license grant, or alter any separate commercial agreement"
check "LICENSE carries no noncommercial carve-out" \
  bash -c '! grep -iq "noncommercial" LICENSE'
check "templates use the official name" bash -c '
  grep -L "Nova All-purpose Software License (NASL)" templates/header-*.txt | (! grep .)'
check "templates carry the placeholder" bash -c '
  grep -L "Copyright (c) \[YEAR\] \[COPYRIGHT HOLDER\]" templates/header-*.txt | (! grep .)'

echo "== Relative Markdown links resolve =="
check "all relative links resolve" bash -c '
  bad=0
  while IFS= read -r -d "" f; do
    d=$(dirname "$f")
    grep -o "](\([^) )]*\))" "$f" | sed "s/^](//; s/)$//" | while read -r link; do
      case "$link" in
        http*|"#"*|"mailto:"*) ;;
        *) target="${link%%#*}"
           test -z "$target" || test -e "$d/$target" || { echo "broken: $f -> $link"; exit 1; } ;;
      esac
    done || bad=1
  done < <(find . -name "*.md" -not -path "./references/*" -print0)
  test "$bad" -eq 0'

echo "== Final draft corrections (document copyright, Section 6, Section 3) =="
flat() { tr -s ' \n' ' ' < "$1"; }
has() { flat "$2" | grep -qF -- "$1"; }
check "LICENSE has document copyright section naming the declared owner" \
  has "Copyright © 2026 Nova Inc." LICENSE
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
check "README documents the NASL text copyright and the declared owner" \
  grep -q "Nova Inc." README.md

echo "== Licensor, copyright owner, and contributions (Sections 1, 2, 5, 6) =="
check "LICENSE has exactly sections 1-12 with the expected titles" x sections
check "Section 1 defines Copyright Owner" x sec-has 1 '"Copyright Owner" shall mean the individual or Legal Entity that actually owns the copyright'
check "Section 1: Licensor is the owner or an authorized grantor" x sec-has 1 "Licensor\" shall mean the Copyright Owner, or an individual or Legal Entity that the Copyright Owner has authorized to grant the License"
check "Section 1: being Licensor does not make a person the owner" x sec-has 1 "Being the Licensor does not by itself make a person the Copyright Owner"
check "Section 1: being a Contributor does not make a person the owner" x sec-has 1 "Being a Contributor does not by itself make a person the Copyright Owner"
check "Section 2: grant limited to rights owned or legally authorized" x sec-has 2 "under the copyright rights that Contributor owns or is legally authorized to license"
check "Section 2: authorized Licensor grants only within its authority" x sec-has 2 "grants this License only as the Copyright Owner's authorized representative and only to the extent of that authority"
check "Section 2: irrevocable grant excepts Section 11" x sec-has 2 "irrevocable (except as stated in Section 11)"
check "Section 2: third-party materials keep their own licenses" x sec-has 2 "remain subject to their own licenses and terms"
check "Section 5: does not assume every submitter owns the copyright" x sec-has 5 "does not state or assume that every submitter owns the copyright"
check "Section 5: submitter may be employee, contractor, or representative" x sec-has 5 "such as an employee, contractor, or representative"
check "Section 5: no assignment unless separate signed writing" x sec-has 5 "no assignment of copyright arises unless a separate written agreement signed by the Copyright Owner expressly says so"
check "Section 5: no automatic ownership statement about every submitter" x sec-lacks 5 "You retain copyright ownership of Your Contributions"
check "Section 6: actual owner retains, agent acquires no ownership" x sec-has 6 "A Licensor that is not the Copyright Owner does not acquire ownership of the Work merely by acting as Licensor"
check "Section 6: no longer says the Licensor retains the Work" x sec-lacks 6 "the Licensor retains ownership of the original Work"
check "No role is treated as automatic owner anywhere in LICENSE or docs" x licensor-terms
check "Section 6 recipients receive only what the owner or authorized Licensor grants" x sec-has 6 "applicable Copyright Owner, or its authorized Licensor, grants"

echo "== NASL document copyright and reproduction policy =="
check "LICENSE notice: Copyright (c) 2026 Nova Inc., All rights reserved" \
  has "Copyright © 2026 Nova Inc. All rights reserved." LICENSE
check "LICENSE: NASL text is protected by copyright" has "The NASL license text is protected by copyright." LICENSE
check "LICENSE: verbatim reproduction permitted for applying NASL 1.0" \
  has "Permission is granted to reproduce and distribute verbatim, unmodified copies of this license document for the purpose of applying the Nova All-purpose Software License (NASL), Version 1.0, to software." LICENSE
check "LICENSE: altered versions not permitted as official NASL" \
  has "Modification, alteration, or distribution of an altered version of this license text as the official NASL license is not permitted without prior written authorization from the copyright owner." LICENSE
check "LICENSE: reproduction permission is not permission to modify licensed software" \
  has "Permission to reproduce this document is not permission to modify software that is licensed under it" LICENSE
check "owner is exactly Nova Inc., no invented details" x no-invented-entity
check "ownership is recorded as publicly verified in every status document" x ownership
check "no stale settled questions or false status statements" x stale
check "document copyright is separated from software permissions in key docs" x distinction

echo "== One independent license, reference integrity =="
check "no accidental dual licensing and no NASL wording in references" x no-dual
check "MIT and Apache references have the canonical identity and source URLs" x reference-identity
check "Apache-2.0.txt has the full canonical structure" bash -c '
  grep -q "TERMS AND CONDITIONS FOR USE, REPRODUCTION, AND DISTRIBUTION" references/Apache-2.0.txt &&
  grep -q "APPENDIX: How to apply the Apache License to your work" references/Apache-2.0.txt'
check "reference checksums are recorded as 64 hex digits for both files" bash -c '
  test "$(grep -oE "[0-9a-f]{64}" references/SOURCES.md | sort -u | wc -l)" -eq 2'

echo "== Version, status, and claims =="
check "NASL version is 1.0 everywhere and the changelog names it" x version
check "no unsupported claims of enforceability, trademark clearance, compatibility, or release" x claims
check "README links the official website" grep -qF "https://license.novamail.store" README.md
check "CI badge points at this repository's validate workflow" x badge
check "README links to every required document and has a table of contents" x readme-nav
check "all relative Markdown links and anchors resolve" x links
check "header templates match the Appendix notice" x templates

echo "== GitHub workflow integrity =="
check "workflow triggers, permissions, pinned maintained checkout, no hidden failures" x workflow
check "workflow file is valid YAML (parser or structural fallback)" x yaml
check "workflow is least privilege: read-only, no secrets, all actions pinned" x leastpriv

echo "== Audit-round checks: decisions, evidence, gates, trademark, inventory =="
check "LICENSE has no NSAL or source-available language; NASL is never merged with NSAL" x no-nsal
check "license owner notice placeholder is well formed and the intentional adopter header placeholder appears twice" x placeholder
check "Section 2 third-party statement is complete" x sec-has 2 "nothing in this License grants rights in them"
check "Section 7 claims no trademark registration" x sec-has 7 "nothing in this section claims trademark registration or other trademark rights that have not been established"
check "Section 11 keeps the 30-day cure and reinstatement" x sec-has 11 "within thirty (30) days after the date You become aware of it, Your rights are automatically reinstated"
check "Section 11 keeps patent termination outside the cure period" x sec-has 11 "is not subject to the cure period in this section"
check "decision register and findings reconciliation are complete, none closed without evidence" x register
check "ownership evidence table is complete and nothing is Verified without a verifier" x ownership-table
check "Decision 5, gate D and the ownership evidence table agree" x ownership-status
check "verification evidence register is complete, dated and cites existing files" x evidence-register
check "current-status documents carry no outdated ownership, trademark or approval wording and keep roles distinct" x stale-status
check "gate C status agrees with the decision register" x gate-register
check "survival list in the register and findings matches LICENSE" x survival-docs
check "documents agree with the LICENSE section count" x section-count
check "no document calls governing law pending" x no-pending-law
check "current verification record is accurate and consistent" x main-record
check "repository files are licensed under NASL (C16), owner-confirmed and stated in register, README and NOTICE" x repo-license
check "logo: valid animated SVG, README placement, adopter snippet, LICENSE states the mandatory condition, never as markup in license texts, no registration implied" x branding
check "branding tool confirms the README carries the required logo block" python3 tools/add-nasl-logo.py --check README.md
check "release-readiness records the current GitHub settings state and no doc calls the old state current" x settings-state
check "no document implies a trademark registration" x trademark-wording
check "release gates A to J are present and none passes without evidence" x gates
check "trademark review records Trademarked; clearance completed and publicly verified and no search record" x trademark
check "audit inventory lists exactly the files in the repository with valid statuses" x audit
check "LICENSE sections appear in order 1 to 12" x order
check "no document or LICENSE text restricts commercial use, and Section 2 permits it" x commercial
check "no document says the repository is uncommitted, unpushed or without CI" x staterepo
check "reference source URLs appear in SOURCES.md and NOTICE" x urls
check "docs/change-report.md has starting SHA, LICENSE statement, tests and open questions" x changereport
check "support and enforcement framework is complete and stays within Nova's role" x support-framework
check "documentation map lists every required guide, procedure and example and the README links it" x docmap
check "website verification record is dated, names the LICENSE hash and no document calls the old no-DNS state current" x website-record
check "file inventory lists every file in the checkout and no file is unaccounted for" python3 tools/occurrence-register.py --inventory-check
check "version identity: released 1.0 text and main LICENSE are distinguished by recomputed checksums, lifecycle is consistent" x version-identity
check "validation documentation separates the automated validator from independent verification" x validation-scope
check "release gates have a ledger with historical or actionable state and a post-release maintenance section" x gate-ledger

echo "== Validation documentation matches this script =="
check "docs/validation.md states the real number of checks ($((total + 1)))" \
  grep -qF "$((total + 1)) checks" docs/validation.md

echo
echo "Checks run: $total, passed: $passed, failed: $((total - passed))"
if [ "$fail" -eq 0 ]; then
  echo "ALL CHECKS PASSED"
  echo "Reminder: this is a consistency check, not legal review or approval."
else
  echo "SOME CHECKS FAILED"
fi
exit "$fail"
