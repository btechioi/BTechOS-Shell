# ambxst.nix by poligle
#
# Ambxst is the desktop shell. Home Manager owns hyprland.lua, so Ambxst's
# `install` command cannot write through it; instead we source the generated
# file it keeps in ~/.local/share/ambxst. axctl rewrites that file on every
# theme/gaps/binds change, so only structural changes need a rebuild.

{ config, pkgs, lib, inputs, ... }:
let
    ambxst = inputs.ambxst.packages.${pkgs.system}.default;
in
{
    home.packages = [ ambxst ];

    xdg.configFile."hypr/hyprland.lua".text = ''
        -- Ambxst
        local _ambxst = os.getenv("HOME") .. "/.local/share/ambxst/hyprland.lua"
        if io.open(_ambxst) then loadfile(_ambxst)() end

        -- OVERRIDES
        -- Anything here wins over Ambxst's generated settings.
        -- The laptop panel is 1366x768; keep it at 0.67 scale.
        hl.monitor({
            output = "eDP-1",
            mode = "1366x768@60",
            position = "0x0",
            scale = 0.67
        })

        -- Natural (Mac-style) touchpad scrolling.
        hl.config({
            input = {
                touchpad = {
                    natural_scroll = true
                }
            }
        })
    '';

    # Create ~/.local/share/ambxst/hyprland.lua after a fresh switch. Ambxst
    # detects the Home Manager-managed config and prints a guide rather than
    # writing through it; it still generates its own files.
    home.activation.ambxstInstall = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        [ -x "${ambxst}/bin/ambxst" ] && \
            "${ambxst}/bin/ambxst" install hyprland >/dev/null 2>&1 || true
    '';
}
