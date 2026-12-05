Install with `stow` (brew install stow):

dry run:

`stow <package name> -n -vv`

run:

`stow <package name>`

for brew:

`brew bundle install --file Brewfile`

`brew bundle dump --force`

for zsh

plugin manager using antidote

check antidote list

`antidote list`

update antidote plugins

`antidote update`

compinit caching `~/.cache/zsh/zcompdump`

rebuild cache force

`run-compinit -f`
