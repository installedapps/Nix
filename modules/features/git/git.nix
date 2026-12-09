{ self, ... }:

{
  flake.nixosModules.git = { pkgs, ... }: {

    programs.git = {
      enable = true;

      config = {
        init.defaultBranch = "main";

        pull.rebase = true;

        push.autoSetupRemote = true;

        core.editor = "hx";

        fetch.prune = true;
      };
    };

    environment.systemPackages = with pkgs; [
      gh
      openssh
    ];

    programs.ssh.startAgent = true;
  };
}
