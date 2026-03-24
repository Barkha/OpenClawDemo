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

```bash
bash ~/.openclaw/workspace/skills/dad-joke/scripts/joke.sh
```

For a joke about a specific topic:

```bash
bash ~/.openclaw/workspace/skills/dad-joke/scripts/joke.sh "dogs"
```

Deliver the joke naturally in chat. If the joke has a setup and punchline,
pause between them for comedic effect (send as two separate messages).
