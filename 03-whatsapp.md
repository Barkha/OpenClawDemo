# Module 3: WhatsApp Setup (15 min)

This is where it gets exciting — you'll connect WhatsApp so you can chat with your AI agent from your phone.

## How It Works

OpenClaw uses the **WhatsApp Web** protocol (via Baileys) to connect to WhatsApp. Your laptop acts as a linked device, just like WhatsApp Web in a browser.

```
Your Phone (WhatsApp)
  └──> WhatsApp servers
         └──> OpenClaw Gateway (your laptop)
                └──> Agent
```

## Step 1 — Enable the WhatsApp Channel

Edit your OpenClaw config:

```bash
nano ~/.openclaw/openclaw.json
```

Add (or update) the `channels` section:

```json
{
  "channels": {
    "whatsapp": {
      "enabled": true,
      "allowFrom": ["+YOUR_PHONE_NUMBER"],
      "dmPolicy": "allowlist"
    }
  }
}
```

Replace `+YOUR_PHONE_NUMBER` with your actual phone number in international format (e.g., `+14155551234`).

**Important:** The `allowFrom` list controls who can message your agent. For this workshop, only add your own number.

Save the file and restart the gateway:

```bash
openclaw gateway restart
```

## Step 2 — Pair with QR Code

```bash
openclaw status
```

The gateway will generate a **QR code** in the terminal (or in the Control UI).

On your phone:

1. Open **WhatsApp**
2. Go to **Settings > Linked Devices**
3. Tap **Link a Device**
4. Scan the QR code shown in your terminal

You should see "Linked" confirmation on your phone and a success message in the terminal.

## Step 3 — Send Your First WhatsApp Message

Open WhatsApp on your phone and **send a message to yourself** (yes, your own number). The agent will reply right in the chat.

Try these:

- "Hello, are you there?"
- "What time is it?"
- "Tell me a fun fact"

You should see responses appearing in your WhatsApp chat within a few seconds.

## Step 4 — Try Sending Media

Send a photo to the chat. The agent can see and describe images:

- Take a photo of something on your desk
- Send it in the WhatsApp chat
- Ask "What do you see in this image?"

## What's Happening Behind the Scenes

```
Phone → WhatsApp servers → Gateway (Baileys plugin)
  → Message normalized → Agent session
  → LLM processes → Response
  → Gateway → WhatsApp servers → Your phone
```

The Gateway keeps a persistent connection to WhatsApp, so messages are received in real time.

## Security Notes

- **`dmPolicy: "allowlist"`** means only numbers in `allowFrom` can chat with the agent.
- Other options: `"pairing"` (requires a pairing code) or `"open"` (anyone can message — not recommended).
- For the workshop, stick with `"allowlist"` and your own number.

## Troubleshooting

### QR code expired

QR codes expire after ~60 seconds. Run `openclaw status` again for a fresh one.

### Messages not arriving

- Ensure the gateway is running: `openclaw status`
- Check your phone number format (include country code with `+`)
- Verify the WhatsApp linked device is still connected on your phone

### "Not authorized" responses

Double-check that your number is in the `allowFrom` array, including the `+` and country code.

---

**Next:** [Module 4: Run Skills](04-run-skills.md)
