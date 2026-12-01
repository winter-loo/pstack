#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source_dir="$repo_root/plugins/pstack-codex/codex-agents"
target_dir="${CODEX_HOME:-$HOME/.codex}/agents"

mkdir -p "$target_dir"
for source in "$source_dir"/*.toml; do
	target="$target_dir/${source##*/}"
	if [[ -e "$target" || -L "$target" ]]; then
		if ! cmp -s "$source" "$target"; then
			printf 'Keeping customized profile %s (bundled defaults in %s)\n' "$target" "$source"
		fi
		continue
	fi
	cp -n "$source" "$target"
done

printf 'Pstack profiles are available in %s\n' "$target_dir"
printf 'Start a new Codex task to load the profiles.\n'
