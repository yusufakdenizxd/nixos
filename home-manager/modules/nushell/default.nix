{ lib, ... }:

let
  entries = builtins.readDir ./.;
  autoImports = lib.pipe entries [
    (lib.filterAttrs (
      name: type:
      name != "default.nix"
      && !(lib.hasPrefix "_" name)
      && (
        (type == "regular" && lib.hasSuffix ".nix" name)
        || (type == "directory" && builtins.pathExists (./. + "/${name}/default.nix"))
      )
    ))
    builtins.attrNames
    (map (name: ./. + "/${name}"))
  ];
in
{
  imports = autoImports;

  programs.nushell = {
    enable = true;
    shellAliases = {
      vim = "nvim";
      fullcharge = "sudo tlp fullcharge BAT0";
      kit-vpn = "sudo openvpn --config ~/VPN/kit-split.ovpn";
    };

    environmentVariables = {
      NH_FLAKE = "/home/akdeniz/dev/nixos";
      NH_HOME_FLAKE = "/home/akdeniz/dev/nixos";
    };

    extraConfig = ''
      $env.config.show_banner = false
      $env.config.cursor_shape = {
        emacs: line
        vi_insert: line
        vi_normal: block
      }
    '';
  };
}
