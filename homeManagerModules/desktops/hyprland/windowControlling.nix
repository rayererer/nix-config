{
  pkgs,
  lib,
  config,
  helpers,
  ...
}: let
  hyprCfg = config.my.desktops.hyprland;
  cfg = hyprCfg.moduleCfg.windowControlling;

  inherit (helpers.hyprland.hyprlandHelpers) dsp bind bindOpts;
in {
  options.my.desktops.hyprland = {
    moduleCfg.windowControlling = {
      enable = lib.mkEnableOption "Enable the window controlling module.";
    };

    fullscreenKey = lib.mkOption {
      type = lib.types.str;
      default = "F";
      description = ''
        Key to use for setting windows in fullscreen.
      '';
    };
    floatingKey = lib.mkOption {
      type = lib.types.str;
      default = "V";
      description = ''
        Key to use for toggling floating on windows.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    wayland.windowManager.hyprland = {
      settings = {
        bind = [
          (bind "${hyprCfg.mainModKey} + ${hyprCfg.fullscreenKey}" dsp.fullscreen)
          (bind "${hyprCfg.mainModKey} + ${hyprCfg.floatingKey}" dsp.toggleFloating)

          (bindOpts "${hyprCfg.mainModKey} + mouse:272" dsp.drag {mouse = true;})
          (bindOpts "${hyprCfg.mainModKey} + mouse:273" dsp.mouseResize {mouse = true;})
        ];
      };
    };
  };
}
