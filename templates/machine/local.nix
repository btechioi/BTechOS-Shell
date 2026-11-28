{ config, lib, pkgs, ... }:
{
	system.stateVersion = "26.05";

	# The built-in wallpapers live in the repo (see modules/btechos.nix);
	# this folder is only for your own pictures.
	btechos.extraWallpapers = lib.optional (builtins.pathExists ./wallpapers) ./wallpapers;
}
