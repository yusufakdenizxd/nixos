{ ... }:

{
  programs.starship = {
    enable = true;
    enableNushellIntegration = true;
    settings = {
      add_newline = false;
      scan_timeout = 10;
      command_timeout = 200;

      format = "$directory$git_branch$git_status$character";

      directory = {
        style = "bold #98971a";
        truncation_length = 3;
        truncate_to_repo = false;
        home_symbol = "~";
      };

      git_branch = {
        symbol = " ";
        style = "bold #fabd2f";
        format = "[$symbol$branch]($style) ";
      };

      git_status = {
        style = "bold #fb4934";
        format = "([$all_status$ahead_behind]($style) )";
        conflicted = "=";
        ahead = "⇡";
        behind = "⇣";
        diverged = "⇕";
        untracked = "?";
        stashed = "$";
        modified = "!";
        staged = "+";
        renamed = "»";
        deleted = "✘";
      };

      character = {
        success_symbol = "[❯](bold #83a598)";
        error_symbol = "[❯](bold #fb4934)";
        vimcmd_symbol = "[❮](bold #fabd2f)";
      };
    };
  };
}
