fish_add_path $HOME/.local/bin

set fish_greeting (hostname)": "(date)

function fish_user_key_bindings
    # fzf_key_bindings removed: PatrickF1/fzf.fish installs its own bindings via conf.d
    bind . expand_dots
end

function take --argument-names 'dirname'
    command mkdir -p $dirname; and cd $dirname
end

function ssh
    if set -q TMUX
        tmux rename-window "$argv[-1]"
        command ssh $argv
        tmux set-window-option automatic-rename "on" 1>/dev/null
    else
        command ssh $argv
    end
end

set -x EDITOR vim
if status --is-interactive
    abbr v vim
end

install_git_abbr

# tmux abbreviations
abbr tas tmux attach-session -t
abbr tns tmux new-session -t
abbr tls tmux list-sessions

set -x CCACHE_DIR /tmp/ccache
