# Facilitator Notes

Private notes for running this workshop. Not part of the attendee-facing materials.

## Pre-Flight Checklist (do this the day before)

- [ ] Verify your own OpenClaw installation works end-to-end
- [ ] Test the dad-joke skill on your setup
- [ ] Confirm WhatsApp pairing works (un-pair and re-pair to simulate the attendee experience)
- [ ] Prepare a **shared API key** for attendees who don't have one (Anthropic or OpenAI)
- [ ] Test internet connectivity at the venue (WhatsApp pairing needs internet)
- [ ] Have the GitHub repo URL ready to share (pin it in chat/slide)
- [ ] Ensure venue Wi-Fi doesn't block WebSocket connections (port 18789)
- [ ] Pre-download Node.js 22 installer for offline distribution if Wi-Fi is slow
- [ ] Have a USB drive with the Node.js installer as backup

## What to Prepare

### API Keys

Attendees need at least one LLM provider API key. Options:

1. **Ask attendees to bring their own** (mention in pre-workshop email)
2. **Provide a shared key** for the workshop (set a spend limit, rotate after)
3. **Use a free/trial tier** if available

### Pre-Workshop Email Template

> **Subject: OpenClaw Workshop — What to Bring**
>
> Hi! Looking forward to the workshop tomorrow. Please bring:
>
> - Your laptop (macOS or Linux; Windows users need WSL2)
> - Your phone with WhatsApp installed
> - An API key from Anthropic (https://console.anthropic.com) or OpenAI (https://platform.openai.com) — if you don't have one, we'll provide a shared key
>
> Optional but helpful: install Node.js 22+ before arriving (`node --version` to check)
>
> The workshop repo is at: [YOUR_GITHUB_URL]

## Timing Guide

| Time | Module | Format | Notes |
|------|--------|--------|-------|
| 0:00–0:05 | Welcome | Talk | What is OpenClaw, show a quick demo from your phone |
| 0:05–0:20 | Install | Hands-on | Walk the room, help with PATH issues. This is where most people get stuck |
| 0:20–0:35 | First Chat | Hands-on | Quick wins — everyone should get a response before moving on |
| 0:35–0:50 | WhatsApp | Hands-on | QR pairing is the tricky part — demo it first, then let them try |
| 0:50–1:05 | Run Skills | Hands-on + demo | Weather is the guaranteed win. Demo summarize with a URL |
| 1:05–1:25 | Create Skill | Hands-on | Type along together. Have the solution repo as backup |
| 1:25–1:30 | Wrap-up | Talk | Show ClawHub, point to docs, take questions |

## Module-by-Module Tips

### Module 1: Install

**Common blockers:**
- Node.js not installed or too old — have the installer ready on USB
- `openclaw: command not found` — PATH issue, fix with `export PATH="$(npm config get prefix)/bin:$PATH"`
- Corporate proxy blocking npm — suggest mobile hotspot as workaround
- Gateway port 18789 already in use — `openclaw gateway --port 18790`

**Fallback:** If someone can't install in time, pair them with a neighbor.

### Module 2: First Chat

**Goal:** Everyone gets at least one successful response.

**Demo suggestion:** Ask the agent something fun like "Write a limerick about this workshop" to get a laugh.

### Module 3: WhatsApp

**Demo first:** Show the QR code pairing on the projector with your phone, then let attendees do it.

**Common blockers:**
- QR code expires fast (~60s) — tell them to have their phone ready before generating
- Wrong phone number format — must include `+` and country code
- WhatsApp Business accounts may behave differently — personal accounts work best
- Some phones need camera permission for QR scanning

**Tip:** Have attendees edit `openclaw.json` together. Show the exact JSON on screen.

### Module 4: Run Skills

**Weather is the guaranteed win** — no API key, no setup, always works. Start here.

**Summarize** — works best with a short article URL. Have 2-3 URLs ready:
- A Wikipedia article
- A short blog post
- A YouTube video (if summarize is configured for it)

**GitHub** — only demo this if the majority have `gh` installed. Otherwise skip.

### Module 5: Create a Skill

**This is the highlight.** Walk through it step by step on the projector.

**Approach:**
1. Show the finished skill working first (from your phone via WhatsApp)
2. Then build it together, file by file
3. Let them test immediately after each step

**If someone finishes early:** Challenge them with the "Idea A" extension (topic search).

**If someone is stuck:** The complete solution is in the `skills/dad-joke/` directory of this repo. They can copy it:

```bash
cp -r /path/to/OpenClawDemo/skills/dad-joke ~/.openclaw/workspace/skills/
chmod +x ~/.openclaw/workspace/skills/dad-joke/scripts/joke.sh
```

## Troubleshooting Quick Reference

| Problem | Fix |
|---------|-----|
| `openclaw: command not found` | `export PATH="$(npm config get prefix)/bin:$PATH"` |
| Gateway won't start | `openclaw gateway --port 18789` in foreground to see errors |
| WhatsApp QR expired | Run `openclaw status` for a new one |
| Messages not arriving | Check `allowFrom` has the right number with `+` prefix |
| Skill not loading | Check `SKILL.md` frontmatter YAML is valid |
| Script permission denied | `chmod +x scripts/joke.sh` |
| No LLM response | Verify API key in `openclaw.json` under `models.providers` |
| Slow responses | Check internet; try a faster/cheaper model |

## After the Workshop

- Rotate or revoke any shared API keys
- Share the repo link again in a follow-up message
- Point attendees to the Discord community for ongoing help
