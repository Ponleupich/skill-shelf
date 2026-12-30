# skill-shelf

Shared shelf of AI agent skills synced across machines via Git and symlinks.

## What's Inside

All 46 custom skills live under [`skills/`](skills/):

- **Blender (28):** `blender-addon-development`, `blender-animation`, `blender-asset-qa`, `blender-character-rigging`, `blender-clothing`, `blender-core`, `blender-environment-kits`, `blender-export-pipelines`, `blender-facial-shapekeys`, `blender-game-optimization`, `blender-geometry-nodes`, `blender-hair-grooming`, `blender-hardsurface-modeling`, `blender-lighting-lookdev`, `blender-pbr-materials`, `blender-pipeline-automation`, `blender-rendering`, `blender-retopology-uv`, `blender-scene-setup`, `blender-sculpting`, `blender-simulation`, `blender-stylized-npr`, `blender-texture-baking`, `blender-texturing`, `blender-time-of-day`, `blender-video-editing`, `blender-weather-fx`, `blender-workflow-recipes`
- **DaVinci Resolve (12):** `resolve-audio`, `resolve-color`, `resolve-conform`, `resolve-delivery`, `resolve-edit`, `resolve-fusion`, `resolve-mcp`, `resolve-media-analysis`, `resolve-media-pool`, `resolve-rough-cut`, `resolve-session`, `resolve-tighten-recording`
- **Other (6):** `house-style`, `premiere-pro-mcp`, `release-check`, `reverse-engineer-anything`, `sculta`, `unfair-advantage-prompt-os`

> Built-in Antigravity skills and Marketplace plugin skills are intentionally excluded because the app manages those directly.

## Setup on a New Machine

```bash
git clone https://github.com/Ponleupich/skill-shelf.git ~/skill-shelf
cd ~/skill-shelf
./install.sh
```

By default, `./install.sh` symlinks `~/.gemini/config/skills` -> `~/skill-shelf/skills` (backing up any existing directory with a timestamp instead of deleting it).

### Share Across Multiple Agent Tools

Supported targets: `antigravity`, `claude`, `codex`, `cursor`, `agents`, `opencode`, `all`.

```bash
# Preview changes without modifying anything
./install.sh --dry-run --targets antigravity,claude,codex

# Link Antigravity as a directory, or link every skill individually into multiple tools
./install.sh --targets all --mode skills

# Remove symlinks created by this repo
./install.sh --uninstall --targets antigravity
```

| Target | Path |
| :--- | :--- |
| `antigravity` | `~/.gemini/config/skills` |
| `claude` | `~/.claude/skills` |
| `codex` | `~/.codex/skills` |
| `cursor` | `~/.cursor/skills` |
| `agents` | `~/.agents/skills` |
| `opencode` | `~/.config/opencode/skills` |

## Daily Sync

```bash
# Pull updates from another machine
cd ~/skill-shelf && git pull

# Push new or edited skills
cd ~/skill-shelf
git status
git add -A
git commit -m "Update skills"
git push
```
