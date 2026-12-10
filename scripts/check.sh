#!/usr/bin/env bash
# Repository checks. Run before every commit: scripts/check.sh
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$repo"
vic="skills/vic-mode"
failures=0

fail() {
	echo "FAIL $*" >&2
	failures=$((failures + 1))
}

# 1. Each skill's frontmatter names its folder and has a description.
for skill in skills/*/SKILL.md; do
	dir="$(basename "$(dirname "$skill")")"
	name="$(rg -m1 -o --no-filename '^name: *(.+)$' -r '$1' "$skill" || true)"
	[[ "$name" == "$dir" ]] || fail "$skill: frontmatter name '$name' does not match folder '$dir'"
	rg -q '^description: *\S' "$skill" || fail "$skill: missing description"
	# Explicit-only skills also carry the Codex policy that keeps them explicit-only.
	if rg -q '^disable-model-invocation: *true' "$skill"; then
		policy="$(dirname "$skill")/agents/openai.yaml"
		rg -q '^\s+allow_implicit_invocation:\s*false\s*$' "$policy" 2>/dev/null \
			|| fail "$policy: must set policy.allow_implicit_invocation: false"
	fi
done

# 2. The principle index in vic-mode matches the principle-* skills.
indexed="$(rg -o '^- \*\*([a-z0-9-]+)\*\*:' -r '$1' "$vic/SKILL.md" | sort)"
files="$(for d in skills/principle-*/; do d="${d%/}"; echo "${d#skills/principle-}"; done | sort)"
if [[ "$indexed" != "$files" ]]; then
	fail "principle index in $vic/SKILL.md and skills/principle-* differ:"
	diff <(echo "$indexed") <(echo "$files") >&2 || true
fi

# 3. The playbook table in vic-mode matches the playbook files.
listed="$(rg -o '^\| `([a-z0-9-]+)` \|' -r '$1' "$vic/SKILL.md" | sort)"
books="$(fd -e md . "$vic/playbooks" -x basename {} .md | sort)"
if [[ "$listed" != "$books" ]]; then
	fail "playbook table and $vic/playbooks differ:"
	diff <(echo "$listed") <(echo "$books") >&2 || true
fi

# 4. Every bold lowercase name in any skill file is a principle or a skill.
known="$(printf '%s\n%s\n' "$files" "$(for d in skills/*/; do d="${d%/}"; echo "${d#skills/}"; done)")"
while IFS=: read -r file ref; do
	echo "$known" | rg -qx -- "$ref" || fail "$file: **$ref** is neither a principle nor a skill"
done < <(rg -o --no-heading '\*\*([a-z0-9]+(-[a-z0-9]+)*)\*\*' -r '$1' skills || true)

# 5. Relative markdown links resolve.
while IFS=: read -r file target; do
	target="${target%%#*}"
	[[ -z "$target" ]] && continue
	[[ -e "$(dirname "$file")/$target" ]] || fail "$file: broken link to $target"
done < <(rg -o --no-heading '\]\(([^)#][^)]*)\)' -r '$1' -g '*.md' . | rg -v ':(https?|mailto):' || true)

# 6a. Plugin manifests agree: plugin.json (Codex, Antigravity) and .claude-plugin/plugin.json.
for key in name version; do
	a="$(rg -o --no-filename "\"$key\": *\"([^\"]+)\"" -r '$1' plugin.json | head -1)"
	b="$(rg -o --no-filename "\"$key\": *\"([^\"]+)\"" -r '$1' .claude-plugin/plugin.json | head -1)"
	[[ -n "$a" && "$a" == "$b" ]] || fail "plugin $key differs: plugin.json '$a', .claude-plugin/plugin.json '$b'"
done

# 6b. Shipped files changed since origin/main -> the plugin version must change too,
#     or `plugin update` reports "already at the latest version" and skips them.
if base="$(git rev-parse -q --verify origin/main)"; then
	if [[ -n "$(git diff --name-only "$base" -- skills agents)" ]]; then
		old="$(git show "$base:plugin.json" | rg -o '"version": *"([^"]+)"' -r '$1' || true)"
		new="$(rg -o '"version": *"([^"]+)"' -r '$1' plugin.json || true)"
		[[ "$old" != "$new" ]] || fail "skills changed since origin/main; bump the version in both plugin manifests (now $new)"
	fi
fi

# 6c. Scripts run on macOS's bash 3.2 with no GNU coreutils.
rg -n '\b(mapfile|readarray|timeout)\b|declare -A|\$\{[a-z_]+,,\}' scripts/*.sh | rg -v 'bash3-ok' \
	&& fail "scripts use bash 4+ or GNU-only features (see matches above)" # bash3-ok

# 6. Scripts are executable.
for script in scripts/*.sh; do
	[[ -x "$script" ]] || fail "$script is not executable"
done

# 7. Private denylist: strings that must never appear in this public repository.
#    The list lives inside this clone's .git folder, so it is never committed or pushed.
#    One fixed string per line; lines starting with # are comments.
denylist="$(git rev-parse --git-common-dir)/info/vkit-denylist"
if [[ -f "$denylist" ]]; then
	# Scan what could be published: tracked files plus untracked files that are not ignored.
	while IFS= read -r pattern; do
		[[ -z "$pattern" || "$pattern" == \#* ]] && continue
		if hits="$(git ls-files -z --cached --others --exclude-standard | xargs -0 rg -i -F -l -- "$pattern")"; then
			fail "denylisted string found in: $(echo "$hits" | tr '\n' ' ')"
		fi
	done < "$denylist"
else
	echo "note: no denylist at $denylist; skipping the privacy scan" >&2
fi

if ((failures > 0)); then
	echo "$failures check(s) failed" >&2
	exit 1
fi
echo "all checks passed"
