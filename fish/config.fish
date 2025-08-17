
if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Инициализация Starship
starship init fish | source

# Убираем стандартное приветствие
set -U fish_greeting ""

# Устанавливаем редактор по умолчанию
set -x EDITOR nvim
set -x XDG_CONFIG_HOME ~/.config


set -Ux PYENV_ROOT $HOME/.pyenv
set -Ux PATH $PYENV_ROOT/bin $PATH
pyenv init - | source

# Добавляем пути в переменную PATH
export PATH="$HOME/.cargo/bin:/home/seva/.local/bin:/home/seva/go/bin:$PATH"
# Алиасы
alias sound="~/.config/scripts/sound.py"
alias l="ls -lh"
alias ls="eza --tree --level=1 --icons=always"
alias Iam_femboy_UwU="fastfetch && sound UwU"
alias copy="wl-copy"
alias tint="tint -d -n -l 1"
alias chrome="google-chrome-unstable --ozone-platform=wayland"
alias vim="nvim"
alias open="xdg-open"
alias findme="grep -nr"
alias nano="vim"
alias rp="realpath"
alias po="yay -Syu --noconfirm  && syncr && sleep 5 && poweroff"
alias config="~/.config/scripts/config.py"
alias syncr="/home/seva/git/backup/my_configs/main.py"
alias mpv="mpv --vo=kitty --image-display-duration=inf --keep-open=always"
alias ncdu="echo gdu"
alias gal="alias | grep"
alias ccopy="cat $argv | wl-copy"
alias mkdir="mkdir -p"
alias ref_waybar="pkill waybar; runB waybar"

function crp
    realpath $argv | wl-copy
end

function runB
    nohup $argv > /dev/null 2>&1 &
end

function vv
    set -l D (pwd)
    set -l FILE "venv/bin/activate.fish"

    while test "$PWD" != "/"
        if test -f $FILE
            source $FILE
            echo "Activated: "(pwd)/$FILE
            cd $D
            return
        end
        cd ..
    end
    cd $D
    read -l -P "$FILE not found, do you want to create venv? [y/N] " ans
    switch $ans
        case y Y
            if python3 -m venv venv
                source $FILE
                echo "$FILE was created and activated"
                return 0
            else
                echo "Not sucsecfully"
                return 1
            end
        case '*'
            return 1
    end
end
