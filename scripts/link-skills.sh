#!/usr/bin/env bash
# Dev-machine only: symlink this repo's skills, including skills/in-progress/,
# into the global skill folders so edits are live in every project.
# Re-run after adding, renaming, removing or promoting a skill.
# Never overwrites anything it did not create.
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd -P)"
DESTS=("$HOME/.claude/skills" "$HOME/.agents/skills") # Claude Code, Codex

shopt -s nullglob
skills=("$REPO"/skills/*/SKILL.md "$REPO"/skills/in-progress/*/SKILL.md)

dupes="$(for f in "${skills[@]}"; do basename "$(dirname "$f")"; done | sort | uniq -d)"
if [ -n "$dupes" ]; then
  echo "error: skill name used twice: $dupes" >&2
  exit 1
fi

for dest in "${DESTS[@]}"; do
  mkdir -p "$dest"
  case "$(cd "$dest" && pwd -P)/" in
    "$REPO"/*)
      echo "error: $dest resolves into this repo; remove that symlink first." >&2
      exit 1
      ;;
  esac
  echo "$dest"

  # Drop our own links whose skill was renamed, removed or moved.
  for link in "$dest"/*; do
    [ -L "$link" ] || continue
    case "$(readlink "$link")" in
      "$REPO"/skills/*)
        if [ ! -f "$link/SKILL.md" ]; then
          rm "$link"
          echo "  pruned  $(basename "$link")"
        fi
        ;;
    esac
  done

  for skill in "${skills[@]}"; do
    src="$(dirname "$skill")"
    name="$(basename "$src")"
    target="$dest/$name"
    if [ -L "$target" ]; then
      case "$(readlink "$target")" in
        "$REPO"/skills/*) rm "$target" ;;
        *) echo "  SKIPPED $name: links elsewhere ($(readlink "$target"))"; continue ;;
      esac
    elif [ -e "$target" ]; then
      echo "  SKIPPED $name: a real file or folder is already there"
      continue
    fi
    ln -s "$src" "$target"
    echo "  linked  $name"
  done
done
