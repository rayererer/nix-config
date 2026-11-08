{
  pkgs,
  lib,
  config,
  helpers,
  ...
}: let
  hyprCfg = config.my.desktops.hyprland;
  cfg = hyprCfg.moduleCfg.monitorNavigation;

  inherit (helpers.hyprland.hyprlandHelpers) dsp bind;
in {
  options.my.desktops.hyprland = {
    moduleCfg.monitorNavigation = {
      enable = lib.mkEnableOption "Enable the monitor navigation module.";
    };
  };

  config = lib.mkIf cfg.enable {
    wayland.windowManager.hyprland = {
      settings = {
        bind = [
          (bind "${hyprCfg.mainModKey} + less" (dsp.focusMonitor "-1"))
          (bind "${hyprCfg.mainModKey} + ${hyprCfg.moveModKey} + less" (dsp.moveMonitor "-1"))
        ];
      };
    };
  };
}
