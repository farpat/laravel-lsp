#!/usr/bin/env bash
# Install the server from this repo for the Laravel VS Code extension. Safe to run again.
set -euo pipefail

dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

composer install --quiet --no-interaction --working-dir="$dir"

mkdir -p "$HOME/.local/bin"
ln -sfn "$dir/bin/laravel-lsp-dev" "$HOME/.local/bin/laravel-lsp-dev"
echo "laravel-lsp-dev installed (set Laravel.lsp.path to $HOME/.local/bin/laravel-lsp-dev)"
