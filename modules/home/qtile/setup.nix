{ config, lib,  pkgs, ... }:
{
  xdg.enable = true;

  home.packages = with pkgs; [
   picom nitrogen dunst flameshot pavucontrol
  ];

  home.file.".config/qtile".source = pkgs.fetchFromGitHub {
    owner = "DaniDiazTech";
    repo  = "Qtile-Config";
    rev   = "main";
    sha256 = "sha256-1rrgfvm9f7nu7uls9syz5kni3ab1r5h6nr5gcd0u0p9p";
  };

  home.activation.makeQtileAutostartExec = lib.mkAfter ''
    chmod +x "${config.home.homeDirectory}/qtile/autostart.sh" || true
  '';
}

