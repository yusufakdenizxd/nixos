{ pkgs, ... }:

let
  start-touch-gestures = pkgs.writeShellScriptBin "start-touch-gestures" ''
    TOUCH_DEV=""
    for dev in /dev/input/event*; do
      if ${pkgs.systemd}/bin/udevadm info -q property -n "$dev" 2>/dev/null | ${pkgs.gnugrep}/bin/grep -q "^ID_INPUT_TOUCHSCREEN=1$"; then
        TOUCH_DEV="$dev"
        break
      fi
    done
    if [ -n "$TOUCH_DEV" ]; then
      exec ${pkgs.lisgd}/bin/lisgd -d "$TOUCH_DEV" \
        -t 220 \
        -m 800 \
        -r 20 
    fi
    exit 1
  '';

  on-tablet-mode = pkgs.writeShellScriptBin "on-tablet-mode" ''
    ${pkgs.sway}/bin/swaymsg input type:touchpad events disabled
    if ! ${pkgs.procps}/bin/pgrep -x rot8 >/dev/null; then
      ${pkgs.rot8}/bin/rot8 &
    fi
    ${pkgs.quickshell}/bin/qs ipc call mode tabletOn || true
  '';

  off-tablet-mode = pkgs.writeShellScriptBin "off-tablet-mode" ''
    ${pkgs.sway}/bin/swaymsg input type:touchpad events enabled
    ${pkgs.sway}/bin/swaymsg input type:keyboard events enabled
    ${pkgs.procps}/bin/pkill -x rot8 || true
    ${pkgs.procps}/bin/pkill -x wvkbd-mobintl || true
    ${pkgs.sway}/bin/swaymsg output eDP-1 transform normal
    ${pkgs.quickshell}/bin/qs ipc call mode tabletOff || true
  '';
in
{
  inherit
    on-tablet-mode
    off-tablet-mode
    start-touch-gestures
    ;

  packages = with pkgs; [
    rot8
    lisgd
    libinput
    on-tablet-mode
    off-tablet-mode
    start-touch-gestures
  ];
}
