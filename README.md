# PHP Vim

A Vim setup for PHP development with Go to Definition, hover docs, and project-wide PHP search. It includes a file tree, fuzzy file finder, and shortcuts for editing and copying code.

## Install

Requires Git, `curl`, and a full Vim build with job, channel, and Quickfix support. Vim 9 is recommended. Install Node.js and npm if you want Intelephense.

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

### Enable PHP navigation

1. Start Vim from your PHP project folder and open a `.php` file.
2. Inside Vim, run `:LspInstallServer intelephense` once. It installs Intelephense in your user data directory.
3. Restart Vim from the project folder. Use `:LspStatus` to check that Intelephense is running.

Put your cursor on a PHP function or class name. Press **Ctrl+D** to jump to its definition or **Ctrl+K** to see its signature and documentation. These features are available in the free version of [Intelephense](https://intelephense.com/docs).

## Shortcuts

Press **Esc** for Normal mode. For a key sequence such as **`\` then `e`**, press the two keys one after the other.

| Keys | Mode | Function | Note |
|---|---|---|---|
| Ctrl+S | Normal | Save the current file | `:w` also works. |
| `\s` | Normal | Save the current file if it changed | |
| Ctrl+Q or `\q` | Normal | Quit Vim | Warns about unsaved edits. |
| Ctrl+Z | Normal/Insert | Undo the last edit | |
| Ctrl+A | Normal/Visual | Select the whole file | Uses the file in the active pane. |
| `v` / `V` | Normal | Start a character / whole-line selection | Extend it with the arrow keys. |
| Ctrl+C | Visual | Copy selected text | Also copies to the system clipboard when supported. |
| Ctrl+X | Visual | Cut selected text | Also copies to the system clipboard when supported. |
| Ctrl+V | Normal/Insert | Paste | Uses the system clipboard when supported. |
| Ctrl+F or `\f` | Normal | Search PHP file contents in the current Git project | Enter a keyword at the prompt. |
| `/text`, then Enter | Normal | Find text in the active file | `n` goes to the next match and `N` goes to the previous one. |
| Ctrl+D | Normal | Go to definition | PHP only. |
| Ctrl+K | Normal | Show signature and documentation | PHP only. |
| Ctrl+O | Normal | Go back after a jump | |
| Ctrl+] | Normal | Jump to a tag under the cursor | Requires a project `tags` file. |
| Ctrl+P | Normal | Find a file by name | Opens CtrlP. |
| `\e` | Normal | Show or hide the file tree | Enter opens a file from the tree. |
| Ctrl+W, then `w` | Normal | Switch to the next pane | The pane’s status bar shows its filename. |
| Tab / Shift+Tab | Normal | Next / previous open file | The top bar shows open buffers. |
| `\d` | Normal | Close the current file buffer | |
| `\x` | Normal | Close the current pane | |
| Ctrl+L | Normal/Visual | Toggle comments | |
| `zz` | Normal | Open or close the fold under the cursor | |
| `ZZ` | Normal | Save and close the current file buffer | |

### Find and open code

- **Search one file.** Click the code pane or use **Ctrl+W**, then **`w`** to focus it. Press **`/`**, type a keyword, and press **Enter**.
- **Search the project.** Start Vim in a Git checkout or run `:cd /path/to/project`. Press **Ctrl+F**, type your keyword, and press **Enter**. The search includes tracked and non-ignored untracked PHP files. It skips common dependency and temporary directories such as `vendor/` and `tmp/`.
- **Open a search result.** Press **Enter** on a row in Quickfix or double-click it with the mouse. You can also use `:cc 1` to open row 1, `:cnext` for the next match, and `:cclose` to hide the list.
- **Search for a PHP function or class by name.** Use `:LspWorkspaceSymbol` with Intelephense running. Use `:LspDefinition` to request the jump directly if you’re checking the Ctrl+D mapping.

### Copy to another app

Select text with **`v`** or whole lines with **`V`**, then press **Ctrl+C**. Paste into another Mac app with **Cmd+V**. This uses `pbcopy` and `pbpaste` on macOS. Other Vim builds use the system clipboard when they include clipboard support. Vim’s own copy and paste buffer is also available with `y` and `p`.

If your terminal uses Ctrl+S and Ctrl+Q to pause and resume output, use **`\s`** to save and **`\q`** to quit Vim.

## Included plugins

| Plugin | What it adds |
|---|---|
| [NERDTree](https://github.com/preservim/nerdtree) | Folder and file browser |
| [CtrlP](https://github.com/ctrlpvim/ctrlp.vim) | Fuzzy file search |
| [NERDCommenter](https://github.com/preservim/nerdcommenter) | Toggle comments |
| [vim-airline](https://github.com/vim-airline/vim-airline) | Status lines and the open-file bar |
| [vim-gitgutter](https://github.com/airblade/vim-gitgutter) | Git change markers |
| [delimitMate](https://github.com/Raimondi/delimitMate) | Matching quotes and brackets |
| [vim-bbye](https://github.com/moll/vim-bbye) | Close a buffer while keeping the pane layout |
| [vim-lsp](https://github.com/prabirshrestha/vim-lsp) | Connect Vim to language servers |
| [vim-lsp-settings](https://github.com/mattn/vim-lsp-settings) | Install and configure Intelephense from Vim |

## Customize or update

### Customize keyboard shortcuts

Edit `keymap.vim` in your `php-vim` folder. If you followed the install instructions above, open it from Terminal with:

```sh
vim ~/.config/php-vim/keymap.vim
```

If you cloned the repo somewhere else, run `vim keymap.vim` from that folder. Add or edit a mapping, save with `:w`, and restart Vim to load it.

### Update your setup

Edit `vimrc` for plugins and settings. To update the repo, run `git pull` from your `php-vim` folder. To update the installed plugins, run `:PlugUpdate` inside Vim.

## Credits

The starting point for my Vim workflow was [SSARCandy’s ssarcandy-vim](https://github.com/SSARCandy/ssarcandy-vim/tree/master). This repo packages the shortcuts and plugins I use for PHP development.
