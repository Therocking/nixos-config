{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    vimAlias = true;
  };

  home.file = {
    ".config/nvim/lua" = {
      source = ./lua;
      recursive = true;
      force = true;
    };

    ".config/nvim/lazy-lock.json".source = ./lazy-lock.json;

    ".config/nvim/.stylua.toml".source = ./.stylua.toml;
  };
}
