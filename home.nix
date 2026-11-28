# home.nix by poligle

{ config, osConfig, pkgs, lib, inputs, ... }:
{
	imports =
	[
		./home/gtk.nix
		./home/nvim.nix
		./home/zsh.nix
		./home/thunar.nix
		# ./home/hyprland.nix  # Ambxst sources its generated config instead
		./home/kitty.nix
		./home/scripts.nix
		./home/desktop-entries.nix
		./home/default-apps.nix
		./home/viewers.nix
		# ./home/wallpaper.nix  # Ambxst owns the wallpaper picker
		./home/hypridle.nix
		# ./home/hyprlock.nix  # the lock screen is chosen by Ambxst
		./home/zen.nix
		./home/bluetooth.nix
		./home/cli.nix
		./home/ambxst.nix
		./home/fastfetch.nix
		./home/clipboard.nix
		./home/deck.nix
		./home/editors.nix
	];

	home.stateVersion = "26.05";
	programs.home-manager.enable = true;

	home.sessionPath = [ "$HOME/.opencode/bin" "$HOME/.local/bin" ];

	home.sessionVariables.MOZ_DISABLE_RDD_SANDBOX = "1";

	home.packages =
	[
		# Ambxst bundles pavucontrol, nm-applet and libnotify; adding them
		# here collides in home-manager's buildEnv (same bin paths).
		pkgs.awww
		pkgs.grim
		pkgs.slurp
		pkgs.hyprpicker
	];
}
