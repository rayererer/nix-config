{
  pkgs,
  lib,
  config,
  ...
}: let
  hyprCfg = config.my.desktops.hyprland;
  cfg = hyprCfg.moduleCfg.monitors;
  availableMonitors = {
    homeSamsung = {
      output = "desc:Samsung Electric Company LC27G7xT H4ZNA02155";
      mode = "2560x1440@240";
      scale = "1";
      position = "auto-center-left";
    };
    homeROG = {
      output = "desc:ASUSTek COMPUTER INC ROG PG278QR #ASMMXfXCBXrd";
      mode = "2560x1440@144";
      scale = "1";
      position = "auto-center-right";
    };
    schoolHard = {
      output = "eDP-1";
      mode = "1920x1080@60";
      scale = "1";
    };
  };
in {
  options.my.desktops.hyprland = {
    moduleCfg.monitors = {
      enable = lib.mkEnableOption "Enable the monitor config module.";
    };

    monitors = lib.mkOption {
      type = lib.types.listOf (lib.types.enum (builtins.attrNames availableMonitors));
      default = [];
      description = ''
        List of monitors you want to enable, defined by name, to add
        more available monitors, see the module.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    wayland.windowManager.hyprland = {
      settings = {
        monitor = map (name: availableMonitors.${name}) hyprCfg.monitors;
      };
    };
  };
}
