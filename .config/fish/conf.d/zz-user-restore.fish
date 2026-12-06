# Personal config restored from ~/ii-original-dots-backup (Aug 21 backup)
# Lives in conf.d/ on purpose: dots-hyprland's updater syncs config.fish
# but excludes conf.d/, so this survives `setup install`.

# zoxide: `cd` jumps with frecency
zoxide init fish --cmd cd | source

# Added by LM Studio CLI tool (lms)
set -gx PATH $PATH /home/jacob/.lmstudio/bin
set -gx PATH $PATH /home/jacob/tools/npm-global

# Go
set -gx GOPATH /home/jacob/tools/go
set -gx PATH $PATH /home/jacob/tools/go/bin

alias oc opencode
alias occ 'opencode -c'

# Moved from config.fish (dots-hyprland's installer overwrites that file)
if status is-interactive
    alias lg 'lazygit'
    alias cc 'claude'
    alias ccc 'claude -c'
end

# Trust the home-server gateway Caddy internal CA (trek/actual MCP)
set -gx NODE_EXTRA_CA_CERTS /home/jacob/.config/opencode/certs/gateway-root.crt
fish_add_path --move --prepend $HOME/.local/bin

# Dotfiles: bare repo at ~/.dotfiles, work tree is $HOME
alias dot 'git --git-dir=$HOME/.dotfiles --work-tree=$HOME'
