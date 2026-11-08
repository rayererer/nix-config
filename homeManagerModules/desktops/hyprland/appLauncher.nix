{
  pkgs,
  lib,
  config,
  helpers,
  ...
}: let
  deskCfg = config.my.desktops;
  hyprCfg = deskCfg.hyprland;
  hyprAppLaunchCfg = hyprCfg.appLauncher;
  cfg = hyprCfg.moduleCfg.appLauncher;

  inherit (helpers.hyprland.hyprlandHelpers) dsp bind;
in {
  options.my.desktops.hyprland = {
    moduleCfg.appLauncher = {
      enable = lib.mkEnableOption "Enable the app launcher module.";
    };

    appLauncher = {
      keyBind = lib.mkOption {
        type = lib.types.str;
        description = "String of the key to use for launching the app launcher.";
        default = "R";
      };

      default = lib.mkOption {
        type = lib.types.nullOr (lib.types.enum deskCfg.runners.runners);
        default =
          if (builtins.length deskCfg.runners.runners == 1)
          then builtins.elemAt deskCfg.runners.runners 0
          else null;
        description = ''
          Set the default app launcher for Hyprland. If only one runner has been
          installed, it will automatically become the default. The app launcher must
          have been added to the list of installed app launchers (runners), which you
          do by enabling them with 'desktops.runners.runnerYouWant.enable'.
        '';
      };
    };
  };

  config = lib.mkIf cfg.enable {
    wayland.windowManager.hyprland = {
      settings = {
        bind = [
          (bind "${hyprCfg.mainModKey} + ${hyprAppLaunchCfg.keyBind}" (dsp.exec "${deskCfg.runners.${hyprAppLaunchCfg.default}.launchCommand}"))
        ];
      };
    };
  };
}
