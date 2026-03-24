# Module 1: Install OpenClaw (15 min)

## Step 1 — Install Node.js (if you don't have it)

OpenClaw requires **Node.js 22.12.0 or later**.

Check if you already have it:

```bash
node --version
```

If the version is 22.12.0+, skip to Step 2.

### macOS

```bash
# Using Homebrew
brew install node@22

# Or using the official installer
# Download from https://nodejs.org/
```

### Linux (Ubuntu/Debian)

```bash
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt-get install -y nodejs
```

### Windows (WSL2)

Open your WSL2 terminal and follow the Linux instructions above.

### Verify

```bash
node --version   # Should show v22.12.0 or higher
npm --version    # Should show 10.x or higher
```

## Step 2 — Install OpenClaw

The easiest way is the installer script:

```bash
curl -fsSL https://openclaw.ai/install.sh | bash
```

Or install via npm directly:

```bash
npm install -g openclaw@latest
```

### Verify the installation

```bash
openclaw --version
```

You should see something like `2026.2.9`.

## Step 3 — Run the Onboarding Wizard

This sets up your configuration, workspace, and starts the gateway daemon:

```bash
openclaw onboard --install-daemon
```

The wizard will walk you through:

1. **API key setup** — You'll need an API key from at least one LLM provider (Anthropic, OpenAI, etc.). If you don't have one, the workshop facilitator will provide a shared key.
2. **Model selection** — Pick a default model (e.g., `anthropic/claude-sonnet-4-6`).
3. **Gateway daemon** — Installs and starts the background gateway process.

## Step 4 — Verify Everything Works

```bash
# Check system health
openclaw doctor

# Check gateway is running
openclaw status
```

Both commands should show green / healthy output.

## Step 5 — Open the Dashboard

```bash
openclaw dashboard
```

This opens the Control UI in your browser at `http://localhost:18789`. You should see the gateway status page.

## Troubleshooting

### "openclaw: command not found"

Your npm global bin directory may not be in your PATH:

```bash
# Find where npm installs global binaries
npm config get prefix

# Add to your PATH (add to ~/.bashrc or ~/.zshrc)
export PATH="$(npm config get prefix)/bin:$PATH"
```

### Gateway won't start

```bash
# Try running in the foreground to see errors
openclaw gateway --port 18789
```

### Node version too old

```bash
# Check current version
node --version

# If using nvm
nvm install 22
nvm use 22
```

---

**Next:** [Module 2: First Chat](02-first-chat.md)
