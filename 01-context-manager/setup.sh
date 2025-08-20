#!/bin/bash

# Claude MCP Context Manager - Automatic Setup Script
# Saves 95% of tokens by enabling direct file access and persistent memory
# Created for: claude-cost-killers YouTube series

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo ""
echo "🚀 Claude MCP Context Manager Setup"
echo "===================================="
echo "This script will configure MCP servers to save you 95% on token usage"
echo ""

# Detect OS
OS="unknown"
if [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macos"
    CONFIG_DIR="$HOME/Library/Application Support/Claude"
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]] || [[ "$OSTYPE" == "win32" ]]; then
    OS="windows"
    CONFIG_DIR="$APPDATA/Claude"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    OS="linux"
    CONFIG_DIR="$HOME/.config/Claude"
else
    echo -e "${RED}❌ Unsupported operating system: $OSTYPE${NC}"
    exit 1
fi

echo "📍 Detected OS: $OS"
echo "📁 Config directory: $CONFIG_DIR"
echo ""

# Step 1: Check Node.js
echo "📦 Checking dependencies..."
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js not found${NC}"
    echo ""
    echo "Please install Node.js first:"
    echo "👉 https://nodejs.org/en/download/"
    echo ""
    echo "Or use your package manager:"
    if [[ "$OS" == "macos" ]]; then
        echo "  brew install node"
    elif [[ "$OS" == "linux" ]]; then
        echo "  sudo apt install nodejs npm  # Ubuntu/Debian"
        echo "  sudo dnf install nodejs npm  # Fedora"
    fi
    exit 1
fi

NODE_VERSION=$(node --version)
echo -e "${GREEN}✅ Node.js found: $NODE_VERSION${NC}"

# Step 2: Create config directory if it doesn't exist
echo ""
echo "📁 Setting up configuration directory..."
if [ ! -d "$CONFIG_DIR" ]; then
    mkdir -p "$CONFIG_DIR"
    echo -e "${GREEN}✅ Created config directory${NC}"
else
    echo -e "${GREEN}✅ Config directory exists${NC}"
fi

# Step 3: Backup existing config if it exists
CONFIG_FILE="$CONFIG_DIR/claude_desktop_config.json"
if [ -f "$CONFIG_FILE" ]; then
    BACKUP_FILE="$CONFIG_FILE.backup.$(date +%Y%m%d_%H%M%S)"
    cp "$CONFIG_FILE" "$BACKUP_FILE"
    echo -e "${YELLOW}📋 Backed up existing config to: $BACKUP_FILE${NC}"
fi

# Step 4: Get user's project directories
echo ""
echo "📂 Let's configure your project directories for Claude to access"
echo "Enter the paths to directories you want Claude to access (one per line)"
echo "Press Enter twice when done:"
echo ""

# Default directories
DEFAULT_DIRS=()
if [[ "$OS" == "macos" ]]; then
    DEFAULT_DIRS+=("$HOME/Desktop")
    DEFAULT_DIRS+=("$HOME/Documents")
    DEFAULT_DIRS+=("$HOME/Projects")
elif [[ "$OS" == "linux" ]]; then
    DEFAULT_DIRS+=("$HOME/Desktop")
    DEFAULT_DIRS+=("$HOME/Documents")
    DEFAULT_DIRS+=("$HOME/projects")
elif [[ "$OS" == "windows" ]]; then
    DEFAULT_DIRS+=("$USERPROFILE/Desktop")
    DEFAULT_DIRS+=("$USERPROFILE/Documents")
    DEFAULT_DIRS+=("$USERPROFILE/Projects")
fi

echo "Suggested directories:"
for dir in "${DEFAULT_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        echo "  - $dir"
    fi
done
echo ""

# Collect user directories
USER_DIRS=()
echo "Enter your project directories (or press Enter to use defaults):"
while true; do
    read -r dir
    if [ -z "$dir" ]; then
        if [ ${#USER_DIRS[@]} -eq 0 ]; then
            # Use defaults if no input
            for default_dir in "${DEFAULT_DIRS[@]}"; do
                if [ -d "$default_dir" ]; then
                    USER_DIRS+=("$default_dir")
                fi
            done
        fi
        break
    fi
    
    # Expand tilde to home directory
    dir="${dir/#\~/$HOME}"
    
    if [ -d "$dir" ]; then
        USER_DIRS+=("$dir")
        echo -e "${GREEN}✅ Added: $dir${NC}"
    else
        echo -e "${RED}❌ Directory not found: $dir${NC}"
    fi
done

# Step 5: Create the configuration
echo ""
echo "📝 Creating MCP configuration..."

# Build the filesystem args array
FILESYSTEM_ARGS=""
for dir in "${USER_DIRS[@]}"; do
    FILESYSTEM_ARGS+=",\n        \"$dir\""
done

# Create the config file
cat > "$CONFIG_FILE" << EOF
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-filesystem"$FILESYSTEM_ARGS
      ]
    },
    "memory": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-memory"
      ]
    }
  }
}
EOF

echo -e "${GREEN}✅ Configuration created successfully!${NC}"

# Step 6: Test MCP server installation
echo ""
echo "🧪 Testing MCP server installation..."
echo "This may take a moment on first run..."

# Test filesystem server
if npx -y @modelcontextprotocol/server-filesystem --help &> /dev/null; then
    echo -e "${GREEN}✅ Filesystem server ready${NC}"
else
    echo -e "${YELLOW}⚠️  Filesystem server will be installed on first use${NC}"
fi

# Test memory server
if npx -y @modelcontextprotocol/server-memory --help &> /dev/null; then
    echo -e "${GREEN}✅ Memory server ready${NC}"
else
    echo -e "${YELLOW}⚠️  Memory server will be installed on first use${NC}"
fi

# Step 7: Final instructions
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${GREEN}🎉 Setup Complete!${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📋 Next Steps:"
echo "1. Completely quit Claude Desktop (check system tray/menu bar)"
echo "2. Start Claude Desktop again"
echo "3. Look for the 🔨 icon in the chat input area"
echo ""
echo "📂 Claude can now access these directories:"
for dir in "${USER_DIRS[@]}"; do
    echo "   - $dir"
done
echo ""
echo "💡 How to use:"
echo "   - Ask Claude to 'read file.js' or 'show me the project structure'"
echo "   - Claude will remember your project context across conversations"
echo "   - No more copying and pasting code!"
echo ""
echo "📊 Expected savings: 95% reduction in token usage"
echo ""
echo "Need help? Check troubleshooting.md or join our Discord!"
echo ""