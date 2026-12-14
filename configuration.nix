#
# ░███    ░██ ░██             ░██████     ░██████
# ░████   ░██                ░██   ░██   ░██   ░██
# ░██░██  ░██ ░██░██    ░██ ░██     ░██ ░██
# ░██ ░██ ░██ ░██ ░██  ░██  ░██     ░██  ░████████
# ░██  ░██░██ ░██  ░█████   ░██     ░██         ░██
# ░██   ░████ ░██ ░██  ░██   ░██   ░██   ░██   ░██
# ░██    ░███ ░██░██    ░██   ░██████     ░██████
#
# github.com/ch1ebak

{
  config,
  lib,
  pkgs,
  ...
}:

{

  imports = [
    ./hardware-configuration.nix
    ./modules/settings.nix
    ./modules/dev.nix
    ./modules/gaming.nix
    ./modules/mango.nix
    ./modules/packages.nix
  ];

  # DO NOT CHANGE
  system.stateVersion = "25.11";

}
