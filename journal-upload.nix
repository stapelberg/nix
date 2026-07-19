{ ... }:

{
  imports = [ ./tailscale-online.nix ];

  services.journald.upload = {
    enable = true;
    settings.Upload.URL = "http://haus.monkey-turtle.ts.net:19532";
  };

  # Order journal upload behind the tailscale-online barrier: it resolves +
  # connects haus over the tailnet, so it needs the interface up. It also
  # self-heals via journald's own retry + startLimitIntervalSec=0.
  systemd.services.systemd-journal-upload = {
    wants = [ "tailscale-online.target" ];
    after = [
      "tailscale-online.target"
      "tailscaled.service"
    ];
    # https://michael.stapelberg.ch/posts/2024-01-17-systemd-indefinite-service-restarts/
    startLimitIntervalSec = 0;
  };
}
