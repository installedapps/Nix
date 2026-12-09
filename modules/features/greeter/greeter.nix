{ self, inputs, ... }:

{
  flake.nixosModules.noctalia-greeter = { pkgs, lib, ... }: {
    services.displayManager.noctalia-greeter = {
      enable = true;

      settings = {
        sessions.default = "mangowc";
        cursor.size = 24;
        keyboard.layout = "us";
      };
    };
  };
}
