# Module 2: First Chat (15 min)

Now that OpenClaw is installed and the gateway is running, let's talk to your AI agent.

## Option A — Chat from the Terminal

The fastest way to test:

```bash
openclaw agent --message "Hello! What can you do?"
```

You should see a response streamed to your terminal. Try a few more:

```bash
openclaw agent --message "What is the capital of Japan?"
openclaw agent --message "Write a haiku about programming"
```

## Option B — Chat from the WebChat UI

1. Open the dashboard:

   ```bash
   openclaw dashboard
   ```

2. In the Control UI (`http://localhost:18789`), find the **WebChat** panel.

3. Type a message and hit send — you'll see the agent respond in real time.

## What Just Happened?

Here's what's going on under the hood:

```
You (terminal/WebChat)
  └──> Gateway (localhost:18789)
         └──> Agent (Pi runtime)
                └──> LLM Provider (Anthropic/OpenAI/etc.)
                       └──> Response streams back
```

1. Your message hits the **Gateway** — the local control plane.
2. The Gateway routes it to the **Agent runtime**.
3. The Agent calls your configured **LLM provider**.
4. The response streams back through the same path.

## Try Something Fun

Ask it to use a tool:

```bash
openclaw agent --message "What files are in my home directory?"
```

The agent can execute shell commands, read files, and interact with your system — all locally.

## Key Concept: Sessions

Each conversation is a **session**. The agent remembers context within a session. Start a fresh session anytime:

```bash
# In WebChat, type:
/new
```

---

**Next:** [Module 3: WhatsApp Setup](03-whatsapp.md)
