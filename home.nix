{ pkgs, user, ... }:
{
  home.username = user;
  home.homeDirectory = "/home/${user}";
  home.stateVersion = "26.05";
  targets.genericLinux.enable = true;
  programs.home-manager.enable = true;

  home.packages = with pkgs; [ git ripgrep ];

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
      ".." = "cd ..";
      add  = "git add .";
      push = "git push";
      pull = "git pull";
      m    = "git switch main";
      cc   = "claude --dangerously-skip-permissions";
      co   = "codex --full-auto";
    };
    initContent = ''
      bindkey '^f' autosuggest-accept
    '';
  };

  home.sessionVariables.EDITOR = "nvim";
}
