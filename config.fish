# ---------- Interactive shell settings ----------                          if status is-interactive

    # Set Timezone for Fish & all commands
set -gx TZ "Asia/Kolkata"
export TZ

    # Add Cargo bin to PATH
    set -gx PATH $HOME/.cargo/bin $PATH

  # 1️⃣ exa aliases with icons and colors
    alias ls="exa --icons --color=always"
    alias ll="exa -lh --icons --group-directories-first"
    alias la="exa -lha --icons --group-directories-first"
    alias lt="exa -lT --icons --group-directories-first"
    alias lg="exa -lh --git --icons --group-directories-first"

    # 2️⃣ Quick directory navigation
    alias ..="cd .."
    alias ...="cd ../.."
    alias home="cd $HOME"
    alias java="cd ~/JavaScript-projects-"

    # 3️⃣ Edit config quickly
    alias config="nano ~/.config/fish/config.fish"

    # 4️⃣ File search
    alias f="exa -R | grep -i"

    # 5️⃣ Show disk usage
    alias du="du -h --max-depth=1"

    # 6️⃣ Git helper aliases
    alias gs="git status"
    alias gb="git checkout"
    alias gd="git add ."
    alias gc="git commit -m"

    # 7️⃣ Open files quickly
    alias open="termux-open"


    # 9️⃣ Default welcome text हटाना
    set -U fish_greeting


# ---------- Left prompt ----------
function fish_prompt
    echo ""
    # Top line
    set_color green
    echo -n "┌─[("

    set_color brmagenta
    echo -n "@termux"

    set_color green
    echo -n ")──("

    set_color red
    echo -n (whoami)  # Auto-detect username

    set_color green
    echo -n ")]──"

    set_color yellow
    echo -n (date "+%H:%M:%S")
    echo

    # Vertical line
    set_color green
    echo -n "|"
    echo

    # Bottom line
    set_color green
    echo -n "└─["

    set_color "#008080"
    echo -n (basename (pwd))

    set_color green
    echo -n "]─► "
    set_color normal
end

# ---------- Right prompt ----------
function fish_right_prompt
    if test $status -eq 0
        set_color green
        echo -n "❤️"
    else
        set_color red
        echo -n "💔"
    end
    set_color normal
end
