# VPS AI Agent Setup 🚀

One-click scripts to deploy AI agents (Hermes, OpenClaw) on any VPS.

## What's Included

- `setup_hermes.sh` — One-click Hermes Agent installer
- `setup_openclaw.sh` — One-click OpenClaw installer
- `setup_telegram.sh` — Telegram bot configuration
- `setup_providers.sh` — Multi-provider API key setup
- `setup_firewall.sh` — Basic VPS security
- `backup.sh` — Config backup script

## Quick Start

```bash
# Clone this repo
git clone https://github.com/YOUR_USERNAME/vps-ai-agent-setup.git
cd vps-ai-agent-setup

# Install Hermes
bash scripts/setup_hermes.sh

# Or install OpenClaw
bash scripts/setup_openclaw.sh
```

## Scripts

### setup_hermes.sh

One-click Hermes Agent installation:

```bash
bash scripts/setup_hermes.sh
```

What it does:
1. Updates system packages
2. Installs Node.js 20
3. Installs Hermes Agent
4. Runs setup wizard
5. Configures systemd service

### setup_openclaw.sh

One-click OpenClaw installation:

```bash
bash scripts/setup_openclaw.sh
```

What it does:
1. Updates system packages
2. Installs Python 3.11
3. Clones OpenClaw repo
4. Sets up virtual environment
5. Creates systemd service

### setup_telegram.sh

Configure Telegram bot:

```bash
bash scripts/setup_telegram.sh
```

Interactive prompts for:
- Bot token (from @BotFather)
- User ID (from @userinfobot)
- Platform selection (Hermes/OpenClaw)

### setup_providers.sh

Configure API providers:

```bash
bash scripts/setup_providers.sh
```

Interactive prompts for:
- Anthropic API key
- OpenAI API key
- DeepSeek API key
- Kimi API key
- OpenRouter API key
- Primary provider selection

### setup_firewall.sh

Basic VPS security:

```bash
bash scripts/setup_firewall.sh
```

What it does:
1. Installs UFW
2. Allows SSH (port 22)
3. Allows HTTP/HTTPS (80, 443)
4. Enables firewall

### backup.sh

Backup agent configuration:

```bash
# Backup
bash scripts/backup.sh backup

# Restore
bash scripts/backup.sh restore
```

## Manual Setup

### VPS Preparation

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install essentials
sudo apt install -y curl git python3 python3-pip python3-venv

# Install Node.js 20
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo bash -
sudo apt install -y nodejs
```

### Install Hermes

```bash
npm install -g hermes-agent
hermes setup
```

### Install OpenClaw

```bash
git clone https://github.com/nousresearch/openclaw.git ~/openclaw
cd ~/openclaw
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
cp config.example.yaml config.yaml
```

### Configure Telegram

```bash
# For Hermes
hermes gateway setup

# For OpenClaw
# Edit ~/openclaw/config.yaml
```

## File Structure

```
vps-ai-agent-setup/
├── README.md
├── scripts/
│   ├── setup_hermes.sh      # Hermes installer
│   ├── setup_openclaw.sh    # OpenClaw installer
│   ├── setup_telegram.sh    # Telegram config
│   ├── setup_providers.sh   # Provider config
│   ├── setup_firewall.sh    # VPS security
│   └── backup.sh            # Config backup
└── configs/
    ├── hermes.service       # Systemd service
    └── openclaw.service     # Systemd service
```

## License

MIT
