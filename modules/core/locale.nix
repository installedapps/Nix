{ self, inputs, ... }:

{

  flake.nixosModules.locale = { pkgs, lib, ... }: {

    time.timeZone = "Australia/Melbourne";
    i18n.defaultLocale = "en_AU.UTF-8";

    services.xserver.xkb = {

      layout = "us";
      variant = "";

    };

    console.keyMap = "us";

  };

}
