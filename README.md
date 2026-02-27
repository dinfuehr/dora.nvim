# dora.nvim

Neovim support for the [Dora](https://github.com/dinfuehr/dora) programming language.

Provides syntax highlighting, filetype detection, and basic editor settings for `.dora` files.

## Installation

Using [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{ 'dinfuehr/dora.nvim' },
```

## LSP

To use the Dora language server, add this to your Neovim config (requires Neovim 0.11+):

```lua
vim.lsp.config['dorals'] = {
  cmd = { 'dora-language-server' },
  filetypes = { 'dora' },
  root_markers = { '.git' },
}
vim.lsp.enable('dorals')
```
