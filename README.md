# my-scripts

Scripts I reuse, all run through one command: `my`.

```
my                  list all scripts
my update-claude    update Claude Desktop
my update-all       update apt packages and Flatpaks, then clean up
my edit <name>      create or change a script
```

Press Tab to complete names: `my up<Tab>`.

## Install

```bash
git clone https://github.com/Romans-Sleepwalking/my-scripts.git ~/my-scripts
```

```bash
~/my-scripts/install.sh
```

Then open a new terminal. If `my` is not found, log out and back in once: Pop!_OS
only adds `~/.local/bin` to your PATH at login, if the folder exists.

The command links to this folder, so keep it in place (or run `install.sh` again
after moving it). `git pull` is enough to update.

## Add a script

Run `my edit <name>`. It opens a new file in `$EDITOR` (nano by default), ready to run.
The first comment is the description that `my` shows. Tab completion
finds it right away. Commit and push to keep it.
