{ pkgs, ... }:

{
  home.username = "ellie";
  home.homeDirectory = "/home/ellie";
  nixpkgs.config.allowUnfree = true;

  elliebytes.dev.enable = true;
  desktop.cosmic.enable = true;

  identity.name = "Ellie Johnston";
  identity.email = "jellie7118@proton.me";

  programs.fish.enable = true;

  home.file.".face".source = ./assets/face.png;

  home.packages = with pkgs; [
    libreoffice
    kicad
    obsidian
    vesktop
    iamb
    element-desktop
    weechat
    halloy
    logseq
    visidata
    yaziPlugins.gvfs
  ];

  home.stateVersion = "26.05";
}
