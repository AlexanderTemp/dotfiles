if status is-interactive
    starship init fish | source

    # the theme brblack gets lost on the translucent terminal
    set -g fish_color_autosuggestion 9a98a8

    if type -q zoxide
        zoxide init fish --cmd cd | source
    end

    if type -q fzf
        fzf --fish | source
    end

    if type -q atuin
        atuin init fish --disable-up-arrow | source
    end
end

fish_add_path /opt/nvim/bin $HOME/.bun/bin $HOME/.dotnet $HOME/.dotnet/tools $HOME/.config/herd-lite/bin

set -gx DOTNET_ROOT $HOME/.dotnet

set -gx BUN_INSTALL $HOME/.bun

set -gx GOPATH $HOME/go
fish_add_path $GOPATH/bin

set -gx PYENV_ROOT $HOME/.pyenv
fish_add_path $PYENV_ROOT/bin

set -gx SDKMAN_DIR $HOME/.sdkman
set -gx JAVA_HOME $SDKMAN_DIR/candidates/java/current
fish_add_path -p $JAVA_HOME/bin
fish_add_path -p $SDKMAN_DIR/candidates/gradle/current/bin

fish_add_path $HOME/.local/bin

if type -q pyenv
    pyenv init - | source
end

if test -f ~/.adas-cli/.adas-cli-completion-fish
    source ~/.adas-cli/.adas-cli-completion-fish
end

fish_add_path $HOME/.opencode/bin

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH
