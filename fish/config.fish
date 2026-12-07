# init commands
fish_ssh_agent

# global environment
set EDITOR vim

# cargo setup
set PATH $PATH $HOME/.cargo/bin

# aliases
alias ls="exa -la"
alias cls="clear"
alias reload="source $HOME/.config/fish/config.fish"
alias cfg="vim $HOME/.config/fish/config.fish"
alias exit="wsl.exe --shutdown"
alias dev="cd $HOME/www"

# asdf-vm setup
if test -z $ASDF_DATA_DIR
  set _asdf_shims "$HOME/.asdf/shims"
else
  set _asdf_shims "$ASDF_DATA_DIR/shims"
end

if not contains $_asdf_shims $PATH
  set -gx --prepend PATH $_asdf_shims
end
set --erase _asdf_shims

# pnpm setup
set -gx PNPM_HOME "$HOME/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end

# starship init
starship init fish | source
