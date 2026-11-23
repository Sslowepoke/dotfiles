source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
function fish_greeting
    # smth smth
end
export DRIVE_PATH="/home/slowepoke/DRIVE"
alias vi=nvim
alias vim=nvim
alias im=nvim
alias nivm=nvim


fish_add_path $HOME/.local/bin

set -gx DRIVE_PATH "~"

export GOPATH="$HOME/.go"
export PATH="$HOME/.go/bin:$PATH"

function config --description 'Manage dotfiles via the bare git repo' \
                 --wraps='git --git-dir=$HOME/.cfg/ --work-tree=$HOME'
    git --git-dir=$HOME/.cfg/ --work-tree=$HOME $argv
end
