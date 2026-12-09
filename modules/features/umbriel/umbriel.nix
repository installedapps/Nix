{ inputs, config, ... }:

let
  umbrielWrapper = config.flake.wrappers.umbriel;
in
{
  flake.wrappers.umbriel = { pkgs, ... }: {

    imports = [
      inputs.wrapper-modules.wrapperModules.umbriel
    ];

    package = inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default;

    enableConfigHotReload = true;
    enableConfigValidation = false;

    settings = {

      # General
      general.autostart = [ "noctalia" ];

      # Layout
      layout = {
        mode = "scrolling";
        gap = 5;
      };

      # Input
      input.keyboard.layout = "us";

      # Window rules
      window_rule = [
        {
          blur = true;
        }

        {
          match.app_id = "^dev.noctalia.Noctalia$";
          default_floating = true;
          default_floating_size_px = {
            width = 1020;
            height = 900;
          };
        }

        {
          match.app_id = "^dev.noctalia.UmbrielSharePicker$";
          default_floating = true;
          default_floating_size_px = {
            width = 800;
            height = 600;
          };
        }

        {
          match.title = "^(Picture-in-Picture|Picture in picture)$";
          default_floating = true;
          default_maximize = false;
          default_position = {
            x = 20;
            y = 20;
            anchor = "bottom_right";
          };
        }

        {
          match.title = "^notificationtoasts_.+_desktop";
          default_position = {
            x = 0;
            y = 0;
            anchor = "bottom_right";
          };
          default_focused = false;
          default_pinned = true;
        }
      ];

      # Layer rules
      layer_rule = [
        {
          match.namespace = "noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
          blur = true;
          blur_ignore_alpha = 0.4;
          blur_popups = true;
        }

        {
          match.namespace = "^noctalia-(notification|dock|panel|attached-panel|osd)$";
          blur_optimized = false;
        }
      ];

      # Hot corners
      hot_corners.top_left = [
        {
          enabled = true;
          delay_ms = 500;
          action = "overview-open";
        }
      ];

      # Keybindings
      keybinds = {

        # General
        "Mod+Return" = "spawn ghostty";
        "Mod+Q" = "window-close";
        "Mod" = "spawn noctalia msg panel-toggle launcher";
        "Mod+Escape" = "session-quit";

        # Window focus
        "Mod+Left" = "window-focus-left";
        "Mod+Down" = "window-focus-down";
        "Mod+Up" = "window-focus-up";
        "Mod+Right" = "window-focus-right";

        "Mod+H" = "window-focus-left";
        "Mod+J" = "window-focus-down";
        "Mod+K" = "window-focus-up";
        "Mod+L" = "window-focus-right";

        "Mod+F1" = "window-focus-next";

        # Window movement
        "Mod+Shift+Left" = "column-move-left";
        "Mod+Shift+Down" = "window-move-down";
        "Mod+Shift+Up" = "window-move-up";
        "Mod+Shift+Right" = "column-move-right";

        # Window state and layout
        "Mod+T" = {
          action = "window-toggle-floating";
          repeat = false;
        };

        "Mod+Shift+T" = {
          action = "window-focus-switch-floating";
          repeat = false;
        };

        "Mod+P" = {
          action = "window-toggle-pinned";
          repeat = false;
        };

        "Mod+M" = {
          action = "window-toggle-maximize-to-edges";
          repeat = false;
        };

        "Mod+F" = {
          action = "window-toggle-fullscreen";
          repeat = false;
        };

        "Mod+Ctrl+F" = {
          action = "window-toggle-maximize";
          repeat = false;
        };

        # Window resizing
        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Shift+R" = "window-cycle-primary-extent-back";

        "Mod+Minus" = "window-modify-primary-extent -0.02";
        "Mod+Equal" = "window-modify-primary-extent +0.02";

        "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
        "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";

        # Window consumption
        "Mod+Comma" = "window-consume-left";
        "Mod+Period" = "window-consume-right";
        "Mod+Ctrl+Comma" = "window-consume-from-left";
        "Mod+Ctrl+Period" = "window-consume-from-right";

        # Dwindle layout
        # "Mod+Alt+T" = "layout-toggle-split";

        # Tabbed windows
        "Mod+W" = {
          action = "column-toggle-tabbed";
          repeat = false;
        };

        "Mod+Alt+Right" = "column-focus-tab-next";
        "Mod+Alt+Left" = "column-focus-tab-previous";

        # Mouse wheel
        "Mod+WheelUp" = "window-focus-left";
        "Mod+WheelDown" = "window-focus-right";

        # Overview
        "Mod+O" = {
          action = "overview-toggle";
          repeat = false;
        };

        # Workspace movement between outputs
        # "Mod+Ctrl+Page_Down" = "workspace-move-to-output-next";
        # "Mod+Ctrl+Page_Up" = "workspace-move-to-output-previous";
        # "Mod+Ctrl+W" = "workspace-move-to-output current WEB --output DP-1";

        # Workspace switching
        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";
        "Mod+7" = "workspace-switch 7";
        "Mod+8" = "workspace-switch 8";
        "Mod+9" = "workspace-switch 9";

        # Move windows between workspaces
        "Mod+Shift+1" = "window-move-to-workspace 1";
        "Mod+Shift+2" = "window-move-to-workspace 2";
        "Mod+Shift+3" = "window-move-to-workspace 3";
        "Mod+Shift+4" = "window-move-to-workspace 4";
        "Mod+Shift+5" = "window-move-to-workspace 5";
        "Mod+Shift+6" = "window-move-to-workspace 6";
        "Mod+Shift+7" = "window-move-to-workspace 7";
        "Mod+Shift+8" = "window-move-to-workspace 8";
        "Mod+Shift+9" = "window-move-to-workspace 9";

        # Scratchpad
        "Mod+Shift+Space" = {
          action = "window-move-to-scratchpad";
          repeat = false;
        };

        "Mod+Space" = "scratchpad-toggle";

        "Mod+Ctrl+Space" = {
          action = "window-restore-from-scratchpad";
          repeat = false;
        };

        "Mod+Tab" = "scratchpad-focus-next";

        # Audio
        "XF86AudioRaiseVolume" = {
          action = "spawn noctalia msg volume-up";
          allow_when_locked = true;
        };

        "XF86AudioLowerVolume" = {
          action = "spawn noctalia msg volume-down";
          allow_when_locked = true;
        };

        "XF86AudioMute" = {
          action = "spawn noctalia msg volume-mute";
          allow_when_locked = true;
          repeat = false;
        };

        # Media controls
        "XF86AudioPlay" = {
          action = "spawn noctalia msg media toggle";
          allow_when_locked = true;
          repeat = false;
        };

        "XF86AudioNext" = {
          action = "spawn noctalia msg media next";
          allow_when_locked = true;
        };

        "XF86AudioPrev" = {
          action = "spawn noctalia msg media previous";
          allow_when_locked = true;
        };

        # Brightness
        "XF86MonBrightnessUp" = {
          action = "spawn noctalia msg brightness-up";
          allow_when_locked = true;
        };

        "XF86MonBrightnessDown" = {
          action = "spawn noctalia msg brightness-down";
          allow_when_locked = true;
        };
      };
    };
  };

  # NixOS integration
  flake.nixosModules.umbriel = { config, ... }: {

    imports = [
      inputs.umbriel.nixosModules.default
      umbrielWrapper.install
    ];

    wrappers.umbriel.enable = true;

    programs.umbriel = {
      enable = true;
      package = config.wrappers.umbriel.wrapper;
    };
  };
}
