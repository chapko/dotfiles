export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

# required for lazygit
export COLORTERM=truecolor

export LANG=en_US.UTF-8
export EDITOR=nvim
export GPG_TTY=$(tty)      # https://stackoverflow.com/a/40528629

export BAT_THEME="Solarized (light)"

# Docker on Mac
if test -d "$HOME/.docker/bin"; then
  export PATH="$PATH:/Users/eugene/.docker/bin"
fi

# MacPorts
if test -f /opt/local/bin/port; then
  export PATH="/opt/local/bin:/opt/local/sbin:$PATH"
fi
