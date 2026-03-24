# Module 5: Create Your Own Skill (20 min)

Time to build something. You'll create a **"dad-joke" skill** that fetches random programming dad jokes. By the end, you'll be able to ask your AI for a joke over WhatsApp and get one instantly.

## The Plan

We'll create:
1. A `SKILL.md` file — instructions for the agent
2. A `joke.sh` script — fetches a joke from a free API

The skill will use the [icanhazdadjoke](https://icanhazdadjoke.com) API — free, no API key needed.

## Step 1 — Create the Skill Directory

```bash
mkdir -p ~/.openclaw/workspace/skills/dad-joke/scripts
```

This puts the skill in the **workspace** directory, which has the highest loading priority.

## Step 2 — Create the SKILL.md

```bash
nano ~/.openclaw/workspace/skills/dad-joke/SKILL.md
```

Paste this content:

```markdown
---
name: dad-joke
description: Tell a random dad joke or programming joke on demand.
metadata:
  openclaw:
    requires:
      bins: ["curl"]
---

# Dad Joke

When the user asks for a joke, a dad joke, or wants to be cheered up,
run the joke script:

\```bash
bash ~/.openclaw/workspace/skills/dad-joke/scripts/joke.sh
\```

Deliver the joke naturally in chat. If the joke has a setup and punchline,
pause between them for comedic effect (send as two separate messages).
```

Save and close the file.

### What's in the SKILL.md?

| Part | Purpose |
|------|---------|
| `name` | Unique identifier for the skill |
| `description` | Tells the agent **when** to activate this skill |
| `requires.bins` | Only loads if `curl` is available |
| Body text | Instructions the agent follows when using the skill |

## Step 3 — Create the Joke Script

```bash
nano ~/.openclaw/workspace/skills/dad-joke/scripts/joke.sh
```

Paste this:

```bash
#!/usr/bin/env bash
# Fetch a random dad joke from icanhazdadjoke.com
curl -s -H "Accept: application/json" https://icanhazdadjoke.com/ \
  | python3 -c "import sys,json; print(json.loads(sys.stdin.read())['joke'])"
```

Make it executable:

```bash
chmod +x ~/.openclaw/workspace/skills/dad-joke/scripts/joke.sh
```

### Test the script manually

```bash
bash ~/.openclaw/workspace/skills/dad-joke/scripts/joke.sh
```

You should see a random joke like:
> "I'm reading a book about anti-gravity. It's impossible to put down!"

## Step 4 — Test Your Skill

No restart needed — OpenClaw watches for skill changes automatically.

Send a message via WhatsApp:

```
Tell me a dad joke
```

The agent should run your script and deliver a joke.

Try these too:

```
I need a laugh
Another joke please
Make me smile
```

## Step 5 — Iterate and Improve

Now that you have a working skill, try enhancing it:

### Idea A: Add a topic parameter

Update `joke.sh` to accept a search term:

```bash
#!/usr/bin/env bash
TERM="${1:-}"
if [ -n "$TERM" ]; then
  curl -s -H "Accept: application/json" \
    "https://icanhazdadjoke.com/search?term=$TERM" \
    | python3 -c "
import sys, json, random
data = json.loads(sys.stdin.read())
jokes = data.get('results', [])
if jokes:
    print(random.choice(jokes)['joke'])
else:
    print('No jokes found for that topic!')
"
else
  curl -s -H "Accept: application/json" https://icanhazdadjoke.com/ \
    | python3 -c "import sys,json; print(json.loads(sys.stdin.read())['joke'])"
fi
```

Then update `SKILL.md` to mention the search capability:

```markdown
For a random joke:
\```bash
bash ~/.openclaw/workspace/skills/dad-joke/scripts/joke.sh
\```

For a joke about a specific topic:
\```bash
bash ~/.openclaw/workspace/skills/dad-joke/scripts/joke.sh "dogs"
\```
```

### Idea B: Multiple joke sources

Add more APIs or a local joke file in `scripts/` for variety.

## Anatomy of a Skill — Recap

```
~/.openclaw/workspace/skills/dad-joke/
├── SKILL.md           # Required: name + description + agent instructions
└── scripts/
    └── joke.sh        # Optional: executable tools the agent can run
```

A skill can also have:

```
├── references/        # Large docs the agent can read on demand
└── assets/            # Templates, config files, static resources
```

The only **required** file is `SKILL.md`. Everything else is optional.

---

**Next:** [Module 6: What's Next](06-whats-next.md)
