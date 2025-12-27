# Init commands
set FISH_PROMPT_ADD_NEWLINE false
fish_ssh_agent

# Set Variables
set PATH $PATH $HOME/.cargo/bin

# Aliases
alias exit="wsl.exe --shutdown"
alias cls="clear"
alias dev="cd $HOME/www"
alias reload="source $HOME/.config/fish/config.fish"
alias cfg="nvim $HOME/.config/fish/config.fish"
alias ls="exa -la --icons"
alias htop="ytop"
alias vim="nvim"

# Golang
export EDITOR=nvim
#set GOROOT $HOME/go
#set GOPATH $HOME/go
#set PATH $PATH $GOROOT/bin
#set PATH $PATH $HOME/.local/bin
set PATH $PATH $HOME/.pulumi/bin

# Init Starship Prompt
starship init fish | source

# Init ASDF
# ASDF configuration code
# ASDF configuration code
if test -z $ASDF_DATA_DIR
    set _asdf_shims "$HOME/.asdf/shims"
else
    set _asdf_shims "$ASDF_DATA_DIR/shims"
end

# Do not use fish_add_path (added in Fish 3.2) because it
# potentially changes the order of items in PATH
if not contains $_asdf_shims $PATH
    set -gx --prepend PATH $_asdf_shims
end
set --erase _asdf_shims

asdf completion fish >~/.config/fish/completions/asdf.fish
