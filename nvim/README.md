# Neovim Configuration Documentation

## Overview

This Neovim configuration is optimized for Python development with comprehensive LSP support, intelligent autocompletion, and modern editing features. The configuration uses [lazy.nvim](https://github.com/folke/lazy.nvim) as the plugin manager and follows modern Neovim best practices.

## Key Features

- **Multi-Language LSP Support**: Pyright, pylsp, ruff_lsp for Python; clangd for C/C++; lua_ls for Lua
- **Enhanced Autocompletion**: nvim-cmp with LSP, snippets, buffer, and path completion
- **Advanced Python Features**: Type checking, linting, formatting, and intelligent navigation
- **Git Integration**: GitSigns for diff viewing, staging, and blame information
- **File Management**: Telescope for fuzzy finding, nvim-tree for file exploration
- **Modern Editing**: Auto-pairs, surround operations, intelligent commenting
- **Comprehensive Keybinding Discovery**: Which-key for learning shortcuts

## Leader Key

**The leader key is `<Space>` (spacebar).**

In the documentation below:
- `<leader>` refers to the Space key
- `<Super>` refers to the Windows/Cmd key (if configured by your system)
- `<C-x>` means Ctrl+x
- `<A-x>` means Alt+x
- `<S-x>` means Shift+x

## Core Navigation & LSP Keybindings

### LSP Navigation (Available when LSP server is attached)

| Keybinding | Mode | Description |
|------------|------|-------------|
| `gd` | Normal | Go to Definition |
| `gD` | Normal | Go to Declaration |
| `gi` | Normal | Go to Implementation |
| `gt` | Normal | Go to Type Definition |
| `gr` | Normal | Go to References |
| `gs` | Normal | Signature Help |
| `K` | Normal | LSP Hover Documentation |
| `<C-k>` | Insert | Signature Help (Insert Mode) |

### Code Actions & Refactoring

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<leader>ca` | Normal/Visual | Code Action |
| `<leader>rn` | Normal | Rename Symbol |
| `<leader>rf` | Normal/Visual | Format Document/Selection |

### Diagnostics Navigation

| Keybinding | Mode | Description |
|------------|------|-------------|
| `[d` | Normal | Previous Diagnostic |
| `]d` | Normal | Next Diagnostic |
| `<leader>e` | Normal | Show Line Diagnostics |
| `<leader>q` | Normal | Open Diagnostics List |

### Workspace Management

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<leader>wa` | Normal | Add Workspace Folder |
| `<leader>wr` | Normal | Remove Workspace Folder |
| `<leader>wl` | Normal | List Workspace Folders |

## Telescope (Fuzzy Finder) Keybindings

### File & Content Search

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<leader><space>` | Normal | Find Existing Buffers |
| `<leader>?` | Normal | Find Recently Opened Files |
| `<leader>/` | Normal | Fuzzy Search in Current Buffer |
| `<leader>sf` | Normal | Search Files |
| `<leader>sg` | Normal | Live Grep (Search in Files) |
| `<leader>sw` | Normal | Search Current Word |
| `<leader>sh` | Normal | Search Help Tags |
| `<leader>sd` | Normal | Search Diagnostics |
| `<leader>gf` | Normal | Search Git Files |

### LSP Integration with Telescope

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<leader>ds` | Normal | Document Symbols |
| `<leader>ws` | Normal | Workspace Symbols |
| `<leader>lr` | Normal | LSP References |
| `<leader>ld` | Normal | LSP Definitions |
| `<leader>li` | Normal | LSP Implementations |

## Autocompletion Keybindings

### nvim-cmp Completion Menu

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<C-Space>` | Insert | Trigger Completion |
| `<Tab>` | Insert | Next Item / Expand Snippet |
| `<S-Tab>` | Insert | Previous Item / Jump Back in Snippet |
| `<CR>` | Insert | Confirm Selection |
| `<C-e>` | Insert | Abort Completion |
| `<C-b>` | Insert | Scroll Documentation Up |
| `<C-f>` | Insert | Scroll Documentation Down |

### Snippet Navigation

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<Tab>` | Insert/Select | Jump to Next Snippet Placeholder |
| `<S-Tab>` | Insert/Select | Jump to Previous Snippet Placeholder |

## File Management

### nvim-tree (File Explorer)

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<leader>tt` | Normal | Toggle File Tree |
| `<leader>tf` | Normal | Find Current File in Tree |

#### Within nvim-tree:
- `<CR>` or `o`: Open file/folder
- `a`: Create new file/folder
- `d`: Delete file/folder
- `r`: Rename file/folder
- `x`: Cut file/folder
- `c`: Copy file/folder
- `p`: Paste file/folder
- `R`: Refresh tree
- `q`: Close tree

## Git Integration (GitSigns)

### Hunk Navigation

| Keybinding | Mode | Description |
|------------|------|-------------|
| `]c` | Normal | Next Git Hunk |
| `[c` | Normal | Previous Git Hunk |

### Hunk Actions

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<leader>hs` | Normal/Visual | Stage Hunk |
| `<leader>hr` | Normal/Visual | Reset Hunk |
| `<leader>hS` | Normal | Stage Buffer |
| `<leader>hu` | Normal | Undo Stage Hunk |
| `<leader>hR` | Normal | Reset Buffer |
| `<leader>hp` | Normal | Preview Hunk |
| `<leader>hb` | Normal | Blame Line |
| `<leader>hd` | Normal | Diff This |
| `<leader>hD` | Normal | Diff This ~ |

### Git Toggles

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<leader>tb` | Normal | Toggle Line Blame |
| `<leader>td` | Normal | Toggle Deleted Lines |

### Git Text Objects

| Keybinding | Mode | Description |
|------------|------|-------------|
| `ih` | Operator/Visual | Select Git Hunk |

## Editing & Text Manipulation

### Window Navigation

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<C-h>` | Normal | Move to Left Window |
| `<C-j>` | Normal | Move to Lower Window |
| `<C-k>` | Normal | Move to Upper Window |
| `<C-l>` | Normal | Move to Right Window |

### Line Movement

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<A-j>` | Normal/Insert/Visual | Move Line/Selection Down |
| `<A-k>` | Normal/Insert/Visual | Move Line/Selection Up |

### Indentation

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<` | Visual | Indent Left (Keep Selection) |
| `>` | Visual | Indent Right (Keep Selection) |

### Comments

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<leader>/` | Normal | Toggle Line Comment |
| `<leader>?` | Normal | Toggle Block Comment |
| `gc` | Operator | Comment Text Object (default) |
| `gb` | Operator | Block Comment Text Object (default) |

### Surround Operations (nvim-surround)

| Keybinding | Mode | Description |
|------------|------|-------------|
| `ys{motion}` | Normal | Add Surround |
| `yss` | Normal | Add Surround to Line |
| `yS{motion}` | Normal | Add Surround on New Lines |
| `ySS` | Normal | Add Surround to Line on New Lines |
| `S` | Visual | Add Surround to Selection |
| `gS` | Visual | Add Surround to Selection on New Lines |
| `ds{char}` | Normal | Delete Surround |
| `cs{old}{new}` | Normal | Change Surround |
| `cS{old}{new}` | Normal | Change Surround on New Lines |

Examples:
- `ysiw"` - Surround inner word with quotes
- `ds"` - Delete surrounding quotes
- `cs"'` - Change double quotes to single quotes
- `yss)` - Surround entire line with parentheses

### Auto-pairs

Auto-closing pairs are enabled for:
- `()` parentheses
- `[]` square brackets
- `{}` curly braces
- `""` double quotes
- `''` single quotes
- `` ` ` `` backticks

## File & Session Management

### Quick Actions

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<leader>w` | Normal | Save File |
| `<leader>q` | Normal | Quit |
| `<leader>Q` | Normal | Quit All (No Save) |
| `<Esc>` | Normal | Clear Search Highlights |

## Python-Specific Features

### LSP Servers Configured

1. **Pyright**: Primary type checker and language server
   - Type checking mode: basic
   - Auto search paths enabled
   - Library code for types enabled

2. **pylsp**: Python LSP server for additional features
   - Pycodestyle integration
   - Maximum line length: 100 characters

3. **ruff**: Fast linting and formatting (replaces deprecated ruff_lsp)
   - Extremely fast Python linter
   - Code formatting capabilities
   - Modern replacement for ruff_lsp

### Python Indentation

Python files automatically use:
- Tab stop: 4 spaces
- Shift width: 4 spaces
- Expand tab: true
- Soft tab stop: 4 spaces

### Python Debugging & Testing

The LSP integration provides:
- Real-time error detection
- Import organization
- Code formatting on save (configure as needed)
- Type hint assistance
- Auto-completion for Python stdlib and installed packages

## Plugin Discovery

### Which-Key Integration

Press `<leader>` and wait 300ms to see available keybindings in the current context. The which-key popup will show:

- `<leader>c` - Code actions
- `<leader>d` - Document/Diagnostics
- `<leader>g` - Git operations
- `<leader>h` - Git hunks
- `<leader>l` - LSP functions
- `<leader>r` - Refactoring
- `<leader>s` - Search functions
- `<leader>t` - Toggle/Tree operations
- `<leader>w` - Workspace management

## Advanced Configuration

### Mason Package Manager

The configuration automatically installs and manages LSP servers via Mason:

```
:Mason
```

This opens the Mason interface where you can see installed servers and install additional ones.

### Lazy Plugin Manager

```
:Lazy
```

Opens the Lazy plugin manager interface for managing plugins.

### LSP Information

```
:LspInfo
```

Shows information about attached LSP servers for the current buffer.

### Health Check

```
:checkhealth
```

Runs Neovim health checks to ensure everything is configured correctly.

## Treesitter Syntax Highlighting

Enhanced syntax highlighting is provided for:
- Python
- C/C++
- Lua
- Vim script
- Vim help files

## Theme

The configuration uses the **Tokyo Night** theme, which provides:
- Beautiful syntax highlighting
- Consistent colors across all plugins
- Dark theme optimized for long coding sessions

## Troubleshooting

### LSP Not Working

1. Check if the LSP server is installed: `:Mason`
2. Check LSP status: `:LspInfo`
3. Restart LSP: `:LspRestart`

### Completion Not Working

1. Ensure LSP is attached: `:LspInfo`
2. Check if nvim-cmp is loaded: `:lua print(require('cmp').setup)`
3. Verify completion sources are available

### Python-Specific Issues

1. Ensure Python is in your PATH
2. Check if pyright/pylsp are installed: `:Mason`
3. Verify Python project structure (pyproject.toml, setup.py, etc.)

### Telescope Issues

1. Ensure ripgrep is installed on your system
2. Check if telescope extensions are loaded: `:Telescope`

## Installation Requirements

### System Dependencies

- **Neovim** >= 0.8.0
- **Git**
- **Node.js** (for LSP servers)
- **Python** (for Python development)
- **ripgrep** (for Telescope live grep)
- **fd** or **find** (for file searching)

### Python Dependencies (Optional)

For enhanced Python development:
```bash
pip install python-lsp-server[all] ruff
```

## Customization

### Adding New LSP Servers

Edit `lua/plugins.lua` and add to the `ensure_installed` table in mason-lspconfig setup:

```lua
ensure_installed = { 
  "pyright", 
  "pylsp", 
  "ruff_lsp", 
  "clangd",
  "lua_ls",
  "your_new_server"  -- Add here
},
```

### Modifying Keybindings

Edit `lua/core.lua` or the specific plugin configuration in `lua/plugins.lua` to modify keybindings.

### Theme Changes

To change the theme, modify the theme plugin in `lua/plugins.lua` and update the lualine theme accordingly.

---

*This configuration is designed to provide a modern, efficient, and powerful development environment for Python and other languages. The extensive keybinding system ensures rapid navigation and editing while maintaining discoverability through which-key integration.*