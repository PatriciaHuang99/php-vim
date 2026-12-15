# PHP Vim

My customized SSARCandy Vim setup, including its shortcuts, Molokai theme, editor settings, language plugins, and PHP navigation with Intelephense. Shift+Q also acts as Escape.

## Install

The copied clipboard shortcuts use macOS `pbcopy` and `pbpaste`. Installation requires Git, `curl`, and a full Vim build with job, channel, and Quickfix support. Vim 9 is recommended. Install Node.js and npm if you want Intelephense. Deoplete requires a Vim build with Python 3 support and its Python dependencies; its configuration is retained but skipped on Vim builds without Python 3. Other language tools (such as Go, ctags, formatters, and linters) must be installed separately to use their features.

Run these in Terminal on a new laptop.

```sh
git clone https://github.com/PatriciaHuang99/php-vim.git ~/.config/php-vim
cd ~/.config/php-vim
./install.sh
```

The installer downloads [vim-plug](https://github.com/junegunn/vim-plug), installs the plugins, and links `~/.vimrc` to this repo. Plugin files live in `~/.local/share/php-vim` by default. If you set `XDG_DATA_HOME`, the installer uses its `php-vim` subfolder.

**Already have a vimrc?** Try this setup alongside it.

```sh
cd ~/.config/php-vim
./install.sh --no-link
vim -Nu ~/.config/php-vim/vimrc
```

To use Apple’s Git for downloads on macOS, run `PHP_VIM_BIN="$(command -v vim)" PATH="/usr/bin:$PATH" ./install.sh --no-link`. To make this your default setup later, move your existing `~/.vimrc` to a backup path and run `./install.sh`.

## Start Vim

In Terminal, replace the example path with the path to the file you want to open.

```sh
vim /path/to/your/project/file.php
```

Or go to your project directory first, then open a file:

```sh
cd /path/to/your/project
vim file.php
```

To open Vim with the project’s file tree, run `vim` without a filename after changing directory.

### Enable PHP navigation

1. Start Vim from your PHP project folder and open a `.php` file.
2. Inside Vim, run `:LspInstallServer intelephense` once. It installs Intelephense in your user data directory.
3. Restart Vim from the project folder. Use `:LspStatus` to check that Intelephense is running.

Put your cursor on a PHP function or class name. Press **Ctrl+D** to jump to its definition or **Ctrl+K** to see its signature and documentation. These features are available in the free version of [Intelephense](https://intelephense.com/docs).

## Shortcuts

Press **Esc** or **Shift+Q** for Normal mode. For a key sequence such as **`\` then `e`**, press the two keys one after the other.

| Keys | Mode | Function | Note |
|---|---|---|---|
| Shift+Q | Normal/Insert/Visual | Escape / return to Normal mode | Replaces typing uppercase `Q` in Insert mode. |
| Ctrl+S | Normal | Save the current file | `:w` also works. |
| `\s` | Normal | Save the current file if it changed | |
| Ctrl+Z | Normal/Insert | Undo the last edit | |
| Ctrl+A | Normal/Visual | Select the whole file | Uses the file in the active pane. |
| `v` / `V` | Normal | Start a character / whole-line selection | Extend it with the arrow keys. |
| Ctrl+C | Visual | Copy selected text | Copies to the Mac clipboard. |
| Ctrl+X | Visual | Cut selected text | Copies to the Mac clipboard. |
| Ctrl+V | Normal/Insert | Paste | Uses the Mac clipboard. |
| Ctrl+F or `\f` | Normal | Search PHP file contents under `app/` | Enter a keyword at the prompt. |
| `/text`, then Enter | Normal | Find text in the active file | `n` goes to the next match and `N` goes to the previous one. |
| Ctrl+D | Normal | Go to definition | PHP only. |
| Ctrl+K | Normal | Show signature and documentation | PHP only. |
| Ctrl+O | Normal | Go back after a jump | |
| Ctrl+] | Normal | Jump to a tag under the cursor | Requires a project `tags` file. |
| Ctrl+P | Normal | Find a file by name | Opens CtrlP. |
| Ctrl+M (Enter) | Normal | Show or hide the file tree | Restored from the old setup. |
| Ctrl+W, then `w` | Normal | Switch to the next pane | The pane’s status bar shows its filename. |
| Tab / Backtick | Normal | Next / previous open file | Restores the original `:bn!` / `:bp!` mappings. |
| `\d` | Normal | Close the current file buffer | |
| `\x` | Normal | Close the current pane | |
| Ctrl+L | Normal/Visual/Insert | Toggle comments | Restored from the old setup. |
| `zz` | Normal | Open or close the fold under the cursor | |
| `ZZ` | Normal | Save and close the current file buffer | |
| `\m` | Normal | Save open files and build with Make | Deletes `main` first, as in the original mapping. |
| `\o` | Normal | Open this file and line on GitHub | Uses the original `git url` command; requires that Git alias/helper. |
| Ctrl+T | Normal | Open Taglist | C/C++ files; requires ctags. |
| `\r`, `\b`, `\t`, `\c` | Normal | Run, build, test, or show coverage | Go files only. |
| `\ds`, `\dv`, `\dt`, `\gb` | Normal | Go definition in split, vertical split, tab; or docs in browser | Go files only. |

### Find and open code

- **Search one file.** Click the code pane or use **Ctrl+W**, then **`w`** to focus it. Press **`/`**, type a keyword, and press **Enter**.
- **Search PHP code.** Start Vim in your project folder or run `:cd /path/to/project`. Press **Ctrl+F** or **`\f`**, type your keyword, and press **Enter**. This restores the original search through `app/**/*.php`, relative to Vim’s current directory.
- **Open a search result.** Press **Enter** on a row in Quickfix or double-click it with the mouse. You can also use `:cc 1` to open row 1, `:cnext` for the next match, and `:cclose` to hide the list.
- **Search for a PHP function or class by name.** Use `:LspWorkspaceSymbol` with Intelephense running. Use `:LspDefinition` to request the jump directly if you’re checking the Ctrl+D mapping.

### Copy to another app

Select text with **`v`** or whole lines with **`V`**, then press **Ctrl+C**. Paste into another Mac app with **Cmd+V**. This uses `/usr/bin/pbcopy` and `/usr/bin/pbpaste` on macOS. Vim’s own copy and paste buffer is also available with `y` and `p`.

Use **`\s`** to save if your terminal intercepts Ctrl+S. Use **`:qa`** to quit Vim; unsaved edits produce a warning.

## Included plugins

The full original plugin list is preserved in `vimrc`:

- [ack.vim](https://github.com/mileszs/ack.vim)
- [vim-bbye](https://github.com/moll/vim-bbye)
- [ctrlp.vim](https://github.com/ctrlpvim/ctrlp.vim)
- [delimitMate](https://github.com/Raimondi/delimitMate)
- [es.next.syntax.vim](https://github.com/othree/es.next.syntax.vim)
- [incsearch.vim](https://github.com/haya14busa/incsearch.vim)
- [indentLine](https://github.com/Yggdroot/indentLine)
- [nerdcommenter](https://github.com/scrooloose/nerdcommenter)
- [nerdtree](https://github.com/scrooloose/nerdtree)
- [syntastic](https://github.com/scrooloose/syntastic)
- [tabular](https://github.com/godlygeek/tabular)
- [taglist.vim](https://github.com/vim-scripts/taglist.vim)
- [vim-airline](https://github.com/vim-airline/vim-airline)
- [vim-airline-themes](https://github.com/vim-airline/vim-airline-themes)
- [vim-autoformat](https://github.com/Chiel92/vim-autoformat)
- [vim-css-color](https://github.com/skammer/vim-css-color)
- [vim-gitgutter](https://github.com/airblade/vim-gitgutter)
- [vim-go](https://github.com/fatih/vim-go)
- [vim-javascript](https://github.com/pangloss/vim-javascript)
- [vim-multiple-cursors](https://github.com/terryma/vim-multiple-cursors)
- [vim-nodejs-complete](https://github.com/myhere/vim-nodejs-complete)
- [vim-sleuth](https://github.com/tpope/vim-sleuth)
- [vim-snippets](https://github.com/honza/vim-snippets)
- [yajs.vim](https://github.com/othree/yajs.vim)
- [nerdtree-execute](https://github.com/ivalkeen/nerdtree-execute)
- [jedi-vim](https://github.com/davidhalter/jedi-vim)
- [flake8-vim](https://github.com/andviro/flake8-vim)
- [vimcdoc-tw](https://github.com/vim-tw/vimcdoc-tw)
- [deoplete.nvim](https://github.com/Shougo/deoplete.nvim)
- [nvim-yarp](https://github.com/roxma/nvim-yarp)
- [vim-hug-neovim-rpc](https://github.com/roxma/vim-hug-neovim-rpc)
- [vim-lsp](https://github.com/prabirshrestha/vim-lsp)
- [vim-lsp-settings](https://github.com/mattn/vim-lsp-settings)

## Customize or update

### Customize keyboard shortcuts

Edit `keymap.vim` in your `php-vim` folder. If you followed the install instructions above, open it from Terminal with:

```sh
vim ~/.config/php-vim/keymap.vim
```

If you cloned the repo somewhere else, run `vim keymap.vim` from that folder. Add or edit a mapping, then save and reload it without restarting Vim:

```vim
:w
:source %
```

Run these commands while editing `keymap.vim`. `%` means the current file, and `:so %` is the shorter version of `:source %`. Restarting Vim also loads your changes.

### Update your setup

Edit `vimrc` for the plugin list, `vimconfig/general.vim` for editor settings, and `vimconfig/plugins/` for the copied plugin settings and their shortcuts. The theme is in `colors/`, and JavaScript helpers are in `after/`. To update the repo, run `git pull` from your `php-vim` folder. To update the installed plugins, run `:PlugUpdate` inside Vim.

## Credits

The starting point for my Vim workflow was [SSARCandy’s ssarcandy-vim](https://github.com/SSARCandy/ssarcandy-vim/tree/master). This repo preserves my customized version of that setup, including the bundled Molokai theme by Tomas Restrepo and the JavaScript completion helpers.
