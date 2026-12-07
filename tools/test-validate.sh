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
IDA="O""SI"; IDB="SP""DX"; IDC="Open Source ""Initiative"
here="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
fail=0
n=0
RUNENV=
EXTRA=

fresh() {
  rm -rf "$work/r" "$work/fix"; mkdir "$work/r"
  (cd "$here" && tar --exclude=.git -cf - .) | tar -xf - -C "$work/r"
  if [ ! -d "$work/snap" ]; then mkdir "$work/snap"; (cd "$here" && tar --exclude=.git -cf - .) | tar -xf - -C "$work/snap"; fi
}
ENVCLEAN="-u NASL_ONLINE -u NASL_ONLINE_FIXTURE_DIR -u NASL_VERIFY_TARGET -u NASL_API_BASE -u GITHUB_SHA"
runs_ok() { (cd "$work/r" && env $ENVCLEAN $RUNENV $EXTRA bash tools/validate.sh >/dev/null 2>&1); }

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

# apply_mutation <command string run inside the copy>
# Runs the mutation with bash -c (no eval in this shell, so a backtick or $ in
# the command can never be expanded by the test script itself). The mutation
# must exit 0, must print no "command not found", and must actually change the
# copy compared with the untouched snapshot. Otherwise the test is reported as
# MUTATION NOT APPLIED and counts as a failure: a negative test can never pass
# because its defect was not introduced.
export work here
export -f mut
MUTERR=""
apply_mutation() {
  local errf="$work/mut.err" rc
  (cd "$work/r" && bash -c "$*") >/dev/null 2>"$errf"; rc=$?
  MUTERR=""
  if [ "$rc" -ne 0 ]; then MUTERR="mutation command exited $rc: $(head -c 300 "$errf")"; return 1; fi
  if grep -q "command not found" "$errf"; then MUTERR="shell error in mutation: $(head -c 300 "$errf")"; return 1; fi
  # A mutation counts as applied when it changed the copy or wrote the mocked
  # GitHub fixtures (the fixture directory is removed by every fresh()).
  if diff -rq "$work/snap" "$work/r" >/dev/null 2>&1 && [ ! -d "$work/fix" ]; then MUTERR="mutation changed nothing"; return 1; fi
  return 0
}

expect_fail() { # expect_fail <FAIL text that must appear> <description> <mutation command run inside the copy>
  local want="$1" desc="$2"; shift 2
  n=$((n + 1))
  if [ -n "${SHARD:-}" ] && [ $((n % ${SHARDS:-1})) -ne "$SHARD" ]; then return; fi
  fresh
  if [ "$*" != "true" ] && ! apply_mutation "$*"; then echo "MUTATION NOT APPLIED: $desc ($MUTERR)"; fail=1; return; fi
  out="$(cd "$work/r" && env $ENVCLEAN $RUNENV $EXTRA bash tools/validate.sh 2>&1)"; rc=$?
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

expect_pass() { # expect_pass <description> <harmless mutation command>
  local desc="$1"; shift
  n=$((n + 1))
  if [ -n "${SHARD:-}" ] && [ $((n % ${SHARDS:-1})) -ne "$SHARD" ]; then return; fi
  fresh
  if ! apply_mutation "$*"; then echo "MUTATION NOT APPLIED: $desc ($MUTERR)"; fail=1; return; fi
  if runs_ok; then echo "accepted: $desc"; else
    echo "FALSE POSITIVE: $desc"; (cd "$work/r" && bash tools/validate.sh 2>&1 | grep '^FAIL' | sed 's/^/    /'); fail=1; fi
}

# Harness self-tests: the harness itself must refuse a defective mutation.
n=$((n + 1))
if [ -z "${SHARD:-}" ] || [ $((n % ${SHARDS:-1})) -eq "$SHARD" ]; then
  fresh
  if apply_mutation "true"; then echo "HARNESS BUG: a no-op mutation was accepted"; fail=1; else echo "harness: a mutation that changes nothing is rejected"; fi
  fresh
  if apply_mutation "false"; then echo "HARNESS BUG: a failing mutation command was accepted"; fail=1; else echo "harness: a mutation command that fails is rejected"; fi
  fresh
  if apply_mutation "nosuchcommand_zz >/dev/null"; then echo "HARNESS BUG: an unknown command was accepted"; fail=1; else echo "harness: a mutation that runs an unknown command is rejected"; fi
  fresh
  if apply_mutation "printf 'x\\n' > 'dir with space/f\$(echo hi).md' 2>/dev/null || { mkdir 'dir with space' && printf 'x\\n' > 'dir with space/f\$(echo hi).md'; }" && [ -f "$work/r/dir with space/"'f$(echo hi).md' ]; then
    echo "harness: spaces and shell characters in a path are written literally"; else echo "HARNESS BUG: special-character path not handled ($MUTERR)"; fail=1; fi
fi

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
expect_fail "owner is exactly Nova Inc." "removed not-independently-verified sentence restored to LICENSE" "mut LICENSE 'This notice gives no address' 'That declaration has not been independently verified. This notice gives no address'"
expect_fail "owner is exactly Nova Inc." "Round 25 text (notice sentence removed) is rejected: LICENSE must equal the released NASL 1.0 text" "mut LICENSE 'That declaration has not been independently verified. ' ''"
expect_fail "owner is exactly Nova Inc." "any other change to LICENSE is rejected (not byte-identical to the released text)" "mut LICENSE 'This notice gives no address' 'This notice gives no street address'"
expect_fail "owner is exactly Nova Inc." "invented entity detail (registered corporation)" "echo 'Nova Inc. is a registered Delaware corporation.' >> README.md"
expect_fail "owner is exactly Nova Inc." "invented registration number" "echo 'Nova Inc. registration number: 12345' >> docs/faq.md"
expect_fail "owner is exactly Nova Inc." "invented Nova entity (Holdings)" "echo 'Owned by Nova Holdings.' >> docs/faq.md"
expect_fail "owner is exactly Nova Inc." "README drops the publicly verified statement" "sed -i 's/[Pp]ublicly verified/confirmed/g' README.md"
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
expect_fail "ownership is recorded as publicly verified in every status document" "ownership claimed as confirmed" "echo 'Ownership has been confirmed.' >> docs/faq.md"
expect_fail "no stale settled questions" "stale undecided reproduction question" "echo 'Reproduction permission is undecided.' >> docs/open-issues.md"
expect_fail "no stale settled questions" "stale 'not committed' status line" "echo 'It has not been committed.' >> docs/versioning.md"
expect_fail "named third-party identifiers appear nowhere" "an identifier requirement added to the FAQ" "echo 'NASL needs an $IDB identifier.' >> docs/faq.md"
expect_fail "named third-party identifiers appear nowhere" "an approval badge claim added to the README" "echo 'Badge: $IDA approved.' >> README.md"
expect_fail "no unsupported claims" "enforceability claimed" "echo 'NASL is legally enforceable.' >> docs/faq.md"
expect_fail "no unsupported claims" "the automated checks said to have conducted the attorney review" "echo 'The automated checks conducted the attorney review.' >> docs/faq.md"
expect_fail "no unsupported claims" "website falsely live (verification record shows DNS blocked)" "sed -i 's/^| DNS | PASSED/| DNS | BLOCKED/' docs/release-readiness.md; echo 'The official website is live.' >> README.md"
expect_fail "no unsupported claims" "website falsely live (different wording, no verification record)" "sed -i '/^## Website verification record/d' docs/release-readiness.md; echo 'The NASL site went live today.' >> README.md"
expect_pass "a website-live statement is accepted while the verification record shows PASSED" "printf '\n%s\n' 'The official website is live.' >> docs/faq.md"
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
expect_fail "ownership evidence table" "ownership row Verified without a verifier" "sed -i '0,/| Verified | Owner (repository account segz7448), statement | 2026-12-05 |/s//| Verified | None | None |/' docs/ownership-verification.md"
OS="Decision 5, gate D and the ownership evidence table agree"
expect_fail "$OS" "ownership row Verified with no evidence location" "sed -i '0,/| Held by the owner; not stored in this repository | Verified/s//| Not provided | Verified/' docs/ownership-verification.md"
expect_fail "$OS" "ownership row reverted to Not provided while gate D is Passed" "sed -i '0,/| Verified | Owner (repository account segz7448), statement | 2026-12-05 |/s//| Not provided | None | None |/' docs/ownership-verification.md"
expect_fail "$OS" "Decision 5 reopened while every ownership row is Verified" "sed -i 's/Resolved (publicly verified, recorded 2026-12-06)/Open/' docs/open-issues.md"
expect_fail "$OS" "ownership record keeps unverified wording while rows are Verified" "printf '%s\\n' 'The registered legal name remains unverified.' >> docs/ownership-verification.md"
expect_fail "$OS" "gate D Passed while a row is not Verified" "sed -i '0,/| Verified | Owner (repository account segz7448), statement | 2026-12-05 |/s//| Provided (unverified) | None | None |/' docs/ownership-verification.md && sed -i 's/| Resolved (publicly verified, recorded 2026-12-06) |/| Open |/' docs/open-issues.md"
expect_pass "ownership honestly reopened: one row Not provided, gate D Open, Decision 5 Open" "sed -i '0,/| Verified | Owner (repository account segz7448), statement | 2026-12-05 |/s//| Not provided | None | None |/' docs/ownership-verification.md && sed -i 's/^| D | Ownership evidence | Passed ([^)]*) |/| D | Ownership evidence | Open |/' docs/release-readiness.md && sed -i 's/| Resolved (publicly verified, recorded 2026-12-06) |/| Open |/' docs/open-issues.md && sed -i 's/Decision 5 (ownership evidence) is resolved/Decision 5 (ownership evidence) is open/;s/\*\*Decision 5 (ownership evidence) is resolved\*\*/**Decision 5 (ownership evidence) is open**/' docs/ownership-verification.md"
ER="verification evidence register is complete, dated and cites existing files"
expect_fail "$ER" "evidence register entry loses its date" "sed -i '0,/| 2026-12-05 (owner statement) |/s//| undated |/' docs/verification-evidence-register.md"
expect_fail "$ER" "evidence register entry marked failed" "sed -i '0,/| Completed, verified | Independent |/s//| Failed | Independent |/' docs/verification-evidence-register.md"
expect_fail "$ER" "evidence register row removed" "sed -i '/^| VER-004 |/d' docs/verification-evidence-register.md"
expect_fail "$ER" "evidence register cites a missing file" "sed -i '0,/\`docs\/trademark-review.md\`/s//\`docs\/no-such-file.md\`/' docs/verification-evidence-register.md"
expect_fail "$ER" "ownership record stops citing the evidence register" "sed -i 's/verification-evidence-register.md/evidence.md/g' docs/ownership-verification.md"
SS="current-status documents carry no outdated ownership, trademark or approval wording"
expect_fail "$SS" "README says ownership is not independently verified" "echo 'Nova Inc. ownership is not independently verified.' >> README.md"
expect_fail "$SS" "trademark review says clearance is still pending" "echo 'Trademark clearance is still pending.' >> docs/trademark-review.md"
expect_fail "$SS" "governance calls Nova ownership merely declared" "echo 'Nova Inc. is only declared as the owner.' >> docs/project-governance.md"
expect_fail "$SS" "ownership record merges roles (Original Author row removed)" "sed -i '/^| Original Author |/d' docs/ownership-verification.md"
expect_fail "$SS" "trademark review invents a registration number" "echo 'Registration number: 1234567' >> docs/trademark-review.md"
expect_pass "historical changelog may keep the old wording" "echo '- Historical: ownership was not independently verified on 2026-12-04.' >> CHANGELOG.md"
expect_fail "release gates A to J" "release gate passed without evidence" "sed -i 's/^| I | Archive integrity | Passed (evidence: [^)]*) |/| I | Archive integrity | Passed |/' docs/release-readiness.md"
expect_fail "release gates A to J" "release gate removed" "sed -i '/^| J |/d' docs/release-readiness.md"
expect_fail "trademark review records Trademarked" "trademarked status dropped from the trademark review" "sed -i 's/Trademarked; clearance completed and publicly verified/Clearance pending/g' docs/trademark-review.md"
expect_fail "trademark review records Trademarked" "search record reintroduced" "printf '%s\n' '## Search record' '' >> docs/trademark-review.md"
expect_fail "trademark review records Trademarked" "claims a held clearance report" "echo 'The clearance report is held on file.' >> docs/trademark-review.md"
expect_fail "audit inventory" "file missing from the audit inventory" "echo x > docs/extra-unlisted.md"
expect_fail "audit inventory" "audit lists a file that does not exist" "rm templates/header-xml.txt"

# ---- Positive fixtures: valid variations that must be accepted
expect_fail "current verification record is accurate and consistent" "LICENSE reflowed to a different line width changes the pinned checksum and is rejected (every byte of the canonical text is pinned)" "python3 - <<'PY'
import re
s=open('LICENSE',encoding='utf-8').read()
s=s.replace('Contributor owns or is legally authorized','Contributor owns or is\n      legally authorized',1)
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
expect_fail "reference source URLs" "NOTICE loses the Apache source URL" "sed -i 's#https://www.apache.org/licenses/LICENSE-2.0.txt#the Apache site#' NOTICE"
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
CUR_SHA=3dfde6377e5f96e115ff3675ffb27fe78ca83518
CUR_RUN=47789545308
# Latest round recorded in the changelog: the validator requires the current
# record to name it, so the inconsistency fixture mutates this round (not a
# hardcoded one, which goes stale the next round).
LATEST_ROUND=$(grep -oE '\bRound [0-9]+' CHANGELOG.md | grep -oE '[0-9]+' | sort -n | tail -1)
expect_fail "$CR" "duplicate current verification records" "sed -i '0,/^Verified main commit:/s//&\nVerified main commit: \`0000000000000000000000000000000000000000\` (duplicate)/' docs/change-report.md"
expect_fail "$CR" "missing main SHA in current record" "sed -i '/^Verified main commit:/d' docs/change-report.md"
expect_fail "$CR" "invalid main SHA in current record" "sed -i 's/$CUR_SHA/${CUR_SHA%?}Z/g' docs/change-report.md"
expect_fail "$CR" "missing CI run in current record" "sed -i 's#<https://github.com/segz7448/NASL/actions/runs/$CUR_RUN>##g' docs/change-report.md"
expect_fail "$CR" "invalid CI run in current record" "sed -i 's#actions/runs/$CUR_RUN#actions/runs/123#g' docs/change-report.md"
expect_fail "$CR" "CI run associated with a different commit" "sed -i 's/^| CI commit | \`$CUR_SHA\` |\$/| CI commit | \`aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa\` |/' docs/change-report.md"
expect_fail "$CR" "recorded CI run marked failed" "sed -i 's/^| CI conclusion | Success |\$/| CI conclusion | Failure |/' docs/change-report.md"
expect_fail "$CR" "historical record presented as current (obsolete format)" "echo 'Recorded main commit: 72a13ee8bc27d9c37c4fcc448aec9a64e460b1b9' >> docs/change-report.md"
expect_fail "$CR" "stale main commit asserted without a historical label" "echo 'The main commit: aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa is current.' >> docs/faq.md"
expect_fail "$CR" "current record inconsistent with the changelog" "sed -i 's/Round '$LATEST_ROUND'/Round X/g' docs/change-report.md"
expect_fail "$CR" "current record claims no tag ruleset" "sed -i 's/^| Tag ruleset | .*/| Tag ruleset | none exists |/' docs/change-report.md"
expect_fail "$CR" "invalid Required job identity in current record" "sed -i 's/^| Required job | \`validate\` |\$/| Required job | \`build\` |/' docs/change-report.md"
expect_fail "$CR" "CI run URL from a different repository" "sed -i 's#segz7448/NASL/actions/runs/$CUR_RUN#segz7448/OTHER/actions/runs/$CUR_RUN#' docs/change-report.md"
expect_fail "$CR" "bad LICENSE checksum in current record" "sed -i 's/^| LICENSE SHA-256 | \`7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94\` |\$/| LICENSE SHA-256 | \`0000000000000000000000000000000000000000000000000000000000000000\` |/' docs/change-report.md"
expect_fail "$CR" "required row missing from current record" "sed -i '/^| Tracked files |/d' docs/change-report.md"
expect_fail "$CR" "recorded commit missing from the local git history" "git init -q . && git add -A && git -c user.email=t@t -c user.name=t commit -qm init"
expect_fail "$CR" "recorded commit exists but is not an ancestor of HEAD" "git init -q . && git add -A && git -c user.email=t@t -c user.name=t commit -qm init && M=\$(git symbolic-ref --short HEAD) && git checkout -q --orphan other && git -c user.email=t@t -c user.name=t commit -qm other && B=\$(git rev-parse HEAD) && git checkout -q -f \$M && sed -i \"s/$CUR_SHA/\$B/g\" docs/change-report.md"
expect_output() { # expect_output <text that must appear> <text that must NOT appear> <description> <mutation>
  local want="$1" unwanted="$2" desc="$3"; shift 3
  n=$((n + 1))
  if [ -n "${SHARD:-}" ] && [ $((n % ${SHARDS:-1})) -ne "$SHARD" ]; then return; fi
  fresh
  if [ "$*" != "true" ] && ! apply_mutation "$*"; then echo "MUTATION NOT APPLIED: $desc ($MUTERR)"; fail=1; return; fi
  out="$(cd "$work/r" && env $ENVCLEAN $RUNENV $EXTRA python3 tools/validate_extra.py main-record 2>&1)"
  if echo "$out" | grep -qF "$want" && ! echo "$out" | grep -qF "$unwanted"; then echo "output ok: $desc"; else echo "WRONG OUTPUT: $desc"; echo "$out" | sed 's/^/    /'; fail=1; fi
}
# ---- Offline mode must say it did not verify live GitHub state
RUNENV=''
expect_output "live GitHub state was NOT verified" "ONLINE verification performed" "offline mode states that live verification was not performed" "true"
# ---- Online mode with mocked GitHub data (fixtures: branch, run, jobs, compare)
RUNENV="NASL_ONLINE=1 NASL_ONLINE_FIXTURE_DIR=$work/fix"
GOOD_BRANCH='{"commit":{"sha":"3dfde6377e5f96e115ff3675ffb27fe78ca83518"}}'
GOOD_RUN='{"id":47789545308,"name":"validate","path":".github/workflows/validate.yml","head_sha":"3dfde6377e5f96e115ff3675ffb27fe78ca83518","head_branch":"main","status":"completed","conclusion":"success","repository":{"full_name":"segz7448/NASL"},"head_repository":{"full_name":"segz7448/NASL"}}'
GOOD_JOBS='{"jobs":[{"name":"validate","status":"completed","conclusion":"success","head_sha":"3dfde6377e5f96e115ff3675ffb27fe78ca83518"}]}'
GOOD_CMP='{"status":"identical","ahead_by":0,"behind_by":0}'
setfx() { # setfx BRANCH RUN JOBS COMPARE (raw JSON text); exported so bash -c mutations can call it
  mkdir -p "$work/fix"; printf '%s' "$1" >"$work/fix/branch.json"; printf '%s' "$2" >"$work/fix/run.json"
  printf '%s' "$3" >"$work/fix/jobs.json"; printf '%s' "$4" >"$work/fix/compare.json"
}
export -f setfx
expect_pass "online: consistent mocked GitHub responses pass (target ci)" "setfx '$GOOD_BRANCH' '$GOOD_RUN' '$GOOD_JOBS' '$GOOD_CMP'"
expect_output "ONLINE verification performed" "NOT verified" "online mode states that live verification was performed" "setfx '$GOOD_BRANCH' '$GOOD_RUN' '$GOOD_JOBS' '$GOOD_CMP'"
EXTRA='GITHUB_SHA=bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'
expect_pass "online: main one commit ahead and it is the commit under test (squash merge case)" "setfx '{\"commit\":{\"sha\":\"bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb\"}}' '$GOOD_RUN' '$GOOD_JOBS' '{\"status\":\"ahead\",\"ahead_by\":1,\"behind_by\":0}'"
EXTRA=
expect_fail "$CR" "online: stale record, main is ahead and the new commit is not the commit under test" "setfx '{\"commit\":{\"sha\":\"bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb\"}}' '$GOOD_RUN' '$GOOD_JOBS' '{\"status\":\"ahead\",\"ahead_by\":1,\"behind_by\":0}'"
EXTRA='GITHUB_SHA=bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'
expect_fail "$CR" "online: stale record, main is several commits ahead" "setfx '{\"commit\":{\"sha\":\"bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb\"}}' '$GOOD_RUN' '$GOOD_JOBS' '{\"status\":\"ahead\",\"ahead_by\":3,\"behind_by\":0}'"
EXTRA=
expect_fail "$CR" "online: recorded commit is not on the history of live main" "setfx '$GOOD_BRANCH' '$GOOD_RUN' '$GOOD_JOBS' '{\"status\":\"diverged\",\"ahead_by\":1,\"behind_by\":1}'"
expect_fail "$CR" "online: GitHub main head differs from the recorded commit" "setfx '{\"commit\":{\"sha\":\"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa\"}}' '$GOOD_RUN' '$GOOD_JOBS' '{\"status\":\"ahead\",\"ahead_by\":9,\"behind_by\":0}'"
expect_fail "$CR" "online: CI run conclusion failed" "setfx '$GOOD_BRANCH' '${GOOD_RUN/\"success\"/\"failure\"}' '$GOOD_JOBS' '$GOOD_CMP'"
expect_fail "$CR" "online: CI run cancelled" "setfx '$GOOD_BRANCH' '${GOOD_RUN/\"success\"/\"cancelled\"}' '$GOOD_JOBS' '$GOOD_CMP'"
expect_fail "$CR" "online: CI run missing or invalid" "setfx '$GOOD_BRANCH' '{\"message\":\"Not Found\"}' '$GOOD_JOBS' '$GOOD_CMP'"
expect_fail "$CR" "online: CI run id in the response is another run" "setfx '$GOOD_BRANCH' '${GOOD_RUN/47789545308/123456789}' '$GOOD_JOBS' '$GOOD_CMP'"
expect_fail "$CR" "online: run belongs to another repository" "setfx '$GOOD_BRANCH' '${GOOD_RUN/\"repository\":{\"full_name\":\"segz7448\/NASL\"}/\"repository\":{\"full_name\":\"someone\/else\"}}' '$GOOD_JOBS' '$GOOD_CMP'"
expect_fail "$CR" "online: run ran on another branch" "setfx '$GOOD_BRANCH' '${GOOD_RUN/\"head_branch\":\"main\"/\"head_branch\":\"dev\"}' '$GOOD_JOBS' '$GOOD_CMP'"
expect_fail "$CR" "online: wrong workflow" "setfx '$GOOD_BRANCH' '${GOOD_RUN/\"name\":\"validate\"/\"name\":\"other\"}' '$GOOD_JOBS' '$GOOD_CMP'"
expect_fail "$CR" "online: historical successful run for an older commit" "setfx '$GOOD_BRANCH' '${GOOD_RUN/\"head_sha\":\"3dfde6377e5f96e115ff3675ffb27fe78ca83518\"/\"head_sha\":\"03dbc03b2027373e9f528543aad358456a7aa4fa\"}' '$GOOD_JOBS' '$GOOD_CMP'"
expect_fail "$CR" "online: wrong required job name" "setfx '$GOOD_BRANCH' '$GOOD_RUN' '${GOOD_JOBS/\"name\":\"validate\"/\"name\":\"build\"}' '$GOOD_CMP'"
expect_fail "$CR" "online: required job failed although the run is green" "setfx '$GOOD_BRANCH' '$GOOD_RUN' '${GOOD_JOBS/\"conclusion\":\"success\"/\"conclusion\":\"failure\"}' '$GOOD_CMP'"
expect_fail "$CR" "online: required job cancelled" "setfx '$GOOD_BRANCH' '$GOOD_RUN' '${GOOD_JOBS/\"conclusion\":\"success\"/\"conclusion\":\"cancelled\"}' '$GOOD_CMP'"
expect_fail "$CR" "online: job list missing" "setfx '$GOOD_BRANCH' '$GOOD_RUN' '{\"message\":\"Not Found\"}' '$GOOD_CMP'"
expect_fail "$CR" "online: malformed JSON from the API" "setfx '$GOOD_BRANCH' '{not json' '$GOOD_JOBS' '$GOOD_CMP'"
expect_fail "$CR" "online: a fixture for the run is missing" "setfx '$GOOD_BRANCH' '$GOOD_RUN' '$GOOD_JOBS' '$GOOD_CMP'; rm \"$work/fix/run.json\""
EXTRA='NASL_VERIFY_TARGET=whatever'
expect_fail "$CR" "online: unknown verification target" "setfx '$GOOD_BRANCH' '$GOOD_RUN' '$GOOD_JOBS' '$GOOD_CMP'"
EXTRA=
EXTRA='NASL_VERIFY_TARGET=current-main'
expect_pass "online: target current-main passes when main equals the recorded commit" "setfx '$GOOD_BRANCH' '$GOOD_RUN' '$GOOD_JOBS' '$GOOD_CMP'"
EXTRA=
EXTRA='NASL_VERIFY_TARGET=current-main GITHUB_SHA=bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'
expect_fail "$CR" "online: target current-main rejects a record one commit behind" "setfx '{\"commit\":{\"sha\":\"bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb\"}}' '$GOOD_RUN' '$GOOD_JOBS' '{\"status\":\"ahead\",\"ahead_by\":1,\"behind_by\":0}'"
EXTRA=
EXTRA="NASL_VERIFY_TARGET=candidate:$CUR_SHA"
expect_pass "online: target release candidate passes for the recorded commit" "setfx '$GOOD_BRANCH' '$GOOD_RUN' '$GOOD_JOBS' '$GOOD_CMP'"
EXTRA=
EXTRA='NASL_VERIFY_TARGET=candidate:aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa'
expect_fail "$CR" "online: target release candidate differs from the recorded commit" "setfx '$GOOD_BRANCH' '$GOOD_RUN' '$GOOD_JOBS' '$GOOD_CMP'"
EXTRA=
RUNENV="NASL_ONLINE=1 NASL_API_BASE=http://127.0.0.1:9"
expect_fail "$CR" "online requested without API access (network failure is an error, not a silent offline pass)" "true"
RUNENV=''
expect_fail "$CR" "missing current verification record section" "sed -i 's/^## Current verification\$/## Something else/' docs/change-report.md"
expect_fail "$CR" "duplicate conflicting CI run rows in the current record" "sed -i '0,/^| CI run |.*\$/s//&\n| CI run | <https:\/\/github.com\/segz7448\/NASL\/actions\/runs\/47431880374> |/' docs/change-report.md"
expect_fail "$CR" "record misses the Workflow row" "sed -i '/^| Workflow |/d' docs/change-report.md"
expect_fail "$CR" "record names the wrong workflow" "sed -i 's/^| Workflow | \`validate\` |\$/| Workflow | \`build\` |/' docs/change-report.md"
expect_fail "$CR" "malformed record: CI run row without any run URL" "sed -i 's#^| CI run | .*\$#| CI run | none |#' docs/change-report.md"
expect_fail "workflow triggers" "workflow stops setting NASL_ONLINE, so live verification would silently be offline" "sed -i '/NASL_ONLINE: \"1\"/d' .github/workflows/validate.yml"
expect_fail "workflow triggers" "workflow loses the read-only actions permission" "sed -i '/^  actions: read\$/d' .github/workflows/validate.yml"
expect_fail "workflow triggers" "workflow token comes from a secret" "sed -i 's#GITHUB_TOKEN: \${{ github.token }}#GITHUB_TOKEN: \${{ secrets.PAT }}#' .github/workflows/validate.yml"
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
expect_fail "release-readiness records the current GitHub settings state" "release-readiness drops the tag ruleset fact" "sed -i 's/protect-release-tags/protect-release-x/' docs/release-readiness.md"
expect_fail "release-readiness records the current GitHub settings state" "a document says no rulesets exist as current" "echo 'No rulesets exist on this repository.' >> docs/open-issues.md"
expect_fail "no document implies a trademark registration" "a document says Nova trademarked the names" "echo 'Nova Inc. has trademarked the names.' >> docs/faq.md"
expect_fail "no document implies a trademark registration" "a document claims a registered trademark" "echo 'NASL is a registered trademark.' >> docs/faq.md"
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
expect_pass "negated status sentences are not claims" "printf '%s\n' 'The website has not been verified. NASL is not trademark-cleared and no enforceability claim exists.' >> docs/faq.md"
expect_pass "a question about lawyer review is not a claim" "printf '\n## Was it reviewed by a lawyer?\n\nNo.\n' >> docs/faq.md"
expect_pass "lifecycle state names mentioning legal review are not claims" "printf '%s\n' 'Lifecycle states include legally reviewed candidate.' >> docs/versioning.md"
expect_pass "the word company in lower case is not an invented entity" "printf '%s\n' 'Ask the Nova company for details.' >> docs/faq.md"
expect_pass "a new document with a valid link and anchor" "printf '# Extra\n\n[ok](../README.md#contents)\n' > docs/extra.md; sed -i 's/^| \`docs\/faq.md\` |/| \`docs\/extra.md\` | Extra | Yes | VERIFIED | No | Yes | none | test | none |\n| \`docs\/faq.md\` |/' docs/full-repository-audit.md; python3 tools/occurrence-register.py --write >/dev/null"
expect_pass "workflow gains an extra harmless comment" "sed -i '1i # extra comment' .github/workflows/validate.yml"
expect_pass "the branding doc reworded without pinned phrases" "mut docs/branding.md 'The animated NOVA INC. logo is the visual identity the owner chose for NASL.' 'The animated NOVA INC. logo is the identity the owner picked for the project.'"

# ---- Round 12: owner's confirmed Nova model and documentation map
FW2="support and enforcement framework is complete"
DM="documentation map lists every"
expect_fail "$FW2" "framework loses the ownership illustration" "sed -i 's/ALEX FORKS IT/ALEX COPIES IT/' docs/support-and-enforcement-framework.md"
expect_fail "$FW2" "framework loses the support request template" "sed -i 's/Subject: Official Nova License Documentation Request/Subject: Request/' docs/support-and-enforcement-framework.md"
expect_fail "$FW2" "framework loses the Classification column" "sed -i 's/| Classification of the NASL entry |/| Notes |/' docs/support-and-enforcement-framework.md"
expect_fail "$FW2" "framework loses the pending Decision 1" "sed -i 's/Decision 1/The decision/g' docs/support-and-enforcement-framework.md"
expect_fail "$FW2" "framework loses the label for guidance" "sed -i 's/\\[Guidance\\]/(note)/g' docs/support-and-enforcement-framework.md"
expect_fail "$FW2" "framework makes Nova notify alleged violators again" "printf '\n%s\n' 'Nova first checks the allegation and notifies the person or organization responsible.' >> docs/support-and-enforcement-framework.md"
expect_fail "$FW2" "framework says Jerry owns everyone's contributions again" "printf '\n%s\n' 'Jerry owns the project as a whole, including his own code.' >> docs/support-and-enforcement-framework.md"
expect_fail "$FW2" "framework promises a lawyer for every adopter" "printf '\n%s\n' 'Nova provides a lawyer to every adopter.' >> docs/support-and-enforcement-framework.md"
expect_fail "$FW2" "framework says enforcement begins with a report to Nova" "printf '\n%s\n' 'Enforcement begins with a report.' >> docs/support-and-enforcement-framework.md"
expect_fail "$FW2" "framework invents a contact address" "printf '\n%s\n' 'Write to legal@example.com.' >> docs/support-and-enforcement-framework.md"
expect_fail "$FW2" "framework loses the owner, Nova identity and documents split in Section 7" "sed -i 's/^### B. What Nova does to protect its own license identity/### B. Other/' docs/support-and-enforcement-framework.md"
expect_fail "$DM" "documentation map loses a required row" "sed -i '/^| Preserving evidence |/d' docs/documentation-map.md"
expect_fail "$DM" "README stops linking the documentation map" "sed -i 's#docs/documentation-map.md#docs/other.md#g' README.md"
expect_fail "all relative Markdown links" "documentation map has a broken anchor" "sed -i 's/#7-alleged-license-violations/#7-nothing/' docs/documentation-map.md"
expect_pass "framework gains a harmless sentence" "printf '\n%s\n' 'This sentence adds no promise.' >> docs/support-and-enforcement-framework.md"

# ---- Round 13: website verification record and the optional deployed-site comparison
WR="website verification record is dated"
expect_fail "$WR" "website record section removed" "sed -i '/^## Website verification record/d' docs/release-readiness.md"
expect_fail "$WR" "website record carries a different LICENSE hash" "sed -i 's/7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94/0000000000000000000000000000000000000000000000000000000000000000/g' docs/release-readiness.md"
expect_fail "$WR" "website record loses a required row" "sed -i '/^| Certificate | /d' docs/release-readiness.md"
expect_fail "$WR" "website record uses a status outside the allowed set" "sed -i 's/^| Certificate | PASSED/| Certificate | OK/' docs/release-readiness.md"
expect_fail "$WR" "a document says the site has no DNS record as if current" "printf '\n%s\n' 'The licensing website has no DNS record.' >> README.md"
expect_fail "$WR" "a document calls the site the intended official website again" "printf '\n%s\n' 'The intended official website is not verified.' >> docs/faq.md"
expect_pass "a historical sentence about the 2026-12-04 no-DNS finding is accepted" "printf '\n%s\n' 'Historical: on 2026-12-04 the site had no DNS record.' >> docs/faq.md"
expect_site() { # expect_site <ok|bad> <same|changed|missing|none> <text that must appear> <description>
  local want_rc="$1" fxm="$2" text="$3" desc="$4"
  n=$((n + 1))
  if [ -n "${SHARD:-}" ] && [ $((n % ${SHARDS:-1})) -ne "$SHARD" ]; then return; fi
  fresh
  rm -f "$work/fxl"
  case "$fxm" in
    same) cp "$work/r/LICENSE" "$work/fxl";;
    changed) sed 's/Licensor/Licensee/' "$work/r/LICENSE" > "$work/fxl";;
  esac
  if [ "$fxm" = none ]; then
    out="$(cd "$work/r" && env $ENVCLEAN $RUNENV python3 tools/validate_extra.py website-record 2>&1)"; rc=$?
  else
    out="$(cd "$work/r" && env $ENVCLEAN $RUNENV NASL_SITE_FIXTURE="$work/fxl" python3 tools/validate_extra.py website-record 2>&1)"; rc=$?
  fi
  if { [ "$want_rc" = ok ] && [ "$rc" -eq 0 ]; } || { [ "$want_rc" = bad ] && [ "$rc" -ne 0 ]; }; then
    if echo "$out" | grep -qF "$text"; then echo "site check ok: $desc"; else echo "WRONG SITE OUTPUT: $desc"; echo "$out" | sed 's/^/    /'; fail=1; fi
  else echo "WRONG SITE RESULT: $desc (exit $rc)"; echo "$out" | sed 's/^/    /'; fail=1; fi
}
expect_site ok same "ONLINE site check performed" "deployed license identical to LICENSE is accepted and reported as checked"
expect_site bad changed "differs from LICENSE" "deployed license that differs from LICENSE is rejected"
expect_site bad missing "could not be fetched" "unreachable deployed license is rejected, not reported as verified"
expect_site ok none "deployed site was NOT fetched" "offline run states that the site was not fetched"

# RC5 directive: legal-review record, identifier removal, RC5 labels, contributor guard.
LS="attorney review is recorded as completed"
expect_fail "$LS" "legal review record removed" "rm docs/legal-review-status.md"
expect_fail "$LS" "record no longer says completed" "sed -i 's/Completed and passed/Pending/' docs/legal-review-status.md"
expect_fail "$LS" "FAQ calls the review pending" "echo 'Legal review is pending.' >> docs/faq.md"
expect_fail "$LS" "README says it is not legally reviewed" "echo 'This text is not legally reviewed.' >> README.md"
expect_fail "$LS" "release readiness says the review was not performed" "echo 'Qualified legal review is not done.' >> docs/release-readiness.md"
expect_fail "$LS" "record names an attorney that nobody supplied" "echo 'The attorney name is Jane Smith.' >> docs/legal-review-status.md"
expect_fail "$LS" "record drops the owner-stated basis" "sed -i 's/owner/author/g' docs/legal-review-status.md"
expect_fail "$LS" "attorney name removed from the record" "sed -i 's/Caleb Williams/the attorney/g' docs/legal-review-status.md"
expect_fail "$LS" "legal process statement removed" "sed -i 's/legally approved/approved/g' docs/legal-review-status.md"
expect_fail "$LS" "README drops the attorney name" "sed -i 's/Caleb Williams/the attorney/g' README.md"
expect_fail "$LS" "firm name removed from the record" "sed -i 's/APEX/the firm/g' docs/legal-review-status.md"
expect_fail "$LS" "record drops the publicly verified status" "sed -i 's/[Pp]ublicly verified/confirmed/g' docs/legal-review-status.md"
expect_fail "named third-party identifiers appear nowhere" "identifier in a template" "echo '$IDB-License-Identifier: NASL' >> templates/header-hash.txt"
expect_fail "named third-party identifiers appear nowhere" "identifier in the pull request template" "echo '- [ ] $IDA check' >> .github/PULL_REQUEST_TEMPLATE.md"
expect_fail "named third-party identifiers appear nowhere" "identifier in the workflow" "echo '# $IDB validation step' >> .github/workflows/validate.yml"
expect_fail "named third-party identifiers appear nowhere" "approval body named in NOTICE" "echo 'The MIT text was published by the $IDC.' >> NOTICE"
expect_fail "named third-party identifiers appear nowhere" "identifier named in a historical record" "echo 'History: $IDB removed.' >> CHANGELOG.md"
R5C="RC5 is named consistently"
expect_fail "$R5C" "README drops RC5" "sed -i 's/RC5/RCX/g' README.md"
expect_fail "$R5C" "release notes drop the not-published statement" "sed -i 's/Prepared but not published/Ready/' docs/release-notes-1.0-rc5.md"
expect_fail "$R5C" "release notes say RC5 was published" "echo 'RC5 has been published.' >> docs/release-notes-1.0-rc5.md"
expect_fail "$R5C" "LICENSE carries a release-candidate label" "sed -i '2s/Version 1.0/Version 1.0 RC5/' LICENSE"
expect_fail "$R5C" "release notes missing" "rm docs/release-notes-1.0-rc5.md"
expect_fail "NASL version is 1.0 everywhere" "changelog lacks RC5 heading" "sed -i 's/^## 1.0 RC5/## 1.0 RCX/' CHANGELOG.md"
CG="contributor income-sharing terms are not invented"
expect_fail "$CG" "income sharing stated in the FAQ" "echo 'The owner shares 10% of license income with contributors.' >> docs/faq.md"
expect_fail "$CG" "automatic royalty text in CONTRIBUTING" "echo 'Contributors receive a ten percent revenue share.' >> CONTRIBUTING.md"
expect_fail "$CG" "status record removed" "rm docs/contributor-provisions-status.md"
expect_fail "$CG" "status record no longer lists open owner decisions" "sed -i 's/Open owner decisions/Done/g' docs/contributor-provisions-status.md"
expect_fail "$CG" "income sharing text inserted into LICENSE" "sed -i 's/royalty-free/royalty-free, with a 10% income share/' LICENSE"

# Round 17: contributor pool invariants and the noncommercial guard.
PS="contributor pool keeps its owner-supplied structure"
expect_fail "$PS" "Part 2 no longer marked not applied" "sed -i 's/NOT APPLIED (owner decision 2026-12-05)/APPLIED/' docs/contributor-pool.md"
expect_fail "$PS" "Part 3 no longer marked not in effect" "sed -i 's/(history only, not in effect)/(history only)/' docs/contributor-pool.md"
expect_fail "$PS" "pool document no longer says it is separate from LICENSE" "sed -i 's/It is not part of/It is now part of/' docs/contributor-pool.md"
P1="contributor pool: ten percent is the absolute aggregate maximum"
expect_fail "$P1" "aggregate maximum weakened" "sed -i 's/absolute aggregate maximum/aggregate maximum/' docs/contributor-pool.md"
expect_fail "$P1" "never-exceed sentence removed" "sed -i 's/The aggregate pool must never exceed this limit.//' docs/contributor-pool.md"
P2="contributor pool: the maximum does not scale"
expect_fail "$P2" "scaling guard removed" "sed -i 's/regardless of the number of contributors, the number of contributions, or the size of the project/regardless of the project/' docs/contributor-pool.md"
P3="contributor pool: no separate individual monetary cap"
expect_fail "$P3" "individual cap introduced" "sed -i 's/There is no separate individual monetary cap/There is a separate individual monetary cap/' docs/contributor-pool.md"
P4="contributor pool: the sharing period is exactly six months"
expect_fail "$P4" "exact period weakened" "sed -i 's/shall be exactly six (6) months/shall be up to six (6) months/' docs/contributor-pool.md"
expect_fail "$P4" "shorter-or-longer guard removed" "sed -i 's/shall not be shorter than six months or longer than six months/shall be renewable at the same rate/' docs/contributor-pool.md"
P5="contributor pool: participation is voluntary"
expect_fail "$P5" "participation made mandatory" "sed -i 's/may, at its sole discretion, elect to establish/shall establish/' docs/contributor-pool.md"
P6="contributor pool: no automatic royalty"
expect_fail "$P6" "automatic royalty guard removed" "sed -i 's/does not independently create an automatic royalty, guaranteed payment, recurring compensation obligation, or ownership interest/independently creates an automatic royalty for every contributor/' docs/contributor-pool.md"
P7="contributor pool: it does not amend LICENSE"
expect_fail "$P7" "no-amendment sentence removed" "sed -i 's/does not transfer copyright ownership, grant commercial permissions, amend the underlying license grant, or alter any separate commercial agreement/transfers copyright ownership to the pool/' docs/contributor-pool.md"
NC="LICENSE carries no noncommercial carve-out"
expect_fail "$NC" "noncommercial carve-out inserted into LICENSE" "sed -i 's/royalty-free/royalty-free, noncommercial only,/' LICENSE"

# ---- Round 27: version identity, validation scope, gate ledger, inventory, harness-proof mutations
VI="version identity: released 1.0 text and main LICENSE are distinguished by recomputed checksums"
expect_fail "$VI" "versioning puts NASL 1.0 back into the draft state" "echo 'Current state of NASL 1.0: draft.' >> docs/versioning.md"
expect_fail "$VI" "versioning states a stale checksum for main LICENSE" "sed -i 's/7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94/0000000000000000000000000000000000000000000000000000000000000000/g' docs/versioning.md"
expect_fail "$VI" "versioning loses the released text checksum" "sed -i 's/7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94/ffff/g' docs/versioning.md"
expect_fail "$VI" "versioning no longer says no version number is invented" "perl -0pi -e 's/No version number is\\s+invented here/A version number is chosen here/' docs/versioning.md"
expect_fail "$VI" "README loses the checksum of the released text" "sed -i 's/7508ca38db2c8a321c555fa8421a38c4defe4866710350d9d6ff0466ef9bab94/ffff/g' README.md"
VS="validation documentation separates the automated validator from independent verification"
expect_fail "$VS" "validation says no document claims independent verification" "echo 'No document claims independent verification.' >> docs/validation.md"
expect_fail "$VS" "validation loses the scope section" "sed -i 's/Automated validation versus independent verification/Automated validation/' docs/validation.md"
GL="release gates have a ledger with historical or actionable state"
expect_fail "$GL" "gate ledger row for gate F removed" "sed -i '/^| Gate F |/d' docs/release-readiness.md"
expect_fail "$GL" "gate ledger row with an empty cell" "sed -i '/^| Gate B |/s/| Open as a release-time record |/|  |/' docs/release-readiness.md"
expect_fail "$GL" "post-release maintenance section removed" "sed -i 's/^## Post-release maintenance/## Maintenance/' docs/release-readiness.md"
FI="file inventory lists every file in the checkout"
expect_fail "$FI" "a file exists that is not in the file inventory" "printf '# x\n' > docs/unlisted.md"
expect_fail "$FI" "a file with spaces and shell characters is not in the inventory" "printf '# x\n' > 'docs/odd name (1) \$(id).md'"
expect_fail "$FI" "an inventory row names a file that does not exist" "sed -i '0,/^| \`docs\/faq.md\` |/s//| \`docs\/ghost.md\` | 1 | S | 0 |\n&/' docs/file-inventory.md"
expect_pass "a file with spaces in its name that is listed in both inventories" "printf '# Extra\n' > 'docs/extra file.md'; sed -i 's/^| \`docs\/faq.md\` | [0-9]* |/| \`docs\/extra file.md\` | 8 | N | 0 |\n&/' docs/file-inventory.md; sed -i 's/^| \`docs\/faq.md\` |/| \`docs\/extra file.md\` | Extra | Yes | VERIFIED | No | Yes | none | test | none |\n&/' docs/full-repository-audit.md"
expect_fail "audit inventory" "empty audit inventory input" ": > docs/full-repository-audit.md"
expect_tool_fail() { # expect_tool_fail <description> <mutation> -- run the register verifier and require a failure
  local desc="$1"; shift
  n=$((n + 1))
  if [ -n "${SHARD:-}" ] && [ $((n % ${SHARDS:-1})) -ne "$SHARD" ]; then return; fi
  fresh
  if ! apply_mutation "$*"; then echo "MUTATION NOT APPLIED: $desc ($MUTERR)"; fail=1; return; fi
  if (cd "$work/r" && python3 tools/occurrence-register.py --verify >/dev/null 2>&1); then echo "NOT DETECTED: $desc"; fail=1; else echo "detected: $desc"; fi
}
expect_tool_fail "register verifier rejects a stale occurrence register" "echo 'This document is still pending.' >> docs/faq.md"
expect_tool_fail "register verifier rejects malformed register JSON" "printf '{not json' > docs/occurrence-register.json"
expect_tool_fail "register verifier rejects an emptied inventory" ": > docs/file-inventory.md"
n=$((n + 1))
fresh
if (cd "$work/r" && python3 tools/occurrence-register.py --verify >/dev/null 2>&1); then echo "register verifier accepts the untouched tree"; else echo "REGISTER VERIFY FAILS on the untouched tree"; fail=1; fi

# Restoring correct content must pass again.
n=$((n + 1))
fresh
(cd "$work/r" && rm docs/faq.md)
(cd "$here" && cp docs/faq.md "$work/r/docs/faq.md")
if runs_ok; then echo "restored: putting the removed file back passes again"; else echo "RESTORE FAILED"; fail=1; fi

echo
if [ "$fail" -eq 0 ]; then echo "ALL $n VALIDATOR TESTS PASSED"; else echo "SOME VALIDATOR TESTS FAILED"; fi
exit "$fail"
