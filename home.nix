{ config, pkgs, ... }:

{
  home.username = "ondrej";
  home.homeDirectory = "/Users/ondrej";

  # Home-Manager itself
  programs.home-manager.enable = true;

  # Example packages
  home.packages = with pkgs; [
    git
    htop
    curl
    fd
    bat
    claude-code
    uv
    # fira-code -- fonts installed via Nix aren't visible to macOS GUI apps
    # (like Kitty), they must be installed system-wide via Homebrew or manually.
  ];

  programs.neovim = {
    enable = true;
    vimAlias = true;
    extraConfig = builtins.readFile ./nvim/init.vim;
    plugins = with pkgs.vimPlugins; [
      catppuccin-nvim
      fzf-vim
      fzf-wrapper
      nerdcommenter
      nerdtree
      vim-airline
      vim-cpp-enhanced-highlight
      vim-fish
      vim-fugitive
      vim-nix
      vim-rhubarb
    ];
  };

  programs.tmux = {
    enable = true;
    clock24 = true;
    extraConfig = ''
      set-option -g default-shell ${pkgs.fish}/bin/fish
    '' + builtins.readFile ./tmux.conf;
    plugins = with pkgs.tmuxPlugins; [
      sensible
      yank
      {
        plugin = catppuccin;
        extraConfig = ''
          set -g @catppuccin_flavor "mocha"
          set -g @catppuccin_window_status_style "rounded"
          set -g @catppuccin_session_icon ""
          set -g @catppuccin_status_session_icon_bg "#{E:@thm_green}"
          set -g @catppuccin_status_session_text_bg "#{E:@thm_green}"
          set -g @catppuccin_status_session_text_fg "#{E:@thm_crust}"
          set -g @catppuccin_date_time_icon ""
          set -g @catppuccin_date_time_text "%Y-%m-%d %H:%M:%S"
          set -g @catppuccin_status_date_time_icon_bg "#{E:@thm_blue}"
          set -g @catppuccin_status_date_time_text_bg "#{E:@thm_blue}"
          set -g @catppuccin_status_date_time_text_fg "#{E:@thm_crust}"
          set -g @catppuccin_window_default_text " #{=/100/...:pane_title}"
          set -g @catppuccin_window_current_text " #{=/100/...:pane_title}"
          set -g status-interval 1
          set -g status-right "#{E:@catppuccin_status_session}#{E:@catppuccin_status_date_time}"
        '';
      }
    ];
  };

  programs.fzf = {
    enable = true;
    enableFishIntegration = false; # fzf.fish plugin handles this
  };

  # VS Code is launched from the macOS .app in /Applications (downloaded directly
  # from Microsoft) — Nix and macOS GUI apps don't mix well. The Nix-installed
  # vscode here is redundant on disk but is required by home-manager's vscode
  # module: it reads product.json from the package to derive things like
  # nameShort/nameLong. Tried pkgs.emptyDirectory but it fails for that reason.
  # Settings and extensions go to ~/Library/Application Support/Code/User/ and
  # ~/.vscode/extensions/ — paths both the macOS .app and the Nix CLI read from.
  programs.vscode = {
    enable = true;
    # mutableExtensionsDir = true lets the Marketplace UI install extensions
    # alongside the Nix-managed ones. Used here so Anthropic.claude-code can be
    # installed via the UI (it's not in nixpkgs' curated extension set, and
    # adding it via extensionsFromVscodeMarketplace would mean chasing
    # version+sha256 bumps every release).
    mutableExtensionsDir = true;
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        vscodevim.vim
        catppuccin.catppuccin-vsc
        # ms-python.python -- pulled via marketplace; its nixpkgs derivation
        # depends on jedi-language-server which fails to build against Python 3.13
        ms-toolsai.jupyter
        ms-toolsai.jupyter-renderers
      ];
      userSettings = {
        "workbench.colorTheme" = "Catppuccin Mocha";
        "editor.fontFamily" = "Fira Code";
        "editor.fontSize" = 13.5;
        "editor.fontLigatures" = true;
        "vim.useSystemClipboard" = true;
        "python.terminal.activateEnvironment" = true;
        "editor.accessibilitySupport" = "off";
        "claudeCode.preferredLocation" = "panel";
        "jupyter.interactiveWindow.creationMode" = "perFile";
        "notebook.output.fontFamily" = "Fira Code";
        "notebook.output.fontSize" = 13.5;
      };
    };
  };
  programs.git = {
    enable = true;
    settings = {
      user.name = "Ondrej Slamecka";
      user.email = "ondrej@slamecka.cz";
    };
  };

  programs.fish = {
    enable = true;
    shellInit = builtins.readFile ./fish/config.fish;
    # Home-Manager places plugin loader files in ~/.config/fish/conf.d/, which
    # fish sources automatically. nix-env.fish adds /nix/var/nix/profiles/default/bin
    # and ~/.nix-profile/bin to PATH, making nix and all user-installed packages available.
    plugins = [
      {
        name = "nix-env.fish";
        # Not in nixpkgs' fishPlugins under a known name (tried nix-env-fish);
        # pinning manually until that's verified.
        src = pkgs.fetchFromGitHub {
          owner = "lilyball";
          repo = "nix-env.fish";
          rev = "7b65bd228429e852c8fdfa07601159130a818cfa";
          sha256 = "069ybzdj29s320wzdyxqjhmpm9ir5815yx6n522adav0z2nz8vs4";
        };
      }
      {
        name = "fzf-fish";
        src = pkgs.fishPlugins.fzf-fish.src;
      }
      {
        name = "catppuccin-fish";
        # Not in nixpkgs' fishPlugins under a known name; pinning manually.
        src = pkgs.fetchFromGitHub {
          owner = "catppuccin";
          repo = "fish";
          rev = "5fc5ae9c2ec22eb376cb03ce76f0d262a38960f3";
          sha256 = "19qd700wj0h7k68fs27qa1b1qzs8ccd8rw6qpml3ccyffxhmd8yw";
        };
      }
    ];
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableFishIntegration = true;
    # Override the package to skip tests that hang on macOS
    package = pkgs.direnv.overrideAttrs (oldAttrs: {
      doCheck = false;
    });
  };

  # App-switching via Caps Lock + number. Caps Lock is remapped to Right Control
  # by Karabiner-Elements at the driver level, so skhd sees rctrl with no
  # CGEventTap conflict. After each home-manager switch that updates skhd,
  # re-grant Accessibility in System Settings → Privacy & Security → Accessibility.
  services.skhd = {
    enable = true;
    config = ''
      rctrl - 1 : open -a "WhatsApp"
      rctrl - 2 : open -a "Safari"
      rctrl - 3 : open -a "Visual Studio Code"
      rctrl - 4 : open -a "kitty"
      rctrl - 5 : open -a "Obsidian"
      rctrl - 6 : open -a "Claude"
      rctrl - 7 : open -a "Music"
    '';
  };

  home.file = {
    ".config/kitty".source = ./kitty;
    ".config/fish/functions".source = ./fish/functions;
  };

  # Let Home-Manager manage ~/.zshrc and similar
  home.stateVersion = "26.05";
}

