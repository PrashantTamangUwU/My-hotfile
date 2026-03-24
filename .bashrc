# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

pwdf() {
    # Run fzf; you can customize as needed
    local selected_file
    selected_file=$(fzf)
    if [[ -n $selected_file ]]; then
        local full_path
        full_path=$(realpath "$selected_file")
        
        # Print the full path
        echo "DIR-PATH: $full_path"
        if command -v wl-copy &> /dev/null; then
            # Linux with Wayland
            echo -n "$full_path" | wl-copy
            echo "(Copied to clipboard)"
    fi
    fi
}



#yazi custom bind key
alias y='yazi'






# fizzle finder custom bind key
f() {
    local file
    file=$(fzf)   # Launch fzf to select a file
    if [[ -n $file ]]; then
        nvim "$file"   # Open the selected file in Neovim
    fi
}

yf() {
    local file
    file=$(fzf)   # Launch fzf to select a file
    if [[ -n $file ]]; then
        yazi "$file"   # Open the selected file in Neovim
    fi
}


imgf() {
    local file
    file=$(fzf)   # Launch fzf to select a file
    if [[ -n $file ]]; then
        swayimg "$file"   # Open the selected file in Neovim
    fi
}

cdf() {
    # Use fzf to select a file or directory
    local selected
    selected=$(fzf)
    if [[ -n $selected ]]; then
        # Get the full path
        local full_path
        full_path=$(realpath "$selected")
        
        # Get the directory containing the file
        local dir
        dir=$(dirname "$full_path")
        
        # Change to that directory
        cd "$dir" || return

        # Optional: print the new directory
        echo "Changed directory to: $dir"
    fi
  }


export TERM=alacritty
# Only start tmux automatically in Alacritty
if [ -n "$ALACRITTY_WINDOW_ID" ] && [ -z "$TMUX" ]; then
    exec tmux
fi




