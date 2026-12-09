{

  self,

  ...

}:

{

  flake.nixosModules.core =
    { pkgs, ... }:
    let

      modules = with self.nixosModules; [

        bluetooth

        locale

        ssh
        user

      ];

    in
    {

      imports = modules;

    };

}
