#!/usr/bin/env bash
# Regression and failure-mode tests for tools/validate.sh.
# Each test copies the repository to a temporary directory, applies one
# deliberate defect, and requires tools/validate.sh to FAIL there. Then it
# confirms the untouched copy still passes. The real working tree is never
# modified. A passing run proves the validator detects these defects; it is
# not legal review. Each negative fixture also names the check that must
# report the failure (a FAIL line containing the given text), so a test
# cannot pass because of some unrelated failure. Positive fixtures are
# valid variations that must NOT be rejected (false-positive guards).
set -u
# Optional sharding for slow environments: SHARDS=4 SHARD=0 (run each shard 0..3). Default runs everything.
# Requires GNU sed and tar (the mutations use `sed -i`). CI runs on Ubuntu.
if ! sed --version >/dev/null 2>&1; then echo "test-validate.sh needs GNU sed"; exit 2; fi
here="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
fail=0
n=0
RUNENV=

fresh() { rm -rf "$work/r"; mkdir "$work/r"; (cd "$here" && tar --exclude=.git -cf - .) | tar -xf - -C "$work/r"; }
runs_ok() { (cd "$work/r" && env $RUNENV bash tools/validate.sh >/dev/null 2>&1); }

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

expect_fail() { # expect_fail <FAIL text that must appear> <description> <mutation run inside the copy>
  local want="$1" desc="$2"; shift 2
  n=$((n + 1))
  if [ -n "${SHARD:-}" ] && [ $((n % ${SHARDS:-1})) -ne "$SHARD" ]; then return; fi
  fresh
  (cd "$work/r" && eval "$@") >/dev/null 2>&1
  out="$(cd "$work/r" && env $RUNENV bash tools/validate.sh 2>&1)"; rc=$?
  if [ "$rc" -eq 0 ]; then
    echo "NOT DETECTED: $desc"; fail=1
  elif [ -n "${DISCOVER:-}" ]; then
    echo "detected: $desc"; echo "$out" | grep '^FAIL' | sed 's/^/    /'
  elif echo "$out" | grep -qF "FAIL: $want"; then
    echo "detected: $desc"
  else
    echo "WRONG REASON: $desc (expected a failing check containing: $want)"; echo "$out" | grep '^FAIL' | sed 's/^/    /'; fail=1
  fi
}

expect_pass() { # expect_pass <description> <harmless mutation>
  local desc="$1"; shift
  n=$((n + 1))
  if [ -n "${SHARD:-}" ] && [ $((n % ${SHARDS:-1})) -ne "$SHARD" ]; then return; fi
  fresh
  (cd "$work/r" && eval "$@") >/dev/null 2>&1
  if runs_ok; then echo "accepted: $desc"; else
    echo "FALSE POSITIVE: $desc"; (cd "$work/r" && bash tools/validate.sh 2>&1 | grep '^FAIL' | sed 's/^/    /'); fail=1; fi
}

n=$((n + 1))
fresh
if runs_ok; then echo "baseline: untouched copy passes"; else echo "BASELINE FAILS"; fail=1; fi

# ---- Negative fixtures: structure, files, links, references
expect_fail "docs/faq.md exists" "required file removed (docs/faq.md)" rm docs/faq.md
expect_fail "LICENSE exists" "missing LICENSE" rm LICENSE
expect_fail "docs/patent-policy.md exists" "empty required file" ': > docs/patent-policy.md'
expect_fail "all relative links" "broken internal link" "echo '[x](docs/nope.md)' >> docs/faq.md"
expect_fail "all relative Markdown links and anchors" "broken anchor" "echo '[x](README.md#no-such-section)' >> docs/faq.md"
expect_fail "MIT.txt matches SOURCES.md checksum" "reference checksum changed" "sed -i '0,/[0-9a-f]\{64\}/s//0000000000000000000000000000000000000000000000000000000000000000/' references/SOURCES.md"
expect_fail "MIT.txt matches SOURCES.md checksum" "MIT reference text altered" "echo 'altered' >> references/MIT.txt"
expect_fail "Apache-2.0.txt matches SOURCES.md checksum" "Apache reference text altered" "echo 'x' >> references/Apache-2.0.txt"
expect_fail "no competing root license files" "competing root license file" "cp LICENSE COPYING"
expect_fail "README links to every required document" "README link to a required doc removed" "sed -i 's#(docs/faq.md)#(docs/faq-missing.md)#' README.md"

# ---- Negative fixtures: license identity and text
expect_fail "LICENSE names Nova All-purpose Software License" "wrong license name" "sed -i 's/Nova All-purpose Software License (NASL)/Nova All-purpose Software Licence (NASL)/g' LICENSE"
expect_fail "LICENSE identifies Version 1.0" "wrong version in LICENSE" "sed -i 's/Version 1\.0/Version 2.0/g' LICENSE"
expect_fail "NASL version is 1.0 everywhere" "stale NASL version reference in a doc" "echo 'Nova All-purpose Software License (NASL), Version 1.1' >> docs/faq.md"
expect_fail "LICENSE has exactly sections 1-12" "duplicated section number" "sed -i 's/^   7\. Trademarks\./   6. Trademarks./' LICENSE"
expect_fail "LICENSE has exactly sections 1-12" "missing section (Section 7 title changed)" "sed -i 's/^   7\. Trademarks\./   7. Marks./' LICENSE"
expect_fail "license owner notice placeholder is well formed and the intentional adopter header placeholder appears twice" "wrong adopter placeholder" "sed -i '0,/\[COPYRIGHT HOLDER\]/s//[HOLDER NAME]/' LICENSE"
expect_fail "owner is exactly Nova Inc." "owner name changed in LICENSE" "mut LICENSE 'Copyright © 2026 Nova Inc.' 'Copyright © 2026 Nova'"
expect_fail "owner is exactly Nova Inc." "declared-not-verified wording removed from LICENSE" "mut LICENSE 'That declaration has not been independently verified.' 'That declaration is final.'"
expect_fail "owner is exactly Nova Inc." "invented entity detail (registered corporation)" "echo 'Nova Inc. is a registered Delaware corporation.' >> README.md"
expect_fail "owner is exactly Nova Inc." "invented registration number" "echo 'Nova Inc. registration number: 12345' >> docs/faq.md"
expect_fail "owner is exactly Nova Inc." "invented Nova entity (Holdings)" "echo 'Owned by Nova Holdings.' >> docs/faq.md"
expect_fail "owner is exactly Nova Inc." "README drops the not-verified statement" "sed -i 's/[Nn]ot independently verified/confirmed/g; s/[Uu]nverified/confirmed/g; s/not verified/confirmed/g' README.md"
expect_fail "LICENSE has no NSAL" "NSAL language inside LICENSE" "sed -i 's/Throughout this document/This is the Nova Source Available License. Throughout this document/' LICENSE"
expect_fail "LICENSE has no NSAL" "NASL defined as the source-available license" "echo 'NASL is the Nova Source Available License.' >> README.md"
expect_fail "no accidental dual licensing" "MIT-or-Apache language in LICENSE" "sed -i 's/Throughout this document/You may choose between this License and the MIT License. Throughout this document/' LICENSE"
expect_fail "Section 2: third-party materials" "Section 2 third-party statement altered" "mut LICENSE 'remain subject to their own licenses and terms' 'are covered by this License'"
expect_fail "Section 2 third-party statement is complete" "Section 2 third-party no-rights sentence removed" "mut LICENSE 'and nothing in this License grants rights in them' 'and may be used freely'"
expect_fail "Section 2: grant limited" "Section 2 grant no longer limited" "mut LICENSE 'under the copyright rights that Contributor owns or is legally authorized to license,' 'under all copyright rights,'"
expect_fail "Section 2: irrevocable grant excepts Section 11" "irrevocable without the Section 11 exception" "mut LICENSE 'irrevocable (except as stated in Section 11)' 'irrevocable'"
expect_fail "Section 5: does not assume" "Section 5 assumes every submitter owns" "mut LICENSE 'does not state or assume that every submitter owns' 'states that every submitter owns'"
expect_fail "Section 6: no longer says" "Licensor treated as owner (Section 6)" "sed -i 's/the Copyright Owner of the original Work retains/the Licensor retains ownership of the original Work, and the owner retains/' LICENSE"
expect_fail "Section 1 defines Copyright Owner" "Copyright Owner definition removed" "sed -i 's/\"Copyright Owner\" shall mean/\"Owner\" shall mean/' LICENSE"
expect_fail "Section 7 claims no trademark registration" "Section 7 registration disclaimer removed" "mut LICENSE 'nothing in this section claims trademark registration or other trademark rights that have not been established' 'the names are registered marks'"
expect_fail "Section 11 keeps the 30-day cure" "Section 11 cure period changed" "mut LICENSE 'within thirty (30) days' 'within ninety (90) days'"
expect_fail "Section 11 keeps patent termination outside" "Section 11 patent cure carve-out removed" "mut LICENSE 'is not subject to the cure period in this section' 'is subject to the cure period in this section'"
expect_fail "Section 3 trigger is filing" "patent trigger changed" "mut LICENSE 'that filing date is the termination date' 'service of the claim is the termination date'"

# ---- Negative fixtures: document copyright and reproduction permission
expect_fail "LICENSE notice" "All rights reserved removed" "sed -i 's/All rights reserved\./Some rights reserved./' LICENSE"
expect_fail "LICENSE permits verbatim reproduction" "missing reproduction permission" "mut LICENSE 'reproduce and distribute the official, complete, unmodified text' 'read the text'"
expect_fail "LICENSE: verbatim reproduction permitted" "reproduction permission wording removed" "mut LICENSE 'Permission is granted to reproduce and distribute verbatim, unmodified copies' 'Nothing is granted for copies'"
expect_fail "LICENSE excludes altered documents" "altered official statement" "mut LICENSE 'nor distributing an altered document as though it were the official NASL' 'or distributing a changed copy'"
expect_fail "LICENSE: reproduction permission is not permission" "document copyright mixed up with software" "mut LICENSE 'Permission to reproduce this document is not permission to modify software that is licensed under it' 'Permission to reproduce this document is permission to modify its software'"

# ---- Negative fixtures: claims and status
expect_fail "ownership is owner-declared and not independently verified" "ownership claimed as confirmed" "echo 'Ownership has been confirmed.' >> docs/faq.md"
expect_fail "no stale settled questions" "stale undecided reproduction question" "echo 'Reproduction permission is undecided.' >> docs/open-issues.md"
expect_fail "no stale settled questions" "stale 'not committed' status line" "echo 'It has not been committed.' >> docs/versioning.md"
expect_fail "no unsupported claims" "OSI approval claimed" "echo 'NASL is now OSI-approved.' >> docs/faq.md"
expect_fail "no unsupported claims" "SPDX registration claimed" "echo 'NASL has been assigned an SPDX identifier.' >> README.md"
expect_fail "no unsupported claims" "legal approval claimed" "echo 'NASL has been legally approved.' >> docs/faq.md"
expect_fail "no unsupported claims" "lawyer review claimed (different wording)" "echo 'The text was reviewed by our counsel last week.' >> docs/faq.md"
expect_fail "no unsupported claims" "website falsely live" "echo 'The official website is live.' >> README.md"
expect_fail "no unsupported claims" "website falsely live (different wording)" "echo 'The NASL site went live today.' >> README.md"
expect_fail "no unsupported claims" "trademark falsely cleared" "echo 'The name has been cleared.' >> docs/trademark-review.md"
expect_fail "README links the official website" "official website link removed" "sed -i 's#https://license.novamail.store#https://example.invalid#g' README.md"
expect_fail "header templates match" "header template differs from Appendix" "sed -i 's/AS IS/AS-IS/' templates/header-hash.txt"
expect_fail "CI badge points" "CI badge points at the wrong workflow" "sed -i 's#workflows/validate.yml/badge.svg#workflows/other.yml/badge.svg#' README.md"

# ---- Negative fixtures: workflow
expect_fail "workflow triggers" "workflow reverts to deprecated checkout" "sed -i -E 's#actions/checkout@[0-9a-f]{40} +\# v7.0.1#actions/checkout@v4#' .github/workflows/validate.yml"
expect_fail "workflow triggers" "workflow stops running the validator" "sed -i 's#bash tools/validate.sh#echo skipped#' .github/workflows/validate.yml"
expect_fail "workflow triggers" "workflow skips the regression tests" "sed -i 's#run: bash tools/test-validate.sh#run: echo skipped#' .github/workflows/validate.yml"
expect_fail "workflow triggers" "workflow hides failures" "sed -i 's#run: bash tools/validate.sh#run: bash tools/validate.sh || true#' .github/workflows/validate.yml"
expect_fail "workflow triggers" "workflow validator step only commented out" "sed -i 's#^\\( *\\)run: bash tools/validate.sh#\\1run: true\\n\\1\# run: bash tools/validate.sh#' .github/workflows/validate.yml"
expect_fail "workflow triggers" "workflow step disabled with if: false" "sed -i 's#^\\( *\\)run: bash tools/test-validate.sh#\\1if: false\\n\\1run: bash tools/test-validate.sh#' .github/workflows/validate.yml"

# ---- Negative fixtures: documentation and evidence
expect_fail "docs/validation.md states the real number of checks" "wrong validation count" "sed -i -E 's/[0-9]+ checks/3 checks/g' docs/validation.md"
expect_fail "decision register and findings" "decision register row removed" "sed -i '/^| C10 |/d' docs/decision-register.md"
expect_fail "decision register and findings" "finding closed without evidence" "sed -i '0,/| C5 | DECIDED BY OWNER DECLARATION/s//| C5 | CLOSED/' docs/legal-review-findings.md"
expect_fail "ownership evidence table" "ownership row Verified without a verifier" "sed -i '0,/| Not provided | Not provided | None | None |/s//| Not provided | Verified | None | None |/' docs/ownership-verification.md"
expect_fail "release gates A to J" "release gate passed without evidence" "sed -i 's/^| G | Website | Open |/| G | Website | Passed |/' docs/release-readiness.md"
expect_fail "release gates A to J" "release gate removed" "sed -i '/^| J |/d' docs/release-readiness.md"
expect_fail "trademark review has a search record" "trademark search record removed" "sed -i '/^| Date | Database or source/d' docs/trademark-review.md"
expect_fail "audit inventory" "file missing from the audit inventory" "echo x > docs/extra-unlisted.md"
expect_fail "audit inventory" "audit lists a file that does not exist" "rm templates/header-xml.txt"

# ---- Positive fixtures: valid variations that must be accepted
expect_pass "license text reflowed to a different line width" "python3 - <<'PY'
import re
s=open('LICENSE',encoding='utf-8').read()
s=s.replace('under the copyright rights that Contributor owns or is\n      legally authorized','under the copyright rights that Contributor\n      owns or is legally authorized')
open('LICENSE','w',encoding='utf-8').write(s)
PY"
expect_fail "LICENSE sections appear in order" "Section 3 and 4 swapped in order" "python3 - <<'PY'
s=open('LICENSE',encoding='utf-8').read()
a=s.index('   3. Grant of Patent'); b=s.index('   4. Redistribution.'); c=s.index('   5. Submission')
s=s[:a]+s[b:c]+s[a:b]+s[c:]
open('LICENSE','w',encoding='utf-8').write(s)
PY"
expect_fail "no document or LICENSE text restricts" "README says commercial use is not permitted" "printf '\n%s\n' 'Commercial use is prohibited under NASL.' >> README.md"
expect_fail "no document or LICENSE text restricts" "FAQ says evaluation only" "printf '\n%s\n' 'NASL grants an evaluation period of ninety days.' >> docs/faq.md"
expect_fail "workflow is least privilege" "workflow asks for write permission" "sed -i 's/contents: read/contents: write/' .github/workflows/validate.yml"
expect_fail "workflow is least privilege" "workflow uses secrets" "sed -i 's#run: bash tools/validate.sh#run: bash tools/validate.sh \${{ secrets.TOKEN }}#' .github/workflows/validate.yml"
expect_fail "reference source URLs" "NOTICE loses the MIT source URL" "sed -i 's#https://opensource.org/license/mit#the MIT site#' NOTICE"
expect_fail "reference source URLs" "SOURCES loses the Apache URL" "sed -i 's#https://www.apache.org/licenses/LICENSE-2.0.txt#unknown#' references/SOURCES.md"
expect_fail "docs/change-report.md has" "change report loses the LICENSE statement" "sed -i 's/LICENSE changed/status omitted/; s/LICENSE unchanged/status omitted/' docs/change-report.md"
expect_fail "docs/change-report.md has" "change report loses the starting SHA" "sed -i 's/^Starting SHA:.*/Starting SHA: unknown/' docs/change-report.md"
expect_fail "audit inventory" "inventory row loses the new columns" "sed -i 's/| CORRECTED | Corrected in this audit | No, changed |/| CORRECTED |/' docs/full-repository-audit.md"
expect_fail "no document says the repository is uncommitted" "audit says changes are uncommitted" "printf '\n%s\n' 'All audit changes are uncommitted and unpushed.' >> docs/open-issues.md"
expect_fail "no document says the repository is uncommitted" "doc says no CI run exists" "printf '\n%s\n' 'There is no CI run for the new commit.' >> docs/release-readiness.md"
expect_fail "no document says the repository is uncommitted" "audit loses the committed-state section" "sed -i 's/## Repository state after the audit was committed/## Other/' docs/full-repository-audit.md"
expect_fail "audit inventory" "duplicate inventory row" "sed -i '0,/^| \`README.md\` |/{/^| \`README.md\` |/p}' docs/full-repository-audit.md"
expect_fail "docs/change-report.md has" "change report records a stale LICENSE hash" "sed -i -E 's/after [0-9a-f]{16}/after 0000000000000000/' docs/change-report.md"
expect_fail "gate C status agrees with the decision register" "gate C reopened although every register row is decided" "sed -i -E 's/^\| C \| Owner decisions \| Passed \(evidence: [^|]*\)/| C | Owner decisions | Open/' docs/release-readiness.md"
expect_fail "gate C status agrees with the decision register" "gate C passed while a register row is pending" "sed -i -E '/^\| C13 \|/s/Owner decision\./Pending./' docs/decision-register.md"
expect_fail "survival list in the register and findings matches LICENSE" "findings survival list differs from LICENSE" "sed -i -E '/^\| C12 \| DECIDED/s/Sections 1, 5, 6, 7, 8, 9, 10, 12, and this section/Sections 1, 6, 7, 8, 9, 10, 11/' docs/legal-review-findings.md"
expect_fail "survival list in the register and findings matches LICENSE" "register survival list differs from LICENSE" "sed -i -E '/^\| C12 \|/s/Sections 1, 5, 6, 7, 8, 9, 10, 12, and this section/Sections 1, 6, 7, 8, 9, 10, 11/' docs/decision-register.md"
expect_fail "documents agree with the LICENSE section count" "a document says LICENSE has 11 sections" "echo 'The LICENSE has 11 sections.' >> docs/faq.md"
expect_fail "no document calls governing law pending" "a document calls governing law pending" "echo 'Governing law is still pending.' >> docs/faq.md"
CR="current verification record is accurate and consistent"
CUR_SHA=97eecad68d7691f2e8b64f708eaf2e0aa3f898f5
CUR_RUN=47441032213
expect_fail "$CR" "duplicate current verification records" "sed -i '0,/^Verified main commit:/s//&\nVerified main commit: `0000000000000000000000000000000000000000` (duplicate)/' docs/change-report.md"
expect_fail "$CR" "missing main SHA in current record" "sed -i '/^Verified main commit:/d' docs/change-report.md"
expect_fail "$CR" "invalid main SHA in current record" "sed -i 's/$CUR_SHA/${CUR_SHA%?}Z/g' docs/change-report.md"
expect_fail "$CR" "missing CI run in current record" "sed -i 's#<https://github.com/segz7448/NASL/actions/runs/$CUR_RUN>##g' docs/change-report.md"
expect_fail "$CR" "invalid CI run in current record" "sed -i 's#actions/runs/$CUR_RUN#actions/runs/123#g' docs/change-report.md"
expect_fail "$CR" "CI run associated with a different commit" "sed -i 's/^| CI commit | \`$CUR_SHA\` |\$/| CI commit | \`aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa\` |/' docs/change-report.md"
expect_fail "$CR" "recorded CI run marked failed" "sed -i 's/^| CI conclusion | Success |\$/| CI conclusion | Failure |/' docs/change-report.md"
expect_fail "$CR" "historical record presented as current (obsolete format)" "echo 'Recorded main commit: 72a13ee8bc27d9c37c4fcc448aec9a64e460b1b9' >> docs/change-report.md"
expect_fail "$CR" "stale main commit asserted without a historical label" "echo 'The main commit: aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa is current.' >> docs/faq.md"
expect_fail "$CR" "current record inconsistent with the changelog" "sed -i 's/^Round 10 (/Round X (/' docs/change-report.md"
expect_fail "$CR" "invalid Required job identity in current record" "sed -i 's/^| Required job | \`validate\` |\$/| Required job | \`build\` |/' docs/change-report.md"
expect_fail "$CR" "CI run URL from a different repository" "sed -i 's#segz7448/NASL/actions/runs/$CUR_RUN#segz7448/OTHER/actions/runs/$CUR_RUN#' docs/change-report.md"
expect_fail "$CR" "bad LICENSE checksum in current record" "sed -i 's/^| LICENSE SHA-256 | \`7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94\` |\$/| LICENSE SHA-256 | \`0000000000000000000000000000000000000000000000000000000000000000\` |/' docs/change-report.md"
expect_fail "$CR" "required row missing from current record" "sed -i '/^| Tracked files |/d' docs/change-report.md"
expect_fail "$CR" "recorded commit missing from the local git history" "git init -q . && git add -A && git -c user.email=t@t -c user.name=t commit -qm init"
expect_fail "$CR" "recorded commit exists but is not an ancestor of HEAD" "git init -q . && git add -A && git -c user.email=t@t -c user.name=t commit -qm init && git checkout -q --orphan other && git -c user.email=t@t -c user.name=t commit -qm other && B=\$(git rev-parse HEAD) && git checkout -q - && sed -i \"s/$CUR_SHA/\$B/g\" docs/change-report.md"
RUNENV="NASL_ONLINE=1 NASL_ONLINE_FIXTURE_DIR=$work/fix"
GOOD_BRANCH='{"commit":{"sha":"97eecad68d7691f2e8b64f708eaf2e0aa3f898f5"}}'
GOOD_RUN='{"id":47441032213,"head_sha":"97eecad68d7691f2e8b64f708eaf2e0aa3f898f5","head_branch":"main","status":"completed","conclusion":"success"}'
expect_fail "$CR" "online: GitHub main head differs from the recorded commit" "mkdir -p "$work/fix" && printf '%s' '{\"commit\":{\"sha\":\"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa\"}}' >"$work/fix/branch.json" && printf '%s' '$GOOD_RUN' >"$work/fix/run.json""
expect_fail "$CR" "online: CI run conclusion failed" "mkdir -p "$work/fix" && printf '%s' '$GOOD_BRANCH' >"$work/fix/branch.json" && printf '%s' '{\"id\":47431880374,\"head_sha\":\"9e77b4cde0303235d10859741c6dc9d4b68f790a\",\"head_branch\":\"main\",\"status\":\"completed\",\"conclusion\":\"failure\"}' >"$work/fix/run.json""
expect_fail "$CR" "online: CI run missing or invalid" "mkdir -p "$work/fix" && printf '%s' '$GOOD_BRANCH' >"$work/fix/branch.json" && printf '%s' '{\"message\":\"Not Found\"}' >"$work/fix/run.json""
expect_pass "online: consistent mocked GitHub responses pass" "mkdir -p "$work/fix" && printf '%s' '$GOOD_BRANCH' >"$work/fix/branch.json" && printf '%s' '$GOOD_RUN' >"$work/fix/run.json""
RUNENV=''
FW="support and enforcement framework is complete and stays within Nova's role"
expect_fail "$FW" "framework loses a required section" "sed -i '/^## 7. Alleged license violations\$/d' docs/support-and-enforcement-framework.md"
expect_fail "$FW" "framework invents a contact address" "echo 'Write to legal@nova.example for help.' >> docs/support-and-enforcement-framework.md"
expect_fail "$FW" "framework claims Nova provides legal representation" "sed -i '0,/does not provide legal representation/s//provides legal representation/' docs/support-and-enforcement-framework.md"
expect_pass "a sentence that governing law is decided is not a pending claim" "echo 'Governing law is Delaware, decided by the owner.' >> docs/faq.md"
expect_fail "repository files are licensed under NASL (C16)" "NOTICE loses the repository files statement" "sed -i 's/licensed under NASL itself/licensed under something/' NOTICE"
expect_fail "repository files are licensed under NASL (C16)" "README calls the decision an unconfirmed default" "sed -i 's/(owner-confirmed 2026-12-04)/(default, not yet confirmed by the owner)/' README.md"
expect_fail "repository files are licensed under NASL (C16)" "register C16 row removed" "sed -i '/^| C16 |/d' docs/decision-register.md"
expect_fail "gate C status agrees with the decision register" "gate C passed while C16 is an unconfirmed default" "sed -i -E '/^\| C16 \|/s/Owner-confirmed 2026-12-04: A\./Default, not yet confirmed by the owner: A./' docs/decision-register.md"
expect_fail "gate C status agrees with the decision register" "gate C passed while a decision is unconfirmed" "sed -i -E '/^\| C13 \|/s/Owner decision\./Not confirmed./' docs/decision-register.md"
expect_fail "release-readiness records the current GitHub settings state" "release-readiness drops the tag ruleset fact" "sed -i 's/No tag ruleset exists/A tag ruleset is set/' docs/release-readiness.md"
expect_fail "release-readiness records the current GitHub settings state" "a document says no rulesets exist as current" "echo 'No rulesets exist on this repository.' >> docs/open-issues.md"
expect_fail "trademark wording is a declaration of rights" "a document says Nova trademarked the names" "echo 'Nova Inc. has trademarked the names.' >> docs/faq.md"
expect_fail "trademark wording is a declaration of rights" "trademark review drops declaration of rights" "sed -i 's/declaration of rights/statement/' docs/trademark-review.md"
expect_pass "a historical settings sentence is not a current claim" "echo 'Historical: earlier in the day no rulesets exist was recorded.' >> docs/faq.md"
expect_fail "logo: valid animated SVG" "logo file removed" "rm assets/nova-inc-logo.svg"
expect_fail "logo: valid animated SVG" "logo gains a script" "sed -i 's#</defs>#<script>alert(1)</script></defs>#' assets/nova-inc-logo.svg"
expect_fail "logo: valid animated SVG" "logo gains an external reference" "sed -i 's#</svg>#<use href=\"https://example.com/x.svg\"/></svg>#' assets/nova-inc-logo.svg"
expect_fail "logo: valid animated SVG" "logo loses its animation" "sed -i 's/@keyframes/@frames/g' assets/nova-inc-logo.svg"
expect_fail "logo: valid animated SVG" "README logo under the title removed" "sed -i '3d' README.md"
expect_fail "logo: valid animated SVG" "README License section loses the logo" "sed -i '/^## License\$/,+2{/<img /d}' README.md"
expect_fail "logo: valid animated SVG" "adopter snippet loses the logo" "sed -i 's#<img[^>]*>##' templates/readme-license-snippet.md"
expect_fail "logo: valid animated SVG" "LICENSE gains image markup" "echo '<img src=\"x.svg\">' >> LICENSE"
expect_fail "logo: valid animated SVG" "NOTICE gains svg markup" "echo '<svg></svg>' >> NOTICE"
expect_fail "logo: valid animated SVG" "branding doc loses the no-registration statement" "sed -i 's/does not claim or imply a trademark registration/is fine/' docs/branding.md"
expect_fail "logo: valid animated SVG" "adoption guide loses the snippet pointer" "sed -i 's#readme-license-snippet.md#x.md#g' docs/adoption-guide.md"
expect_fail "logo: valid animated SVG" "LICENSE loses the required logo URL" "sed -i 's#https://raw.githubusercontent.com/segz7448/NASL/main/assets/nova-inc-logo.svg#REMOVED#' LICENSE"
expect_fail "logo: valid animated SVG" "LICENSE logo condition loses the non-removal wording" "python3 - <<'PY'
import re
s=open('LICENSE',encoding='utf-8').read()
s=re.sub(r'not\s+remove,\s+alter,\s+hide,','remove, alter, hide,',s)
open('LICENSE','w',encoding='utf-8').write(s)
PY"
expect_fail "logo: valid animated SVG" "LICENSE logo condition loses the mandatory wording" "sed -i 's/mandatory condition/voluntary courtesy/' LICENSE"
expect_fail "logo: valid animated SVG" "adoption guide calls the identity display optional" "sed -i 's/## Showing the Nova identity (required)/## Showing the Nova identity (optional)/' docs/adoption-guide.md"
expect_fail "logo: valid animated SVG" "snippet permits removing the logo" "sed -i 's/Do not remove, alter, hide, or replace/You may remove, alter, hide, or replace/' templates/readme-license-snippet.md"
expect_fail "branding tool confirms the README carries the required logo block" "README loses every logo image" "sed -i '/<img src=\"https:\/\/raw.githubusercontent.com/d' README.md"
expect_fail "decision register and findings reconciliation are complete" "decision register loses C17" "sed -i '/^| C17 |/d' docs/decision-register.md"
expect_fail "decision register and findings reconciliation are complete" "decision register loses C18" "sed -i '/^| C18 |/d' docs/decision-register.md"
expect_fail "logo: valid animated SVG" "LICENSE loses the Section 4 display duty" "sed -i 's/You must make the Nova identity display/You may make the Nova identity display/' LICENSE"
expect_fail "logo: valid animated SVG" "credits template loses the logo URL" "sed -i 's#https://raw.githubusercontent.com/segz7448/NASL/main/assets/nova-inc-logo.svg#REMOVED#' templates/nova-identity-credits.txt"
expect_pass "an unrelated image in a document is allowed" "echo '<img src=\"https://example.com/x.png\" alt=\"x\">' >> docs/faq.md"
expect_pass "negated status sentences are not claims" "printf '%s\n' 'The website has not been verified. NASL is not OSI-approved and has no legal approval. Qualified legal review has not been performed.' >> docs/faq.md"
expect_pass "a question about lawyer review is not a claim" "printf '\n## Was it reviewed by a lawyer?\n\nNo.\n' >> docs/faq.md"
expect_pass "lifecycle state names mentioning legal review are not claims" "printf '%s\n' 'Lifecycle states include legally reviewed candidate.' >> docs/versioning.md"
expect_pass "the word company in lower case is not an invented entity" "printf '%s\n' 'Ask the Nova company for details.' >> docs/faq.md"
expect_pass "a new document with a valid link and anchor" "printf '# Extra\n\n[ok](../README.md#contents)\n' > docs/extra.md; sed -i 's/^| \`docs\/faq.md\` |/| \`docs\/extra.md\` | Extra | Yes | VERIFIED | No | Yes | none | test | none |\n| \`docs\/faq.md\` |/' docs/full-repository-audit.md"
expect_pass "workflow gains an extra harmless comment" "sed -i '1i # extra comment' .github/workflows/validate.yml"
expect_pass "the branding doc reworded without pinned phrases" "mut docs/branding.md 'The animated NOVA INC. logo is the visual identity the owner chose for NASL.' 'The animated NOVA INC. logo is the identity the owner picked for the project.'"

# Restoring correct content must pass again.
n=$((n + 1))
fresh
(cd "$work/r" && rm docs/faq.md)
(cd "$here" && cp docs/faq.md "$work/r/docs/faq.md")
if runs_ok; then echo "restored: putting the removed file back passes again"; else echo "RESTORE FAILED"; fail=1; fi

echo
if [ "$fail" -eq 0 ]; then echo "ALL $n VALIDATOR TESTS PASSED"; else echo "SOME VALIDATOR TESTS FAILED"; fi
exit "$fail"
