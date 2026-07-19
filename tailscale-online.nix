# tailscale-online.nix — a systemd barrier reached only once the Tailscale
# interface and its tailnet IP are up.
#
# tailscaled signals systemd READY=1 the instant its LocalAPI socket is up —
# not when tailscale0 / the tailnet IP exist (upstream, by design). So
# After=tailscaled is a worthless barrier: units that bind a tailnet IP or
# resolve a *.ts.net name during a `nixos-rebuild switch` (which restarts
# tailscaled) can race the interface coming back and fail — some stay dead.
#
# This provides tailscale-online.target, reached only after `tailscale wait`
# confirms the interface + IP. Order network-facing units after it directly:
#
#   systemd.services.<name> = {
#     wants = [ "tailscale-online.target" ];
#     after = [ "tailscale-online.target" "tailscaled.service" ];
#   };
#
# `wants` (not `requires`) is fail-open: if the barrier times out the unit
# still starts, no worse than today. The extra `tailscaled.service` edge is for
# the *stop* side — shutdown order is the inverse of start order, so it makes
# the unit stop *before* tailscaled tears the interface down.
{ config, lib, ... }:

{
  config = lib.mkIf config.services.tailscale.enable {
    systemd.services.tailscale-wait-online = {
      description = "Wait for the Tailscale interface and IP";
      after = [ "tailscaled.service" ];
      requires = [ "tailscaled.service" ];
      # `Requires=` only propagates a stop on an explicit `systemctl stop`, NOT
      # through a `restart` — which is what `nixos-rebuild switch` does. So the
      # barrier would stay falsely "active (exited)" across a tailscaled restart
      # and fail to re-gate consumers. `PartOf=` propagates both stop and
      # restart, so the barrier re-runs (and re-blocks on the IP) every bounce.
      partOf = [ "tailscaled.service" ];
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        # Upstream `tailscale wait` blocks forever by default; cap it so a
        # logged-out node fails fast instead of hanging the deploy.
        TimeoutStartSec = "60s";
        ExecStart = "${config.services.tailscale.package}/bin/tailscale wait --timeout=45s";
      };
    };

    systemd.targets.tailscale-online = {
      description = "Tailscale interface and IP are ready";
      requires = [ "tailscale-wait-online.service" ];
      after = [ "tailscale-wait-online.service" ];
      # Must also re-arm on a tailscaled restart, else the target keeps its
      # cached "active" state while the service re-runs, so a consumer ordered
      # `After=tailscale-online.target` sees it already active and starts
      # immediately — racing the interface/IP.
      partOf = [ "tailscaled.service" ];
    };
  };
}
