# Troubleshooting Guide - MCP Context Manager

## Common Issues and Solutions

### 🔨 MCP Icon Not Showing in Claude

**Problem**: After setup, the hammer icon doesn't appear in Claude's chat input area.

**Solutions**:
1. **Fully restart Claude Desktop**
   - Mac: Cmd+Q or right-click dock icon → Quit
   - Windows: Close from system tray
   - Linux: killall claude-desktop

2. **Verify config file location**
   ```bash
   # Mac
   ls -la ~/Library/Application\ Support/Claude/claude_desktop_config.json
   
   # Windows (in PowerShell)
   dir $env:APPDATA\Claude\claude_desktop_config.json
   
   # Linux
   ls -la ~/.config/Claude/claude_desktop_config.json
   ```

3. **Check config file syntax**
   ```bash
   # Validate JSON syntax
   python -m json.tool < claude_desktop_config.json
   ```

### ❌ "Command not found: node"

**Problem**: Node.js is not installed or not in PATH.

**Solutions**:
1. **Install Node.js**
   - Download from: https://nodejs.org/
   - Mac: `brew install node`
   - Ubuntu/Debian: `sudo apt install nodejs npm`
   - Fedora: `sudo dnf install nodejs npm`

2. **Verify installation**
   ```bash
   node --version
   npm --version
   ```

### 🚫 "Permission denied" when running setup.sh

**Problem**: Script doesn't have execute permissions.

**Solution**:
```bash
chmod +x setup.sh
./setup.sh
```

### 📁 "Directory not found" errors

**Problem**: Configured directories don't exist.

**Solutions**:
1. **Create missing directories**
   ```bash
   mkdir -p ~/Projects
   ```

2. **Edit config to use existing directories**
   ```bash
   # Open config file
   nano ~/Library/Application\ Support/Claude/claude_desktop_config.json
   
   # Update paths to existing directories
   ```

### 🔄 MCP Servers Not Starting

**Problem**: Claude shows MCP icon but servers fail to start.

**Solutions**:
1. **Test servers manually**
   ```bash
   # Test filesystem server
   npx -y @modelcontextprotocol/server-filesystem ~/Desktop
   
   # Test memory server
   npx -y @modelcontextprotocol/server-memory
   ```

2. **Clear npm cache**
   ```bash
   npm cache clean --force
   ```

3. **Check for conflicting configs**
   - Remove duplicate server entries
   - Ensure unique server names

### 💾 Memory Server Not Remembering Context

**Problem**: Claude doesn't retain information between sessions.

**Solutions**:
1. **Verify memory server is running**
   - Look for "memory" in MCP dropdown menu
   - Check if commands like "remember" are available

2. **Check memory storage location**
   ```bash
   # Default location (varies by system)
   ls -la ~/.mcp-memory/
   ```

3. **Clear corrupted memory**
   ```bash
   rm -rf ~/.mcp-memory/
   # Restart Claude Desktop
   ```

### 🐛 High Token Usage Despite MCP

**Problem**: Still seeing high token consumption.

**Solutions**:
1. **Use MCP commands properly**
   - Say "read file.js" instead of "show me file.js"
   - Use "list files in src/" instead of asking for structure

2. **Verify servers are being used**
   - Check if 🔨 icon shows available tools
   - Look for MCP tool usage in Claude's responses

3. **Optimize your prompts**
   - Reference files by path
   - Use memory commands: "remember this as..."
   - Avoid re-explaining context

### 🔧 Advanced Debugging

**Enable MCP Logging**:
1. Add to config:
   ```json
   {
     "mcpServers": {
       "filesystem": {
         "command": "npx",
         "args": ["-y", "@modelcontextprotocol/server-filesystem", "~/Projects"],
         "env": {
           "DEBUG": "mcp:*"
         }
       }
     }
   }
   ```

2. Check logs:
   - Mac: `~/Library/Logs/Claude/`
   - Windows: `%LOCALAPPDATA%\Claude\logs\`
   - Linux: `~/.local/share/Claude/logs/`

### 🆘 Still Need Help?

1. **Discord Community**: [Join here](https://discord.gg/claude-cost-killers)
2. **GitHub Issues**: [Report here](https://github.com/SteppieD/claude-cost-killers/issues)
3. **Video Comments**: Leave a comment on the YouTube tutorial
4. **Email Support**: support@example.com

### 📝 Quick Checklist

- [ ] Node.js installed and working
- [ ] Claude Desktop fully restarted
- [ ] Config file in correct location
- [ ] Config file has valid JSON syntax
- [ ] Directories in config actually exist
- [ ] MCP icon appears in Claude
- [ ] Can see available MCP tools
- [ ] Memory persists between sessions

### 💡 Pro Tips

1. **Test with simple commands first**
   - "List files in Desktop"
   - "Remember my name is [name]"
   - "What do you remember about me?"

2. **Start with one directory**
   - Add more directories after confirming it works
   - Use absolute paths initially

3. **Monitor token usage**
   - Check before/after implementing MCP
   - Track usage in Claude's settings

4. **Keep config simple**
   - Start with basic filesystem and memory
   - Add advanced features later