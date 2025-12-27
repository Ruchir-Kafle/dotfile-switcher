if status is-interactive
end

function fish_greeting
end

alias ls="eza -l --git --color=always --icons=never --sort=extension --no-user --no-permissions"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
if test -f /home/ruchir/miniconda3/bin/conda
	#eval /home/ruchir/miniconda3/bin/conda "shell.fish" "hook" $argv | source
	echo "conda call"
else
    if test -f "/home/ruchir/miniconda3/etc/fish/conf.d/conda.fish"
	echo "conda working"
    else
        set -x PATH "/home/ruchir/miniconda3/bin" $PATH
    end
end
# <<< conda initialize <<<

