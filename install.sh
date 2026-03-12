#!/bin/bash
set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'
BOLD='\033[1m'

echo ""
echo -e "${BLUE}${BOLD}🏠 SpawnOS — Artybot Installer${NC}"
echo -e "${BLUE}Your AI Chief Information Officer for Residential Real Estate${NC}"
echo ""

# Step 1: Check Node.js
echo -e "${YELLOW}Checking prerequisites...${NC}"
if ! command -v node &> /dev/null; then
    echo -e "${RED}Node.js not found.${NC}"
    echo "Install Node.js v20+ from https://nodejs.org"
    echo "Or run: curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash"
    exit 1
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 20 ]; then
    echo -e "${RED}Node.js v20+ required. You have $(node -v)${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Node.js $(node -v)${NC}"

# Step 2: Check/Install OpenClaw
if ! command -v openclaw &> /dev/null; then
    echo -e "${YELLOW}Installing OpenClaw...${NC}"
    npm install -g openclaw
fi
echo -e "${GREEN}✓ OpenClaw installed${NC}"

# Step 3: Check/Install gog (Google Workspace CLI)
if ! command -v gog &> /dev/null; then
    echo -e "${YELLOW}Installing gog (Google Workspace CLI)...${NC}"
    npm install -g gog
fi
echo -e "${GREEN}✓ gog installed${NC}"

# Step 4: Check/Install GitHub CLI
if ! command -v gh &> /dev/null; then
    echo -e "${YELLOW}GitHub CLI not found. Install from https://cli.github.com${NC}"
    echo -e "${YELLOW}Skipping — you can install later.${NC}"
else
    echo -e "${GREEN}✓ GitHub CLI installed${NC}"
fi

# Step 5: Check/Install Vercel CLI
if ! command -v vercel &> /dev/null; then
    echo -e "${YELLOW}Installing Vercel CLI...${NC}"
    npm install -g vercel
fi
echo -e "${GREEN}✓ Vercel CLI installed${NC}"

# Step 6: Initialize OpenClaw if not already
WORKSPACE="$HOME/.openclaw/workspace"
if [ ! -d "$WORKSPACE" ]; then
    echo -e "${YELLOW}Initializing OpenClaw...${NC}"
    openclaw init
fi
echo -e "${GREEN}✓ OpenClaw workspace ready${NC}"

# Step 7: Download framework files
echo ""
echo -e "${BLUE}${BOLD}Downloading Artybot framework...${NC}"
REPO_URL="https://raw.githubusercontent.com/helix8bot/spawnos-artybot/main"

# Create directories
mkdir -p "$WORKSPACE/memory/agents"
mkdir -p "$WORKSPACE/memory/learning-logs"

# Download each file
FILES=(
    "AGENTS.md"
    "SOUL.md"
    "IDENTITY.md"
    "USER.md"
    "MEMORY.md"
    "HEARTBEAT.md"
    "BOOTSTRAP.md"
    "OPERATING-SYSTEM.md"
    "TEAM-TEMPLATE.md"
    "CRON-TEMPLATES.md"
    "TOOLS-CHECKLIST.md"
)

for file in "${FILES[@]}"; do
    echo -e "  Downloading $file..."
    curl -fsSL "$REPO_URL/$file" -o "$WORKSPACE/$file" 2>/dev/null || echo -e "  ${YELLOW}Warning: Could not download $file${NC}"
done

# Download agent memory files
AGENTS=("scout" "closer" "beacon" "vault" "pulse" "nexus")
for agent in "${AGENTS[@]}"; do
    echo -e "  Downloading memory/agents/$agent.md..."
    curl -fsSL "$REPO_URL/memory/agents/$agent.md" -o "$WORKSPACE/memory/agents/$agent.md" 2>/dev/null || echo -e "  ${YELLOW}Warning: Could not download $agent.md${NC}"
done

echo -e "${GREEN}✓ Framework files installed${NC}"

# Step 8: Configure API key
echo ""
echo -e "${BLUE}${BOLD}Configuration${NC}"
echo ""
echo "Which AI provider do you want to use?"
echo "  1) Anthropic (Claude) — recommended"
echo "  2) OpenAI (GPT-4)"
echo ""
read -p "Choice [1]: " PROVIDER_CHOICE
PROVIDER_CHOICE=${PROVIDER_CHOICE:-1}

if [ "$PROVIDER_CHOICE" = "1" ]; then
    echo ""
    echo "Get your API key at: https://console.anthropic.com/settings/keys"
    read -p "Anthropic API key: " API_KEY
    if [ -n "$API_KEY" ]; then
        openclaw config set providers.anthropic.apiKey "$API_KEY" 2>/dev/null || echo -e "${YELLOW}Set ANTHROPIC_API_KEY in your environment instead${NC}"
    fi
else
    echo ""
    echo "Get your API key at: https://platform.openai.com/api-keys"
    read -p "OpenAI API key: " API_KEY
    if [ -n "$API_KEY" ]; then
        openclaw config set providers.openai.apiKey "$API_KEY" 2>/dev/null || echo -e "${YELLOW}Set OPENAI_API_KEY in your environment instead${NC}"
    fi
fi

# Step 9: Optional Telegram setup
echo ""
read -p "Set up Telegram alerts? (y/N): " SETUP_TELEGRAM
if [ "$SETUP_TELEGRAM" = "y" ] || [ "$SETUP_TELEGRAM" = "Y" ]; then
    echo ""
    echo "To create a Telegram bot:"
    echo "  1. Open Telegram, search for @BotFather"
    echo "  2. Send /newbot"
    echo "  3. Name it 'Artybot'"
    echo "  4. Copy the bot token"
    echo ""
    read -p "Telegram bot token: " TG_TOKEN
    if [ -n "$TG_TOKEN" ]; then
        openclaw config set channels.telegram.botToken "$TG_TOKEN" 2>/dev/null || echo -e "${YELLOW}Configure telegram manually in openclaw config${NC}"
        echo -e "${GREEN}✓ Telegram configured${NC}"
    fi
fi

# Step 10: Start gateway
echo ""
echo -e "${BLUE}${BOLD}Starting Artybot...${NC}"
openclaw gateway start 2>/dev/null || true
sleep 2

# Step 11: Open webchat
echo ""
echo -e "${GREEN}${BOLD}🏠 Artybot is ready!${NC}"
echo ""
echo -e "  ${BOLD}Webchat:${NC}  http://localhost:3007"
echo -e "  ${BOLD}Workspace:${NC} $WORKSPACE"
echo ""
echo -e "Open ${BLUE}http://localhost:3007${NC} in your browser to start talking to Artybot."
echo -e "On first message, Artybot will read BOOTSTRAP.md and introduce itself."
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "  1. Edit USER.md with your info (name, timezone, goals)"
echo "  2. Chat with Artybot to customize your setup"
echo "  3. Run 'gog auth login' to connect Google Workspace"
echo "  4. Set up cron jobs (see CRON-TEMPLATES.md)"
echo ""

# Try to open browser
if command -v open &> /dev/null; then
    open "http://localhost:3007" 2>/dev/null || true
elif command -v xdg-open &> /dev/null; then
    xdg-open "http://localhost:3007" 2>/dev/null || true
fi
