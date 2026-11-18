if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Use the catpuccin mocha theme
fish_config theme choose "catppuccin-mocha"

# Use Vi keybindings
fish_vi_key_bindings

# Disable the fish greeting
set -U fish_greeting

fish_add_path "$HOME/.local/bin"
fish_add_path "$HOME/.cargo/bin"

# Tmux sessionizer.
# alias tms='tmux a -t (tmux ls | cut -d \':\' -f 1 | fzf)'
alias tmuxnew='tmux new -s (pwd)'
alias cdf='cd (find -type d | fzf)'

# Some power setting stuff
alias savepower="sudo x86_energy_perf_policy power"
alias highperf="sudo x86_energy_perf_policy performance"

# obsidian
set --export OBSIDIAN_VAULT_PATH "$HOME/Documents/obsidian-vault"

# opencode
fish_add_path $HOME/.opencode/bin

# easyeffects: workaround for upstream crash bug wwmm/easyeffects#5456
# (SIGSEGV when the window opens directly on the Output/Input plugins page
# with a restored chain; Qt 6.12 + easyeffects 8.3.2). Start without the
# window, open it from the tray. Remove once fixed upstream.
alias easyeffects="easyeffects --hide-window"
