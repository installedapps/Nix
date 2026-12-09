{ inputs, config, ... }:

{
  flake.wrappers.helix = { pkgs, ... }: {
    imports = [
      inputs.wrapper-modules.wrapperModules.helix
    ];

    settings = {
      theme = "tokyonight";

      editor = {
        line-number = "relative";
        cursorline = true;
        mouse = true;
        auto-save = true;

        indent-guides.render = true;

        cursor-shape = {
          insert = "bar";
          normal = "block";
          select = "underline";
        };
      };
    };

    languages = {
      language-server.nil = {
        command = "${pkgs.nil}/bin/nil";
      };

      language = [
        {
          name = "nix";
          language-servers = [ "nil" ];
          auto-format = true;

          formatter = {
            command = "${pkgs.nixfmt}/bin/nixfmt";
            args = [ "-" ];
          };
        }
      ];
    };
  };

  flake.nixosModules.helix = {
    imports = [
      config.flake.wrappers.helix.install
    ];

    wrappers.helix.enable = true;
  };
}
