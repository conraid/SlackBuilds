# Bash completion for captown

_captown() {
  local cur prev words cword cmd opts

  _init_completion || return

  cur=${COMP_WORDS[COMP_CWORD]}
  prev=${COMP_WORDS[COMP_CWORD - 1]}
  cmd=${COMP_WORDS[1]}

  local commands="
        init create delete rename email verify
        rotate recover publish logs help
    "

  # Complete commands and global options
  if ((COMP_CWORD == 1)); then
    COMPREPLY=($(compgen -W "$commands -h --help -V --version" -- "$cur"))
    return
  fi

  # Arguments that expect a value
  case "$prev" in
    -c | --capsule | -n | -e | --code)
      return
      ;;
  esac

  # Command-specific completion
  case "$cmd" in
    init)
      opts="-f --force -h --help -V --version"
      ;;

    create)
      opts="-h --help -V --version"
      ;;

    delete)
      opts="-c -y --yes -h --help -V --version"
      ;;

    rename)
      opts="-c -n -h --help -V --version"
      ;;

    email)
      opts="-c -h --help -V --version"
      ;;

    verify)
      opts="-c --code -h --help -V --version"
      ;;

    rotate)
      opts="-c -h --help -V --version"
      ;;

    recover)
      opts="-c -e -h --help -V --version"
      ;;

    publish)
      opts="-c -h --help -V --version"
      ;;

    logs)
      opts="-c -n -h --help -V --version"
      ;;

    help)
      COMPREPLY=($(compgen -W "$commands" -- "$cur"))
      return
      ;;

    *)
      return
      ;;
  esac

  COMPREPLY=($(compgen -W "$opts" -- "$cur"))
}

complete -F _captown captown
