# default.nix by poligle (modules)

{ ... }:
{
    imports =
    [
        ./boot.nix
        ./network.nix
        ./locale.nix
        ./audio.nix
        ./hardware.nix
        ./users.nix
        ./root.nix
        ./packages.nix
        ./hyprland.nix
        # ./regreet.nix  # SDDM is the login screen
        # ./greeter.nix  # SDDM is the login screen
        ./desktop.nix
        ./storage.nix
        ./nix.nix
        ./plymouth.nix
        ./boot-sound.nix
        ./direnv.nix
        ./btechos.nix
        ./btechos-cli.nix
        ./binds.nix
        ./deck.nix
        ./flatpaks.nix
    ];
}
