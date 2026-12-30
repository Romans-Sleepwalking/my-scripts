# Bash completion for my. New scripts are picked up automatically.
_my() {
  local cur="${COMP_WORDS[COMP_CWORD]}"
  COMPREPLY=()
  if [[ $COMP_CWORD -eq 1 ]]; then
    mapfile -t COMPREPLY < <(compgen -W "$(my --names) edit" -- "$cur")
  elif [[ $COMP_CWORD -eq 2 && ${COMP_WORDS[1]} == edit ]]; then
    mapfile -t COMPREPLY < <(compgen -W "$(my --names)" -- "$cur")
  fi
}
# After the script name, fall back to file names for its arguments.
complete -o default -F _my my
