#!/bin/bash
# OpenClaw One-Click VPS Installer
# Source: https://github.com/nousresearch/openclaw

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo "=========================================="
echo "  OpenClaw VPS Installer"
echo "=========================================="

# Check root
if [ "$EUID" -ne 0 ]; then
    echo -e "${RED}Please run as root${NC}"
    exit 1
fi

# Update system
echo -e "${YELLOW}Updating system...${NC}"
apt update && apt upgrade -y

# Install dependencies
echo -e "${YELLOW}Installing dependencies...${NC}"
apt install -y curl git python3 python3-pip python3-venv

# Clone OpenClaw
OPENCLAW_DIR="$HOME/openclaw"
echo -e "${YELLOW}Cloning OpenClaw...${NC}"

if [ -d "$OPENCLAW_DIR" ]; then
    echo "Directory exists, updating..."
    cd "$OPENCLAW_DIR"
    git pull
else
    git clone https://github.com/nousresearch/openclaw.git "$OPENCLAW_DIR"
    cd "$OPENCLAW_DIR"
fi

# Setup Python environment
echo -e "${YELLOW}Setting up Python environment...${NC}"
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt

# Create config if not exists
if [ ! -f "config.yaml" ]; then
    cp config.example.yaml config.yaml 2>/dev/null || echo "# OpenClaw Config" > config.yaml
fi

# Create systemd service
echo -e "${YELLOW}Creating systemd service...${NC}"
cat > /etc/systemd/system/openclaw.service << EOF
[Unit]
Description=OpenClaw AI Agent
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=$OPENCLAW_DIR
ExecStart=$OPENCLAW_DIR/venv/bin/python main.py
Restart=always
RestartSec=10
Environment=PYTHONUNBUFFERED=1

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable openclaw

echo ""
echo "=========================================="
echo -e "${GREEN}  Installation Complete!${NC}"
echo "=========================================="
echo ""
echo "Next steps:"
echo "  1. cd $OPENCLAW_DIR"
echo "  2. nano config.yaml        # Add API keys"
echo "  3. systemctl start openclaw # Start as service"
echo ""
echo "Or run interactively:"
echo "  cd $OPENCLAW_DIR"
echo "  source venv/bin/activate"
echo "  python main.py"
echo ""
echo "Docs: https://github.com/nousresearch/openclaw"
echo ""
