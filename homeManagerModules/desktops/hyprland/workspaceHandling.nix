{
  pkgs,
  lib,
  config,
  helpers,
  ...
}: let
  hyprCfg = config.my.desktops.hyprland;
  cfg = hyprCfg.moduleCfg.workspaceHandling;

  inherit (helpers.hyprland.hyprlandHelpers) dsp bind;
in {
  options.my.desktops.hyprland = {
    moduleCfg.workspaceHandling = {
      enable = lib.mkEnableOption "Enable the workspace handling module.";
    };
  };

  config = lib.mkIf cfg.enable {
    wayland.windowManager.hyprland = {
      settings = {
        bind =
          []
          ++ builtins.concatLists (
            builtins.genList (
              i: let
                ws = i + 1;
              in [
                (bind "${hyprCfg.mainModKey} + code:1${toString i}" (dsp.focusWorkspace ws))
                (bind "${hyprCfg.mainModKey} + ${hyprCfg.moveModKey} + code:1${toString i}" (dsp.moveToWorkspace ws))
              ]
            )
            9
          );
      };
    };
  };
}
