{ inputs, config, ... }:

{
  flake.wrappers.ghostty = { pkgs, ... }: {
    imports = [
      inputs.wrapper-modules.wrapperModules.ghostty
    ];

    settings = {

      font-size = 14;

      theme = "Blue Matrix";

      window-decoration = "false";

    };

  };

  flake.nixosModules.ghostty = {

    imports = [

      config.flake.wrappers.ghostty.install

    ];

    wrappers.ghostty.enable = true;
  };

}
