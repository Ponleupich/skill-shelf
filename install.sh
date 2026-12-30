#!/usr/bin/env bash
set -euo pipefail

# skill-shelf installer
# Links skills/ into one or more AI agent skill directories.
# Compatible with macOS default bash (3.2+) and Linux bash.

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$REPO_DIR/skills"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"

MODE="dir"          # "dir" (symlink whole folder) | "skills" (symlink each skill)
TARGETS="antigravity"
DRY_RUN=0
UNINSTALL=0

usage() {
  cat <<'EOF'
Usage: ./install.sh [options]

Options:
  --targets LIST   Comma-separated target tools to link (default: antigravity)
                   Supported: antigravity, claude, codex, cursor, agents, opencode, all
  --mode MODE      "dir"    symlink <target> -> skill-shelf/skills (default)
                   "skills" symlink each skill individually inside <target>
  --dry-run        Show what would be done without making changes
  --uninstall      Remove symlinks that point into this repository
  -h, --help       Show this help message

Examples:
  ./install.sh
  ./install.sh --targets antigravity,claude,codex
  ./install.sh --targets all --mode skills
  ./install.sh --dry-run --targets claude
  ./install.sh --uninstall --targets antigravity
EOF
}

resolve_target_path() {
  case "$1" in
    antigravity) echo "$HOME/.gemini/config/skills" ;;
    claude)      echo "$HOME/.claude/skills" ;;
    codex)       echo "$HOME/.codex/skills" ;;
    cursor)      echo "$HOME/.cursor/skills" ;;
    agents)      echo "$HOME/.agents/skills" ;;
    opencode)    echo "$HOME/.config/opencode/skills" ;;
    *)
      echo "ERROR: Unknown target '$1'." >&2
      echo "Supported: antigravity, claude, codex, cursor, agents, opencode, all" >&2
      exit 1
      ;;
  esac
}

run_cmd() {
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "[dry-run] $*"
  else
    "$@"
  fi
}

link_dir_mode() {
  local name="$1"
  local target="$2"
  local parent
  parent="$(dirname "$target")"

  if [ -L "$target" ]; then
    local current
    current="$(readlink "$target")"
    if [ "$current" = "$SKILLS_DIR" ]; then
      echo "OK   [$name] $target -> $SKILLS_DIR (already linked)"
      return
    fi
    echo "WARN [$name] $target is a symlink to $current; skipping (remove manually to replace)"
    return
  fi

  if [ -e "$target" ]; then
    local backup="${target}.backup.${TIMESTAMP}"
    echo "MOVE [$name] Backing up existing $target -> $backup"
    run_cmd mv "$target" "$backup"
  fi

  run_cmd mkdir -p "$parent"
  echo "LINK [$name] $target -> $SKILLS_DIR"
  run_cmd ln -s "$SKILLS_DIR" "$target"
}

link_skills_mode() {
  local name="$1"
  local target="$2"

  if [ -L "$target" ]; then
    local current
    current="$(readlink "$target")"
    if [ "$current" = "$SKILLS_DIR" ]; then
      echo "OK   [$name] $target is already directory-linked to $SKILLS_DIR"
      return
    fi
  fi

  run_cmd mkdir -p "$target"
  local linked=0 skipped=0 conflicts=0

  for skill_path in "$SKILLS_DIR"/*; do
    [ -d "$skill_path" ] || continue
    local skill_name dest
    skill_name="$(basename "$skill_path")"
    dest="$target/$skill_name"

    if [ -L "$dest" ]; then
      if [ "$(readlink "$dest")" = "$skill_path" ]; then
        skipped=$((skipped + 1))
        continue
      fi
      echo "WARN [$name] $dest points elsewhere ($(readlink "$dest")); skipping"
      conflicts=$((conflicts + 1))
      continue
    fi

    if [ -e "$dest" ]; then
      echo "WARN [$name] $dest already exists and is not a symlink; skipping"
      conflicts=$((conflicts + 1))
      continue
    fi

    run_cmd ln -s "$skill_path" "$dest"
    linked=$((linked + 1))
  done

  echo "DONE [$name] $target: $linked linked, $skipped already linked, $conflicts skipped"
}

uninstall_target() {
  local name="$1"
  local target="$2"

  if [ -L "$target" ]; then
    local current
    current="$(readlink "$target")"
    if [ "$current" = "$SKILLS_DIR" ]; then
      echo "RM   [$name] Removing symlink $target"
      run_cmd rm "$target"
      return
    fi
    echo "SKIP [$name] $target points to $current (not this repo)"
    return
  fi

  if [ -d "$target" ]; then
    local removed=0
    for entry in "$target"/*; do
      [ -L "$entry" ] || continue
      local current
      current="$(readlink "$entry")"
      case "$current" in
        "$SKILLS_DIR"/*)
          run_cmd rm "$entry"
          removed=$((removed + 1))
          ;;
      esac
    done
    echo "DONE [$name] Removed $removed symlink(s) from $target"
  else
    echo "SKIP [$name] $target does not exist"
  fi
}

while [ $# -gt 0 ]; do
  case "$1" in
    --targets)
      [ $# -ge 2 ] || { echo "ERROR: --targets requires an argument" >&2; exit 1; }
      TARGETS="$2"
      shift 2
      ;;
    --mode)
      [ $# -ge 2 ] || { echo "ERROR: --mode requires an argument" >&2; exit 1; }
      MODE="$2"
      shift 2
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --uninstall)
      UNINSTALL=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "ERROR: Unknown option '$1'" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [ "$MODE" != "dir" ] && [ "$MODE" != "skills" ]; then
  echo "ERROR: --mode must be 'dir' or 'skills' (got '$MODE')" >&2
  exit 1
fi

if [ ! -d "$SKILLS_DIR" ]; then
  echo "ERROR: Skills directory not found at $SKILLS_DIR" >&2
  exit 1
fi

if [ "$TARGETS" = "all" ]; then
  TARGETS="antigravity,claude,codex,cursor,agents,opencode"
fi

IFS=',' read -r -a TARGET_LIST <<< "$TARGETS"

for name in "${TARGET_LIST[@]}"; do
  [ -n "$name" ] || continue
  target_path="$(resolve_target_path "$name")"
  if [ "$UNINSTALL" -eq 1 ]; then
    uninstall_target "$name" "$target_path"
  elif [ "$MODE" = "dir" ]; then
    link_dir_mode "$name" "$target_path"
  else
    link_skills_mode "$name" "$target_path"
  fi
done
