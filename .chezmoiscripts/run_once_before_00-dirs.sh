#!/bin/bash

set -euo pipefail

# Directories expected by the XDG exports in ~/.config/zsh/env.d
XDG_CACHE_HOME="$HOME/.cache"
XDG_DATA_HOME="$HOME/.local/share"
XDG_STATE_HOME="$HOME/.local/state"

mkdir -p "$XDG_CACHE_HOME"/{tlrc,zsh}
mkdir -p "$XDG_DATA_HOME"/{dotnet,go,NugetPackages,tmux,zoxide}
mkdir -p "$XDG_STATE_HOME"/{less,zsh}
