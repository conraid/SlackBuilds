#compdef captown

_captown() {
    local -a commands

    commands=(
        'init:Scaffold a new capsule project directory'
        'create:Create a new capsule'
        'delete:Permanently delete a capsule'
        'rename:Rename a capsule'
        'email:Change the contact email address'
        'verify:Verify the email address'
        'rotate:Rotate a capsule access token'
        'recover:Recover a lost access token'
        'publish:Publish the capsule directory'
        'logs:Retrieve access logs'
        'help:Print help'
    )

    _arguments -C \
        '(-h --help)'{-h,--help}'[Print help]' \
        '(-V --version)'{-V,--version}'[Print version]' \
        '1:command:->command' \
        '*::argument:->arguments'

    case $state in
        command)
            _describe -t commands 'captown commands' commands
            ;;

        arguments)
            case $words[1] in
                init)
                    _arguments \
                        '(-f --force)'{-f,--force}'[Overwrite capsule/index.gmi]' \
                        '(-h --help)'{-h,--help}'[Print help]' \
                        '(-V --version)'{-V,--version}'[Print version]'
                    ;;

                create)
                    _arguments \
                        '(-h --help)'{-h,--help}'[Print help]' \
                        '(-V --version)'{-V,--version}'[Print version]'
                    ;;

                delete)
                    _arguments \
                        '-c[Specify capsule name]:capsule:' \
                        '(-y --yes)'{-y,--yes}'[Skip confirmation prompt]' \
                        '(-h --help)'{-h,--help}'[Print help]' \
                        '(-V --version)'{-V,--version}'[Print version]'
                    ;;

                rename)
                    _arguments \
                        '-c[Specify capsule name]:capsule:' \
                        '-n[Specify new name]:name:' \
                        '(-h --help)'{-h,--help}'[Print help]' \
                        '(-V --version)'{-V,--version}'[Print version]'
                    ;;

                email)
                    _arguments \
                        '-c[Specify capsule name]:capsule:' \
                        '(-h --help)'{-h,--help}'[Print help]' \
                        '(-V --version)'{-V,--version}'[Print version]'
                    ;;

                verify)
                    _arguments \
                        '-c[Specify capsule name]:capsule:' \
                        '--code[Verification code]:code:' \
                        '(-h --help)'{-h,--help}'[Print help]' \
                        '(-V --version)'{-V,--version}'[Print version]'
                    ;;

                rotate)
                    _arguments \
                        '-c[Specify capsule name]:capsule:' \
                        '(-h --help)'{-h,--help}'[Print help]' \
                        '(-V --version)'{-V,--version}'[Print version]'
                    ;;

                recover)
                    _arguments \
                        '-c[Specify capsule name]:capsule:' \
                        '-e[Verified email address]:email:' \
                        '(-h --help)'{-h,--help}'[Print help]' \
                        '(-V --version)'{-V,--version}'[Print version]'
                    ;;

                publish)
                    _arguments \
                        '-c[Specify capsule name]:capsule:' \
                        '(-h --help)'{-h,--help}'[Print help]' \
                        '(-V --version)'{-V,--version}'[Print version]'
                    ;;

                logs)
                    _arguments \
                        '-c[Specify capsule name]:capsule:' \
                        '-n[Number of logs]:number:' \
                        '(-h --help)'{-h,--help}'[Print help]' \
                        '(-V --version)'{-V,--version}'[Print version]'
                    ;;

                help)
                    _describe -t commands 'captown commands' commands
                    ;;
            esac
            ;;
    esac
}

_captown "$@"
