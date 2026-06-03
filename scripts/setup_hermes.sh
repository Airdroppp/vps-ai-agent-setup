#!/bin/bash
# Hermes Agent One-Click VPS Installer
# Source: https://hermes-agent.nousresearch.com/docs/

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo "=========================================="
echo "  Hermes Agent VPS Installer"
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
apt install -y curl git python3 python3-pip python3-venv build-essential

# Install Node.js 20
echo -e "${YELLOW}Installing Node.js 20...${NC}"
if ! command -v node &> /dev/null; then
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
    apt install -y nodejs
fi

echo -e "${GREEN}Node.js: $(node -v)${NC}"
echo -e "${GREEN}npm: $(npm -v)${NC}"

# Install Hermes
echo -e "${YELLOW}Installing Hermes Agent...${NC}"
npm install -g hermes-agent

if ! command -v hermes &> /dev/null; then
    echo -e "${RED}Installation failed${NC}"
    exit 1
fi

echo -e "${GREEN}Hermes installed${NC}"

# Run setup wizard
echo ""
echo "Running setup wizard..."
hermes setup

# Install gateway service
echo ""
echo -e "${YELLOW}Installing gateway service...${NC}"
hermes gateway install

echo ""
echo "=========================================="
echo -e "${GREEN}  Installation Complete!${NC}"
echo "=========================================="
echo ""
echo "Next steps:"
echo "  1. hermes gateway start    # Start gateway"
echo "  2. hermes gateway status   # Check status"
echo "  3. hermes                  # Chat interactively"
echo ""
echo "Config: ~/.hermes/config.yaml"
echo "Keys:   ~/.hermes/.env"
echo "Docs:   https://hermes-agent.nousresearch.com/docs/"
echo ""
