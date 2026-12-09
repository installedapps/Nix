{ self, ... }:

{
  flake.nixosModules.user = {
    imports = [
      self.nixosModules.zsh
    ];

    users.users.user01 = {
      isNormalUser = true;
      description = "user01";

      extraGroups = [
        "wheel"
        "networkmanager"
      ];
    };
  };
}
