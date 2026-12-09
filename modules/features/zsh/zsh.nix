{ inputs, config, ... }:

{
  flake.wrappers.zsh = { pkgs, ... }: {
    imports = [
      inputs.wrapper-modules.wrapperModules.zsh
    ];

    zshAliases = {
      # File management
      ls = "${pkgs.lsd}/bin/lsd --icon=auto";
      ll = "${pkgs.lsd}/bin/lsd -lh --icon=auto";
      la = "${pkgs.lsd}/bin/lsd -a --icon=auto";
      lt = "${pkgs.lsd}/bin/lsd --tree --icon=auto";

      # Utilities
      man = "man -P '${pkgs.bat}/bin/bat -p'";
      cat = "${pkgs.bat}/bin/bat";
      grep = "${pkgs.ripgrep}/bin/rg";
      c = "clear";

      # NixOS
      rebuild = "sudo nixos-rebuild switch --flake /etc/nixos#myMachine";
      update = "sudo nix flake update --flake /etc/nixos";
      garbage = "nix-collect-garbage -d";

      # Git
      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";
    };

    zshrc.content = ''
      # History
      HISTFILE="$HOME/.zsh_history"
      HISTSIZE=10000
      SAVEHIST=10000

      setopt SHARE_HISTORY
      setopt HIST_IGNORE_DUPS

      # Completion
      autoload -Uz compinit
      compinit -d "$HOME/.zcompdump"

      zstyle ':completion:*' menu select
      zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

      # Carapace
      export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'
      zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'
      source <(${pkgs.carapace}/bin/carapace _carapace)

      # FZF
      source <(${pkgs.fzf}/bin/fzf --zsh)

      # Zoxide
      eval "$(${pkgs.zoxide}/bin/zoxide init zsh)"

      # Autosuggestions
      source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh

      # Syntax highlighting (load last)
      source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

      # Oh My Posh
      eval "$(${pkgs.oh-my-posh}/bin/oh-my-posh init zsh --config ${./config.toml})"
    '';
  };

  flake.nixosModules.zsh = { pkgs, ... }: {
    imports = [
      config.flake.wrappers.zsh.install
    ];

    environment.systemPackages = with pkgs; [
      zoxide
      fzf
      carapace
      lsd
      bat
      ripgrep
      oh-my-posh
    ];

    wrappers.zsh = {
      enable = true;
      asSystemDefault = true;
    };
  };

}
