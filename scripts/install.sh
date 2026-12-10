#!/usr/bin/env bash
# Link every vkit skill into the shared skills folder, then mirror it into each
# harness folder that exists. Safe to rerun. Never replaces a file or a link
# that points somewhere else.
#
# Usage: install.sh [install|uninstall]
#
# VKIT_SKILLS_DIR   shared folder (default ~/.agents/skills; Codex reads it directly)
# VKIT_MIRROR_DIRS  space-separated harness folders (default: Claude Code and Antigravity)
# VKIT_AGENTS_DIR   Claude Code agents folder (default ~/.claude/agents; used only when its parent exists)
set -euo pipefail

action="${1:-install}"
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
shared="${VKIT_SKILLS_DIR:-$HOME/.agents/skills}"
mirrors="${VKIT_MIRROR_DIRS:-$HOME/.claude/skills $HOME/.gemini/config/skills}"
agents="${VKIT_AGENTS_DIR:-$HOME/.claude/agents}"

status=0

link() {
	local target="$1" path="$2"
	if [[ -L "$path" ]]; then
		if [[ "$(readlink "$path")" == "$target" ]]; then
			echo "ok       $path"
		else
			echo "skip     $path (links to $(readlink "$path"))" >&2
			status=1
		fi
	elif [[ -e "$path" ]]; then
		echo "skip     $path (exists and is not a link)" >&2
		status=1
	else
		ln -s "$target" "$path"
		echo "linked   $path -> $target"
	fi
}

unlink_if_ours() {
	local target="$1" path="$2"
	if [[ -L "$path" && "$(readlink "$path")" == "$target" ]]; then
		rm "$path"
		echo "removed  $path"
	fi
}

for dir in "$repo"/skills/*/; do
	name="$(basename "$dir")"
	source_dir="$repo/skills/$name"
	case "$action" in
		install)
			mkdir -p "$shared"
			link "$source_dir" "$shared/$name"
			for m in $mirrors; do
				[[ -d "$m" ]] && link "$shared/$name" "$m/$name"
			done
			;;
		uninstall)
			for m in $mirrors; do
				[[ -d "$m" ]] && unlink_if_ours "$shared/$name" "$m/$name"
			done
			unlink_if_ours "$source_dir" "$shared/$name"
			;;
		*)
			echo "usage: install.sh [install|uninstall]" >&2
			exit 2
			;;
	esac
done

# Claude Code agents. Other harnesses have no agent file vkit ships.
if [[ -d "$(dirname "$agents")" ]]; then
	for file in "$repo"/agents/*.md; do
		[[ -e "$file" ]] || continue
		case "$action" in
			install)
				mkdir -p "$agents"
				link "$file" "$agents/$(basename "$file")"
				;;
			uninstall)
				unlink_if_ours "$file" "$agents/$(basename "$file")"
				;;
		esac
	done
fi

exit "$status"
