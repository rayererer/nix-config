{
  pkgs,
  lib,
  config,
  helpers,
  ...
}: let
  deskCfg = config.my.desktops;
  hyprCfg = deskCfg.hyprland;
  cfg = hyprCfg.moduleCfg.core;

  inherit (helpers.hyprland.hyprlandHelpers) dsp bind;

  quitCommand =
    if hyprCfg.useUWSM
    then (dsp.exec "uwsm stop")
    else dsp.exit;
in {
  options.my.desktops.hyprland = {
    moduleCfg.core = {
      enable = lib.mkEnableOption {
        description = "Enable core module.";
      };
    };

    mainModKey = lib.mkOption {
      type = lib.types.str;
      description = "String of the key to use as mainMod (default is 'SUPER').";
      default = "SUPER";
    };

    moveModKey = lib.mkOption {
      type = lib.types.str;
      description = "String of the key to use as the main mod key to move stuff around";
      default = "SHIFT";
    };

    resizeModKey = lib.mkOption {
      type = lib.types.str;
      description = "String of the key to use as the main mod key to resize stuff";
      default = "CTRL";
    };
  };

  config = lib.mkIf cfg.enable {
    wayland.windowManager.hyprland = {
      settings = {
        bind = [
          (bind "${hyprCfg.mainModKey} + Q" dsp.closeWindow)
          (bind "${hyprCfg.mainModKey} + BACKSPACE" quitCommand)
        ];
      };
    };
  };
}
