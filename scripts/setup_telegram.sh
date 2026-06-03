#!/bin/bash
# Telegram Bot Setup for AI Agents

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo "=========================================="
echo "  Telegram Bot Setup"
echo "=========================================="
echo ""
echo "Step 1: Create Bot"
echo "  1. Open Telegram"
echo "  2. Search @BotFather"
echo "  3. Send /newbot"
echo "  4. Follow prompts"
echo "  5. Copy the token"
echo ""

read -p "Enter bot token: " BOT_TOKEN

if [ -z "$BOT_TOKEN" ]; then
    echo "No token provided. Exiting."
    exit 1
fi

echo ""
echo "Step 2: Get User ID"
echo "  1. Search @userinfobot"
echo "  2. Send any message"
echo "  3. Copy your User ID"
echo ""

read -p "Enter your user ID: " USER_ID

if [ -z "$USER_ID" ]; then
    echo "No user ID provided. Exiting."
    exit 1
fi

echo ""
echo "Which agent are you configuring?"
echo "  1) Hermes"
echo "  2) OpenClaw"
read -p "Choice [1]: " AGENT_CHOICE
AGENT_CHOICE=${AGENT_CHOICE:-1}

case $AGENT_CHOICE in
    1)
        echo -e "${YELLOW}Configuring Hermes...${NC}"
        
        # Check if Hermes is installed
        if ! command -v hermes &> /dev/null; then
            echo "Hermes not found. Install it first:"
            echo "  bash setup_hermes.sh"
            exit 1
        fi
        
        hermes config set gateway.platforms.telegram.token "$BOT_TOKEN"
        hermes config set gateway.platforms.telegram.allowedUsers "[\"$USER_ID\"]"
        
        echo -e "${GREEN}Hermes configured!${NC}"
        echo ""
        echo "Start with:"
        echo "  hermes gateway restart"
        ;;
    2)
        echo -e "${YELLOW}Configuring OpenClaw...${NC}"
        
        OPENCLAW_DIR="$HOME/openclaw"
        if [ ! -d "$OPENCLAW_DIR" ]; then
            echo "OpenClaw not found. Install it first:"
            echo "  bash setup_openclaw.sh"
            exit 1
        fi
        
        # Update config.yaml
        CONFIG="$OPENCLAW_DIR/config.yaml"
        
        # Add telegram section if not exists
        if ! grep -q "telegram:" "$CONFIG" 2>/dev/null; then
            cat >> "$CONFIG" << EOF

telegram:
  enabled: true
  token: "$BOT_TOKEN"
  allowed_users:
    - "$USER_ID"
  mode: "polling"
EOF
        else
            sed -i "s/token: .*/token: \"$BOT_TOKEN\"/" "$CONFIG"
            sed -i "s/allowed_users:.*/allowed_users:\n    - \"$USER_ID\"/" "$CONFIG"
        fi
        
        echo -e "${GREEN}OpenClaw configured!${NC}"
        echo ""
        echo "Start with:"
        echo "  cd $OPENCLAW_DIR"
        echo "  source venv/bin/activate"
        echo "  python main.py"
        ;;
esac

echo ""
echo "=========================================="
echo -e "${GREEN}  Setup Complete!${NC}"
echo "=========================================="
echo ""
