# Temporary fleet-wide override: pull tailscale (>= 1.106.3) from
# nixos-unstable-small while nixos-26.11 is still on 1.104.7 (waiting on
# NixOS/nixpkgs#597119). Automatically becomes a no-op once the host's
# nixpkgs carries an equal or newer version, so it can never downgrade.
# Remove once nixos-26.11 has >= 1.106.3.
{ nixpkgs-unstable-small }:
{ ... }:
{
  nixpkgs.overlays = [
    (
      final: prev:
      let
        unstableTailscale =
          nixpkgs-unstable-small.legacyPackages.${prev.stdenv.hostPlatform.system}.tailscale;
      in
      {
        tailscale =
          if prev.lib.versionOlder prev.tailscale.version unstableTailscale.version then
            unstableTailscale
          else
            prev.tailscale;
      }
    )
  ];
}
