# Module 6: What's Next (5 min)

Congratulations — you've installed OpenClaw, connected WhatsApp, used built-in skills, and built your own. Here's where to go from here.

## Share Your Skill on ClawHub

[ClawHub](https://clawhub.com) is the community registry for OpenClaw skills. You can browse, install, and publish skills.

```bash
# Install a skill from ClawHub
openclaw skills install <skill-name>

# Browse available skills
# Visit https://clawhub.com
```

## Connect More Channels

You connected WhatsApp today. OpenClaw supports 15+ channels:

| Channel | Use case |
|---------|----------|
| **Telegram** | Great for bots, rich formatting |
| **Discord** | Team/community servers |
| **Slack** | Workplace integration |
| **Signal** | Privacy-focused messaging |
| **iMessage** | macOS/iOS (via BlueBubbles) |
| **Google Chat** | Google Workspace |
| **MS Teams** | Microsoft 365 |
| **Matrix** | Self-hosted, federated |
| **WebChat** | Already set up — browser-based |

Each channel is a plugin in the `extensions/` directory. Configuration follows the same pattern as WhatsApp.

## Customize Your Agent

### Workspace files

Your agent's personality and behavior are defined in `~/.openclaw/workspace/`:

| File | Purpose |
|------|---------|
| `AGENTS.md` | Operating instructions, rules, priorities |
| `SOUL.md` | Persona, tone, communication style |
| `USER.md` | Your identity — how the agent addresses you |
| `IDENTITY.md` | Agent's name, vibe, emoji |
| `TOOLS.md` | Notes about local tools and conventions |

### Example: Give your agent a name

```bash
cat > ~/.openclaw/workspace/IDENTITY.md << 'EOF'
name: Jarvis
emoji: "🤖"
vibe: helpful, concise, slightly witty
EOF
```

## Explore More Built-in Skills

54 skills ship with OpenClaw. Some highlights:

- **spotify-player** — control Spotify from chat
- **obsidian** — read/write your Obsidian vault
- **notion** — query Notion databases
- **nano-banana-pro** — generate images with Gemini
- **tmux** — manage terminal sessions
- **health-check** — system monitoring

## Set Up Proactive Mode (Heartbeats)

OpenClaw can run tasks proactively on a schedule:

```bash
cat > ~/.openclaw/workspace/HEARTBEAT.md << 'EOF'
- Check my calendar and remind me of upcoming meetings
- Summarize unread messages from priority contacts
EOF
```

Configure the interval in `openclaw.json`:

```json
{
  "agents": {
    "defaults": {
      "heartbeat": { "every": "30m" }
    }
  }
}
```

## Resources

| Resource | Link |
|----------|------|
| Documentation | [docs.openclaw.ai](https://docs.openclaw.ai) |
| GitHub repo | [github.com/openclaw/openclaw](https://github.com/openclaw/openclaw) |
| ClawHub skills | [clawhub.com](https://clawhub.com) |
| Discord community | [discord.gg/clawd](https://discord.gg/clawd) |
| Website | [openclaw.ai](https://openclaw.ai) |

## Thank You

You now know how to:

- Install and run OpenClaw
- Connect messaging channels (WhatsApp)
- Use built-in skills
- Create your own custom skills

Go build something great.
