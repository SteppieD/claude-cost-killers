# Demo Commands for Video Tutorial

## Testing MCP is Working

After setup, test these commands in Claude to verify MCP is working:

### 1. Basic File System Test
```
"List all files in my Desktop folder"
```
Expected: Claude will use the filesystem tool to list files

### 2. Read a File
```
"Read the README.md file from the Desktop"
```
Expected: Claude reads file content without you pasting it

### 3. Project Structure
```
"Show me the structure of the Projects folder"
```
Expected: Claude explores and shows folder structure

### 4. Memory Test
```
"Remember that my favorite programming language is Python and I'm working on a web scraping project"
```
Expected: Claude stores this in memory

### 5. Memory Recall
Start a new conversation and ask:
```
"What do you remember about my preferences and current project?"
```
Expected: Claude recalls the stored information

## Demonstration Workflow for Video

### Part 1: Show the Problem (Without MCP)
1. Open a large file (500+ lines)
2. Copy entire file content
3. Paste into Claude
4. Show token counter increasing dramatically
5. Ask Claude about the file
6. Start new conversation
7. Show Claude has forgotten everything
8. Need to paste file again

### Part 2: Enable MCP
1. Run the setup script
2. Show the configuration being created
3. Restart Claude Desktop
4. Point out the 🔨 icon appearing

### Part 3: Show the Solution (With MCP)
1. Ask: "Read src/main.js from my Projects folder"
2. Claude reads file directly (no pasting!)
3. Show token count stayed minimal
4. Ask: "What functions are in this file?"
5. Claude answers using the file it read
6. Say: "Remember this is my main application file for the inventory system"
7. Start new conversation
8. Ask: "What was my main application file about?"
9. Claude remembers!

### Part 4: Calculate Savings
1. Open the token calculator
2. Input real numbers from demo:
   - File size: 500 lines
   - Files per session: 5
   - Context repeats: 3
   - Sessions per day: 4
3. Show monthly savings: ~$571
4. Show 95% token reduction

## Key Points to Emphasize

### Without MCP:
- **15,000 tokens** to paste a 500-line file
- **$0.45** per file paste
- Context lost between conversations
- Constant re-explaining

### With MCP:
- **50 tokens** to read same file
- **$0.0015** per file read
- Context persists across sessions
- Claude remembers your project

## Common Questions to Address

**Q: Is this secure?**
A: MCP runs locally on your computer. Files never leave your machine. Claude can only access folders you explicitly configure.

**Q: Does this work with all file types?**
A: Yes! Code, text, markdown, JSON, YAML, etc. Binary files like images need different handling.

**Q: Will this work with Claude.ai (web)?**
A: No, MCP currently only works with Claude Desktop application.

**Q: Can I limit what Claude can do?**
A: Yes, the filesystem server is read-only by default. You control which folders are accessible.

## Troubleshooting During Demo

If MCP icon doesn't appear:
1. "Let me fully quit Claude - it needs a complete restart"
2. Check system tray/menu bar
3. Start Claude again
4. "Sometimes it takes a moment to load the servers"

If file read fails:
1. "Let me check the path - Claude needs the exact path"
2. Try with a simpler path first
3. "Make sure the folder is in our configured list"

If memory doesn't persist:
1. "The memory server might need a moment to initialize"
2. Try a simpler memory command first
3. "Let's verify the memory server is in the MCP menu"

## Call to Action

"Now you can set this up yourself in just 2 minutes:
1. Download the setup script from the link below
2. Run it once
3. Save 95% on your Claude tokens immediately

The calculator is also in the description so you can see your exact savings!"