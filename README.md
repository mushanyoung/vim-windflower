# Windflower

A dark colorscheme for Vim 8+ and Neovim, inspired by [RailsCasts](https://railscasts.com/).
Supports true color and 256 colors. No dependencies.

![Lua in Neovim with Tree-sitter and true color](assets/neovim.png)

<details>
<summary>Diffs, diagnostics and search in Neovim</summary>

<img src="assets/patch.png" width="392" alt="A Git patch with red deletions and green additions">
<img src="assets/diagnostics.png" width="392" alt="Diagnostic signs and a floating window with sample messages">
<img src="assets/diff.png" width="392" alt="A split diff with changed words in gold">
<img src="assets/search.png" width="392" alt="Python exceptions, search matches and a warning">

</details>

<details>
<summary>Ruby in Vim with 256 colors</summary>

![Ruby in Vim with 256 colors](assets/vim.png)

</details>

## Install

### Neovim 0.12+

Use [vim.pack](https://neovim.io/doc/user/pack/) in `init.lua`.

```lua
vim.pack.add({ 'https://github.com/mushanyoung/vim-windflower' })
vim.cmd.colorscheme('windflower')
```

### Manual or vim-plug

- **Manual** — Copy [windflower.vim](colors/windflower.vim) to `~/.vim/colors/` (Vim) or `~/.config/nvim/colors/` (Neovim).
- **[vim-plug](https://github.com/junegunn/vim-plug)** — Add `Plug 'mushanyoung/vim-windflower'` to your plugin list and run `:PlugInstall`.

Then add this to `.vimrc` or `init.vim`.

```vim
colorscheme windflower
```

For 24-bit color, enable `termguicolors` if supported. Leave it off for 256 colors.

## Palette

![Background, foreground, comment and keyword colors](assets/palette-base.svg)
![Type, function, string and number colors](assets/palette-syntax.svg)

Hex and 256-color values · [All highlights](colors/windflower.vim)
