{
  config,
  pkgs,
  lib,
  ...
}:

let
  qsDir = "${config.home.homeDirectory}/dev/qshybrid";
in
{
  home.packages = with pkgs; [
    quickshell
    brightnessctl
    wireplumber
  ];

  xdg.configFile."quickshell".source = config.lib.file.mkOutOfStoreSymlink qsDir;

  wayland.windowManager.sway.config.startup = [
    {
      command = lib.getExe pkgs.quickshell;
    }
  ];
}
