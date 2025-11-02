{ ... }:
{
  programs.zsh = {
    shellAliases = {
      vi = "nvim";

      # Utils
      c = "clear";
      cd = "z";
      tt = "gtrash put";
      #cat = "bat";
     # code = "codium";
      diff = "delta --diff-so-fancy --side-by-side";
      copy = "wl-copy";
      py = "python";
      ipy = "ipython";
      icat = "kitten icat";
      dsize = "du -hs";
      pdf = "tdf";
      open = "xdg-open";
      space = "ncdu";
      man = "BAT_THEME='default' batman";

      ls = "eza --icons -la";
      l = "eza --icons  -a --group-directories-first -1";
      ll = "eza --icons  -a --group-directories-first -1 --no-user --long";
      tree = "eza --icons --tree --group-directories-first";
      "." = "cd ..";
      ".." = "cd ../..";
      "..." = "cd ../../..";

      # Nixos
      ns = "nom-shell --run zsh";
      nd = "nom develop --command zsh";
      nb = "nom build";
      nc = "nh clean all --keep 5";
      nft = "nh os test";
      nfs = "nh os switch";
      nfu = "nh os switch --update";
      nix-search = "nh search";

      # python
      piv = "python -m venv .venv";
      psv = "source .venv/bin/activate";
    };
  };
}
