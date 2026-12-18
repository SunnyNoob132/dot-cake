#!/bin/zsh

# Docker Desktop (must be before compinit)
fpath=($HOME/.docker/completions $fpath)

# fnm
eval "$(fnm env --use-on-cd --version-file-strategy=recursive --log-level=quiet)"
