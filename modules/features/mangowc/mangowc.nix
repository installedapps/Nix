{ inputs, config, ... }:

{
  flake.wrappers.mangowc = { pkgs, ... }: {

    imports = [
      inputs.wrapper-modules.wrapperModules.mangowc
    ];

    settings = {

      # Disable visual effects
      blur = 0;
      blur_layer = 0;
      shadows = 0;
      layer_shadows = 0;
      animations = 0;
      layer_animations = 0;

      # Window appearance
      border_radius = 0;
      border_px = 2;

      focused_opacity = 1.0;
      unfocused_opacity = 1.0;

      border_color = "0x414868ff";
      focus_color = "0x7aa2f7ff";
      root_color = "0x1a1b26ff";

      # Window gaps
      gap_inner_horizontal = 5;
      gap_inner_vertical = 5;
      gap_outer_horizontal = 5;
      gap_outer_vertical = 5;

      # General behaviour
      sloppy_focus = 0;
      warp_cursor = 0;
      enable_hotarea = 0;
      cursor_size = 24;

      # Keyboard
      repeat_rate = 25;
      repeat_delay = 400;
      xkb_rules_layout = "us";

      # Workspaces
      tag_rule = builtins.genList (i: "id:${toString (i + 1)},layout_name:tile") 9;

      # Autostart
      exec_once = [
        "noctalia"
      ];

      # Keybindings
      bind = [

        # Applications
        "SUPER,Return,spawn,ghostty"
        "SUPER,space,spawn,noctalia msg panel-toggle launcher"
        "SUPER,s,spawn,noctalia msg panel-toggle control-center"
        "SUPER,comma,spawn,noctalia msg settings-toggle"

        # Session management
        "SUPER,q,killclient"
        "SUPER+SHIFT,e,quit"
        "SUPER+SHIFT,r,reload_config"

        # Window states
        "SUPER,f,togglefullscreen"
        "SUPER,v,togglefloating"

        # Window focus
        "SUPER,h,focusdir,left"
        "SUPER,j,focusdir,down"
        "SUPER,k,focusdir,up"
        "SUPER,l,focusdir,right"

        # Move windows
        "SUPER+SHIFT,h,move_client,left"
        "SUPER+SHIFT,j,move_client,down"
        "SUPER+SHIFT,k,move_client,up"
        "SUPER+SHIFT,l,move_client,right"

        # Switch workspaces
        "SUPER,1,view,1,0"
        "SUPER,2,view,2,0"
        "SUPER,3,view,3,0"
        "SUPER,4,view,4,0"
        "SUPER,5,view,5,0"
        "SUPER,6,view,6,0"
        "SUPER,7,view,7,0"
        "SUPER,8,view,8,0"
        "SUPER,9,view,9,0"

        # Move windows to workspaces
        "SUPER+SHIFT,1,tag,1,0"
        "SUPER+SHIFT,2,tag,2,0"
        "SUPER+SHIFT,3,tag,3,0"
        "SUPER+SHIFT,4,tag,4,0"
        "SUPER+SHIFT,5,tag,5,0"
        "SUPER+SHIFT,6,tag,6,0"
        "SUPER+SHIFT,7,tag,7,0"
        "SUPER+SHIFT,8,tag,8,0"
        "SUPER+SHIFT,9,tag,9,0"

        # Media controls
        "NONE,XF86AudioRaiseVolume,spawn,noctalia msg volume-up"
        "NONE,XF86AudioLowerVolume,spawn,noctalia msg volume-down"
        "NONE,XF86AudioMute,spawn,noctalia msg volume-mute"
      ];

      # Mouse bindings
      mousebind = [
        "SUPER,btn_left,moveresize,curmove"
        "SUPER,btn_right,moveresize,curresize"
      ];

    };
  };

  flake.nixosModules.mangowc = { pkgs, ... }: {

    imports = [
      config.flake.wrappers.mangowc.install
    ];

    wrappers.mangowc.enable = true;

    services.displayManager.sessionPackages = [
      (
        (pkgs.writeTextDir "share/wayland-sessions/mangowc.desktop" ''
          [Desktop Entry]
          Name=MangoWC
          Comment=MangoWC Wayland compositor
          Exec=mango
          Type=Application
          DesktopNames=mango
        '').overrideAttrs
          (old: {
            passthru = (old.passthru or { }) // {
              providedSessions = [ "mangowc" ];
            };
          })
      )
    ];
  };

}
