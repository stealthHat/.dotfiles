#!/bin/zsh

. "${ZDOTDIR}/zsh_manager"

. "${ZDOTDIR}/zsh_opt"
. "${ZDOTDIR}/zsh_completion"
. "${ZDOTDIR}/zsh_prompt"
. "${ZDOTDIR}/zsh_highlight"
. "${ZDOTDIR}/zsh_vim"
. "${ZDOTDIR}/zsh_aliases"

ZSH_AUTOSUGGEST_MANUAL_REBIND=1
add_plugin 'zsh-users/zsh-autosuggestions'
add_plugin 'zsh-users/zsh-syntax-highlighting'

eval "$(zoxide init zsh)"
