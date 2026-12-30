#!/usr/bin/env bash
# Link the my command and its tab completion into your home folder. No sudo needed.
set -euo pipefail

root="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
bin="$HOME/.local/bin"
completions="${XDG_DATA_HOME:-$HOME/.local/share}/bash-completion/completions"

link() {
  if [[ -e $2 && ! -L $2 ]]; then
    echo "$2 already exists and is not a link; move it away first." >&2
    exit 1
  fi
  ln -sfn "$1" "$2"
}

mkdir -p "$bin" "$completions"
link "$root/bin/my" "$bin/my"
link "$root/completions/my.bash" "$completions/my"

echo "Installed. Open a new terminal and type: my"
if [[ ":$PATH:" != *":$bin:"* ]]; then
  echo "Note: $bin is not on your PATH yet. Log out and back in to pick it up."
fi
