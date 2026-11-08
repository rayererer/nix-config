{
  pkgs,
  lib,
  config,
  helpers,
  ...
}: let
  hyprCfg = config.my.desktops.hyprland;
  cfg = hyprCfg.moduleCfg.windowNavigation;

  inherit (helpers.hyprland.hyprlandHelpers) bind dsp;

  forEveryDirection = {
    mods,
    dispatcher,
    actions,
  }:
    builtins.concatLists
    (
      map (
        directionSet:
          builtins.genList (
            i: let
              directions = ["leftKey" "downKey" "upKey" "rightKey"];
            in
              bind "${mods} + ${directionSet.${builtins.elemAt directions i}}" (dispatcher (builtins.elemAt actions i))
          )
          4
      )
      hyprCfg.directionSets
    );
in {
  options.my.desktops.hyprland = {
    moduleCfg.windowNavigation = {
      enable = lib.mkEnableOption "Enable the window navigation module.";
    };
  };

  config = lib.mkIf cfg.enable {
    wayland.windowManager.hyprland = {
      settings = {
        bind =
          # Moving focus
          forEveryDirection
          {
            mods = hyprCfg.mainModKey;
            dispatcher = dsp.focus;
            actions = ["left" "down" "up" "right"];
          }
          ++
          # Moving Windows
          forEveryDirection
          {
            mods = "${hyprCfg.mainModKey} + ${hyprCfg.moveModKey}";
            dispatcher = dsp.swap;
            actions = ["left" "down" "up" "right"];
          }
          ++
          # Resizing Windows
          forEveryDirection
          {
            mods = "${hyprCfg.mainModKey} + ${hyprCfg.resizeModKey}";
            dispatcher = dsp.resize;
            actions = [["-60" "0"] ["0" "60"] ["0" "-60"] ["60" "0"]];
          };
      };
    };
  };
}
