{

  self,
  inputs,
  ...

}:

{

  flake.nixosModules.luciole = { pkgs, ... }: {

    imports = [ inputs.luciole.nixosModules.default ];

    programs.luciole = {
      enable = true;
    };

    services.gvfs.enable = true;
  };

}
