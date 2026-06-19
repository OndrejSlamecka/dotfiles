# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a macOS (Apple Silicon / aarch64-darwin) dotfiles repo managed with **Nix Flakes + Home-Manager**. All configuration is declarative Nix — no shell scripts, no symlinks.

## Key Commands

Apply changes after editing `home.nix` or `flake.nix`:
```
home-manager switch --flake .#ondrej
```

Update flake inputs (dependencies):
```
nix flake update
```

## Architecture

Two files define the entire setup:

- **`flake.nix`** — Declares inputs (nixpkgs unstable, home-manager, claude-code overlay) and exposes the `homeConfigurations.ondrej` output. Enables unfree packages for `claude-code`.
- **`home.nix`** — The Home-Manager module. Defines installed packages, program configuration (git, fish, zsh), and user metadata.

All changes to packages or dotfiles go in `home.nix`. The `flake.lock` pins all dependency versions for reproducibility.
