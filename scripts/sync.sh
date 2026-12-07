#!/usr/bin/env bash
# Rebuilds the pipeline skills from a Knowsis checkout, e.g. scripts/sync.sh ~/synapse.
# The skills' sources live in that repository's skills/ and prompts/; fact-check lives only here.
set -euo pipefail
src="${1:?usage: scripts/sync.sh <path to a Knowsis checkout>}"
here="$(cd "$(dirname "$0")/.." && pwd)"
out="$here/plugins/knowsis/skills"
(cd "$src" && node scripts/build-skills.mjs >/dev/null)
find "$out" -mindepth 1 -maxdepth 1 -type d ! -name fact-check -exec rm -rf {} +
for dir in "$src"/dist/skills/knowsis-*/; do
  name="$(basename "$dir")"
  short="${name#knowsis-}"
  cp -R "$dir" "$out/$short"
  sed -i.bak "s/^name: $name\$/name: $short/" "$out/$short/SKILL.md"
  rm "$out/$short/SKILL.md.bak"
done
# The drama list is CC BY-SA 4.0: its attribution travels with it.
cp "$src/data/dramas/LICENSE.md" "$out/handout/references/episodes-LICENSE.md"
echo "Synced $(ls "$out" | wc -l | tr -d ' ') skills into plugins/knowsis/skills."
