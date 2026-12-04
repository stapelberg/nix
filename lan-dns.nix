{ config, pkgs, ... }:

# Make single-label LAN hostnames (e.g. `myStrom-Switch-E33414`,
# `gw-hue`) resolvable via the home DNS server.
#
# systemd-resolved refuses to send single-label queries over unicast DNS
# unless ResolveUnicastSingleLabel=yes.
#
# Opt in per machine; do NOT enable this on internet-facing servers.

{
  services.resolved = {
    enable = true;
    settings.Resolve.Domains = [ "lan" ];
    settings.Resolve.ResolveUnicastSingleLabel = "yes";
    # Without global DNS= servers, the global scope uses the compiled-in
    # fallback servers (1.1.1.1, …). The global search domain "lan" then
    # makes the global scope the best match for *.lan and single-label
    # names, so they go to 1.1.1.1 (NXDOMAIN) instead of the router on the
    # link (seen with systemd 262 / NixOS 26.11: mqtt.lan stopped
    # resolving on haus). With no fallback, resolved never routes queries
    # to the server-less global scope, so the link's DNS server answers.
    settings.Resolve.FallbackDNS = [ ];
  };
}
