# PHP Vim

A personal Vim setup for PHP development on macOS, with custom shortcuts, code navigation, a file tree, and the Molokai theme.

## Requirements

- macOS, Git, `curl`, and Vim. Vim 9 is recommended.
- Node.js and npm for PHP navigation with Intelephense.

## Install

If you already have a `~/.vimrc`, move it to a backup location before installing.

```sh
git clone https://github.com/PatriciaHuang99/php-vim.git ~/.config/php-vim
cd ~/.config/php-vim
./install.sh
```

After installation, run `vim` as usual. Your settings load automatically.

## Open a file

Open a file directly:

```sh
vim /path/to/your/project/file.php
```

Or go to your project directory first:

```sh
cd /path/to/your/project
vim file.php
```

## Vim modes

Vim starts in **Normal mode**.

| Mode | Purpose | How to enter |
|---|---|---|
| Normal | Navigate and use shortcuts | Press Esc or Shift+Q from Insert or Visual mode |
| Insert | Type and edit text | Press `i` from Normal mode |
| Visual | Select text | Press `v` for characters or `V` for whole lines from Normal mode |

Use the arrow keys to move the cursor or extend a selection.

## Save and quit

Press **Esc** or **Shift+Q** for Normal mode. Use a shortcut directly, or type a command and press **Enter**.

| Shortcut or command | Action |
|---|---|
| Ctrl+S or `:w` | Save the current file |
| `\x` or `:q` | Close the current pane |
| Ctrl+Q or `:qa` | Quit Vim; warns about unsaved edits |
| `:wqa` | Save all files and quit Vim |

## PHP navigation

Set up Intelephense once:

1. Open a PHP file from your project directory.
2. Run `:LspInstallServer intelephense` inside Vim.
3. Restart Vim. Use `:LspStatus` to check the server.

| Shortcut | Action |
|---|---|
| Ctrl+D | Go to definition |
| Ctrl+K | Show documentation |
| Ctrl+O | Go back after a jump |

## Keyboard shortcuts

Use Normal mode unless another mode is listed. Press **Esc** or **Shift+Q** to leave Insert or Visual mode. Shift+Q replaces typing uppercase `Q` in Insert mode.

For `\s`, press **Backslash**, then **s**.

### Editing

| Keys | Mode | Action |
|---|---|---|
| Ctrl+S or `\s` | Normal | Save; `\s` saves only if changed |
| Ctrl+Z | Normal / Insert | Undo |
| Ctrl+A | Normal / Visual | Select the whole file |
| `v` / `V` | Normal | Select characters / whole lines |
| Ctrl+C / Ctrl+X | Visual | Copy / cut to the Mac clipboard |
| Ctrl+V | Normal / Insert | Paste from the Mac clipboard |
| Ctrl+L | Normal / Visual / Insert | Toggle comments |
| `zz` | Normal | Open or close a fold |

To paste copied text into another Mac app, use **Cmd+V**. If your terminal intercepts Ctrl+S, use `\s` to save.

### Files and search

| Keys | Action |
|---|---|
| Ctrl+P | Find a file by name |
| Ctrl+M (Enter) | Toggle the file tree |
| Ctrl+W, then `w` | Switch to the next pane |
| Tab / Backtick | Next / previous open file |
| `\d` | Close the current file buffer |
| `\x` | Close the current pane |
| `ZZ` | Save and close the current file buffer |
| `/text`, then Enter | Search the current file; `n` / `N` moves between matches |
| Ctrl+F or `\f` | Search text in PHP files under `app/` |

Run the PHP text search from your project directory. Results appear in Quickfix; use `:cnext` for the next result and `:cclose` to hide the list.

## Customize shortcuts

Open your keymap:

```sh
vim ~/.config/php-vim/keymap.vim
```

Edit a mapping, then save and reload it without restarting Vim:

```vim
:w
:source %
```

Run these commands while editing `keymap.vim`. `%` means the current file; `:so %` is the shorter version.

Additional plugin shortcuts are in `vimconfig/plugins/`. General editor settings are in `vimconfig/general.vim`, and the plugin list is in `vimrc`.

## Update

Update this configuration from Terminal:

```sh
cd ~/.config/php-vim
git pull
```

Commit or set aside local edits before pulling. To update plugins, run `:PlugUpdate` inside Vim, then restart Vim.

## Acknowledgments

Derived from [SSARCandy’s ssarcandy-vim](https://github.com/SSARCandy/ssarcandy-vim) and independently customized for this PHP development setup.

The [Molokai theme](https://github.com/tomasr/molokai) is by Tomas Restrepo. Plugins are managed with [vim-plug](https://github.com/junegunn/vim-plug).
