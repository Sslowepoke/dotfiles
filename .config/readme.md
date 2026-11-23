Restoring on a fresh CachyOS install

git clone --bare git@github.com:YOURUSERNAME/dotfiles.git $HOME/.cfg
alias config='/usr/bin/git --git-dir=$HOME/.cfg/ --work-tree=$HOME'
config checkout

