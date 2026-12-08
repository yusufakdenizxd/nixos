{ lib, pkgs, ... }:

{
  programs.nushell.extraConfig = ''
    source ${
      pkgs.writeText "daily-note.nu" /* nu */ ''
        def empty-xopp []: nothing -> string {
          '<?xml version="1.0" standalone="no"?>
        <xournal creator="Xournal++" fileversion="4">
        <title>Xournal++ document - see https://xournalpp.github.io/</title>
        <page width="595.27559100" height="841.88976400">
        <background type="solid" color="#ffffffff" style="lined"/>
        <layer/>
        </page>
        </xournal>
        '
        }

        def daily-note [
          --dir: path = ~/Notes/daily
        ] {
          let target_dir = ($dir | path expand)
          mkdir $target_dir

          let file = ($target_dir | path join $"(date now | format date '%Y-%m-%d').xopp")

          if not ($file | path exists) {
            empty-xopp | ^${lib.getExe pkgs.gzip} -c | save -f $file
          }

          ^${lib.getExe pkgs.xournalpp} $file
        }
      ''
    }
  '';
}
