## Initial setup

```
cd ~/dotfiles
nix run .#homeConfigurations.ondrej.activationPackage
echo "/Users/ondrej/.nix-profile/bin/fish" | sudo tee -a /etc/shells
chsh -s /Users/ondrej/.nix-profile/bin/fish
```

After that, `home-manager switch --flake .#ondrej` is the normal way to re-apply changes.

Manual steps not covered by Nix:

- Install Kitty (macOS `.app`, not available via Nix for GUI apps)
- Install Fira Code font system-wide (Nix-installed fonts aren't visible to macOS GUI apps)
- Activate fish theme: `fish_config theme choose "Catppuccin Mocha"`
- Add computer tab to Finder: Finder > Settings > Sidebar > [Computer name]
- Install VS Code as a macOS `.app` (Home-Manager only manages extensions and settings, not VS Code itself)
- Install the Claude Code extension from the VS Code Marketplace (not declared in `home.nix` — see comment there for why)

## Karabiner-Elements

Install Karabiner-Elements from karabiner-elements.pqrs.org (not in nixpkgs). It remaps Caps Lock → Right Control at the driver level, which skhd then sees as `rctrl` with no conflicts.

- Simple Modifications: `caps_lock` → `right_control`

## Updating packages

Update all flake inputs (nixpkgs, home-manager, claude-code, etc.) and apply:
```
nix flake update && home-manager switch --flake .#ondrej
```

To update a single input only (e.g. claude-code):
```
nix flake update claude-code && home-manager switch --flake .#ondrej
```
