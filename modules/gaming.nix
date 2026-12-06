{
  config,
  lib,
  pkgs,
  ...
}:

{

  programs = {
    gamemode.enable = true;
    gamescope.enable = true;
    steam = {
      enable = true;
      extraCompatPackages = with pkgs; [
        proton-ge-bin
      ];
    };
  };

  environment = {
    systemPackages = with pkgs; [
      amethyst-mod-manager-unfree
      lutris
      mangohud
      protontricks
      winetricks
    ];
  };

}
