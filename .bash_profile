. ~/.profile

export VISUAL=vim
export EDITOR="$VISUAL"

ssh() {
  cp -f /mnt/c/Users/jan/.ssh/config ~/.ssh/
  dos2unix -q ~/.ssh/config
  chmod 700 ~/.ssh/config
#  cat >> ~/.ssh/config <<- EOM
#Host *
#    ControlMaster auto
#    ControlPath ~/.ssh/sockets/%r@%h-%p
#    ControlPersist 600
#EOM
  command ssh "$@"
}

boutros () {
  #dnsfix
  autossh boutros -X -t -t 'tmux new-session -t 0 || tmux new-session'
}

grouped-tmux () {
  #dnsfix
  autossh $1 -X -t -t ". ~/mytmux.sh" 
  #autossh $1 -X -t -t "( sleep 3 && tmux list-sessions | grep -v 'attached' | grep 'group ${2-0}' | cut -d ':' -f 1 | xargs -L1 tmux kill-session -t ) & (tmux new-session -t ${2-0} || tmux new-session)" 
}

odcf-worker01 () {
  grouped-tmux odcf-worker01
}

odcf-worker () {
  grouped-tmux odcf-worker
}

odcf () {
  grouped-tmux odcf
}

aishell () {
  autossh -X -t -t aishell.gleixner.xyz "(tmux new-session -t ${2-default} || tmux new-session)"
}

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/home/jan/mambaforge/bin/conda' 'shell.bash' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/jan/mambaforge/etc/profile.d/conda.sh" ]; then
        . "/home/jan/mambaforge/etc/profile.d/conda.sh"
    else
        export PATH="/home/jan/mambaforge/bin:$PATH"
    fi
fi
unset __conda_setup

if [ -f "/home/jan/mambaforge/etc/profile.d/mamba.sh" ]; then
    . "/home/jan/mambaforge/etc/profile.d/mamba.sh"
fi
# <<< conda initialize <<<

