#!/usr/bin/env bash
set -euo pipefail

force=0
if [[ "${1:-}" == "--force" ]]; then
  force=1
fi

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
codex_home="${CODEX_HOME:-$HOME/.codex}"
skills_dest="$codex_home/skills"
tools_dest="$codex_home/tools"

mkdir -p "$skills_dest" "$tools_dest"

installed=0
skipped=0

for skill_dir in "$repo_root"/skills/*; do
  [[ -d "$skill_dir" ]] || continue
  skill_name="$(basename "$skill_dir")"
  dest="$skills_dest/$skill_name"

  if [[ -e "$dest" && "$force" != "1" ]]; then
    echo "Skipping existing skill: $skill_name (use --force to overwrite)"
    skipped=$((skipped + 1))
    continue
  fi

  if [[ "$force" == "1" ]]; then
    rsync -a --delete "$skill_dir/" "$dest/"
  else
    rsync -a "$skill_dir/" "$dest/"
  fi

  installed=$((installed + 1))
done

rsync -a "$repo_root/tools/" "$tools_dest/"

echo
echo "Installed skills: $installed"
echo "Skipped existing skills: $skipped"
echo "Tools references synced to: $tools_dest"
echo
echo "Restart Codex to pick up newly installed skills."
