# Module 4: Run Existing Skills (15 min)

Skills are modular packages that teach the agent how to do specific things — like checking the weather, summarizing articles, or interacting with GitHub.

OpenClaw ships with **54 bundled skills**. Let's try a few.

## What Is a Skill?

A skill is a directory with a `SKILL.md` file. That file contains:

- **Frontmatter** (YAML) — name, description, requirements
- **Instructions** (Markdown) — what the agent should do and how

Skills are loaded automatically when the agent starts. The agent reads their instructions and knows how to use them.

## Skill 1: Weather (no API key needed)

Send this via WhatsApp (or CLI):

```
What's the weather in Paris?
```

Behind the scenes, the `weather` skill tells the agent to use [wttr.in](https://wttr.in) — a free weather service that needs no API key:

```bash
curl -s "wttr.in/Paris?format=3"
```

Try a few more:

```
What's the forecast for Tokyo this week?
Will it rain in London tomorrow?
```

## Skill 2: Summarize

The `summarize` skill can condense articles, YouTube videos, and more.

Send a URL via WhatsApp:

```
Summarize this: https://en.wikipedia.org/wiki/Artificial_intelligence
```

Or ask it to summarize text you paste directly.

## Skill 3: GitHub (requires `gh` CLI)

If you have the GitHub CLI (`gh`) installed and authenticated:

```
What are my open pull requests?
Show me recent issues in openclaw/openclaw
```

The `github` skill uses `gh` commands under the hood.

> Don't have `gh` installed? That's fine — skip this one. The skill's **gating** mechanism (`requires.bins: ["gh"]`) automatically disables it when the binary isn't found.

## Exploring All Skills

### List bundled skills

```bash
ls /usr/lib/node_modules/openclaw/skills/
# or wherever your global npm modules live:
ls $(npm root -g)/openclaw/skills/
```

### Read a skill's instructions

```bash
cat $(npm root -g)/openclaw/skills/weather/SKILL.md
```

### Some interesting bundled skills to explore

| Skill | What it does | Requires |
|-------|-------------|----------|
| `weather` | Weather forecasts | `curl` |
| `summarize` | Summarize URLs/text | API key (optional) |
| `github` | GitHub issues, PRs, CI | `gh` CLI |
| `spotify-player` | Control Spotify playback | `spotify_player` |
| `obsidian` | Read/write Obsidian vaults | Obsidian vault path |
| `tmux` | Manage tmux sessions | `tmux` |
| `peekaboo` | Inspect/describe images | — |
| `gifgrep` | Search for GIFs | — |

## Key Concept: Skill Gating

Skills declare their requirements in the frontmatter:

```yaml
metadata:
  openclaw:
    requires:
      bins: ["curl"]        # Required CLI tools
      env: ["API_KEY"]      # Required environment variables
      config: ["feature.x"] # Required config flags
    os: ["darwin", "linux"]  # Supported platforms
```

If requirements aren't met, the skill is **silently skipped** — no errors, it just doesn't load. This keeps things clean.

## Key Concept: Skill Precedence

Skills are loaded from multiple locations, highest priority first:

1. **Workspace skills** — `~/.openclaw/workspace/skills/` (your custom skills)
2. **Managed skills** — `~/.openclaw/skills/` (installed from ClawHub)
3. **Bundled skills** — shipped with OpenClaw

A workspace skill with the same name as a bundled skill **overrides** it.

---

**Next:** [Module 5: Create Your Own Skill](05-create-skill.md)
