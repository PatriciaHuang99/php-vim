#!/bin/sh
set -eu

case "${1-}" in
  '') link_config=yes ;;
  --no-link) link_config=no ;;
  *) printf 'Usage: %s [--no-link]\n' "$0" >&2; exit 2 ;;
esac
[ "$#" -le 1 ] || { printf 'Usage: %s [--no-link]\n' "$0" >&2; exit 2; }

repo_dir=$(CDPATH= cd -- "$(dirname "$0")" && pwd -P)
vim_bin=${PHP_VIM_BIN:-vim}
vimrc=$HOME/.vimrc
data_dir=${XDG_DATA_HOME:-$HOME/.local/share}/php-vim
plug_file=$data_dir/autoload/plug.vim

if [ "$link_config" = yes ] && { [ -e "$vimrc" ] || [ -L "$vimrc" ]; }; then
  if [ ! -L "$vimrc" ] || [ "$(readlink "$vimrc")" != "$repo_dir/vimrc" ]; then
    printf 'A Vim config already exists at %s.\nRun ./install.sh --no-link to try PHP Vim alongside it.\n' "$vimrc" >&2
    exit 1
  fi
fi

for required in "$vim_bin" git curl; do
  if ! command -v "$required" >/dev/null 2>&1; then
    printf 'Required command: %s\n' "$required" >&2
    exit 1
  fi
done

vim_features=$("$vim_bin" --version)
for feature in eval job channel quickfix; do
  if ! printf '%s\n' "$vim_features" | grep -Eq "(^|[[:space:]])\\+$feature([[:space:]]|$)"; then
    printf 'Use a full Vim build with +%s support.\n' "$feature" >&2
    exit 1
  fi
done

if [ ! -s "$plug_file" ]; then
  mkdir -p "$data_dir/autoload"
  plug_temp=$(mktemp "$data_dir/autoload/plug.vim.XXXXXX")
  trap 'rm -f "$plug_temp"' 0
  curl -fsSL 'https://raw.githubusercontent.com/junegunn/vim-plug/0.15.0/plug.vim' -o "$plug_temp"
  mv -f "$plug_temp" "$plug_file"
  trap - 0
fi

printf 'Installing Vim plugins into %s\n' "$data_dir/plugged"
if ! "$vim_bin" -Nu "$repo_dir/vimrc" -n -i NONE -es \
  -c 'PlugInstall --sync' \
  -c 'if !exists("g:plugs") || !empty(filter(copy(g:plugs), {name, plug -> !isdirectory(plug.dir . "/.git")})) | cquit | endif' \
  -c 'qa'; then
  printf 'Plugin installation stopped. Open Vim with -Nu and run :PlugInstall for details.\n' >&2
  exit 1
fi

if [ "$link_config" = yes ] && [ ! -L "$vimrc" ]; then
  ln -s "$repo_dir/vimrc" "$vimrc"
fi

if [ "$link_config" = yes ]; then
  printf 'Installed. Run vim from a project folder.\n'
else
  printf 'Installed. Open with vim -Nu "%s/vimrc"\n' "$repo_dir"
fi
