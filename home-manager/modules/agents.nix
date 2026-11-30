{ pkgs, ... }:

{
  home.packages = with pkgs.llm-agents; [
    claude-code
    opencode
    antigravity-cli
  ];
}
