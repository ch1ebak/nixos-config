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
