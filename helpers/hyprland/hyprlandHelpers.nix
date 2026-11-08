{lib, ...}: let
  lua = lib.generators.mkLuaInline;

  dsp = {
    exec = cmd: lua ''hl.dsp.exec_cmd("${cmd}")'';
    closeWindow = lua "hl.dsp.window.close()";
    exit = lua "hl.dsp.exit()";
    focus = dir: lua ''hl.dsp.focus({ direction = "${dir}" })'';
    focusMonitor = monitor: lua ''hl.dsp.focus({ monitor = "${monitor}" })'';
    swap = dir: lua ''hl.dsp.window.swap({ direction = "${dir}" })'';
    resize = coords: lua "hl.dsp.window.resize({ x = ${builtins.elemAt coords 0}, y = ${builtins.elemAt coords 1}})";
    moveMonitor = monitor: lua ''hl.dsp.window.move({ monitor = "${monitor}" })'';
    fullscreen = lua "hl.dsp.window.fullscreen()";
    toggleFloating = lua ''hl.dsp.window.float({ action = "toggle" })'';
    drag = lua "hl.dsp.window.drag()";
    mouseResize = lua "hl.dsp.window.resize()";
    focusWorkspace = ws: lua ''hl.dsp.focus({ workspace = "${toString ws}" })'';
    moveToWorkspace = ws: lua ''hl.dsp.window.move({ workspace = "${toString ws}" })'';
  };

  bind = keys: dispatcher: {_args = [keys dispatcher];};
  bindOpts = keys: dispatcher: opts: {_args = [keys dispatcher opts];};
in {
  inherit dsp bind bindOpts;
}
