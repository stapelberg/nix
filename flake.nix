{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    nixpkgs-unstable-small.url = "github:NixOS/nixpkgs/nixos-unstable-small";

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable-small,
      nix-index-database,
      ...
    }:
    let
      tailscaleNewest = import ./tailscale-newest.nix { inherit nixpkgs-unstable-small; };
    in
    {
      lib.userSettings = {
        imports = [
          ./user-settings.nix
          tailscaleNewest
        ];
      };
      lib.tailscaleNewest = tailscaleNewest;
      lib.zshConfig = import ./zsh-config.nix;
      lib.tmuxConfig = import ./tmux-config.nix;
      lib.systemdNetwork = import ./systemd-network.nix;
      lib.lanDns = import ./lan-dns.nix;
      lib.systemdBoot = import ./systemd-boot.nix;
      lib.prometheusNode = import ./prometheus-node.nix;
      lib.journalUpload = import ./journal-upload.nix;
      lib.tailscaleOnline = import ./tailscale-online.nix;
      lib.restrictSshLan = import ./restrict-ssh-lan.nix;
      lib.dirtyfragMitigation = import ./dirtyfrag-mitigation.nix;
      lib.postgresqlLocale = import ./postgresql-locale.nix;
      lib.emacsWithPackages = import ./emacs-config.nix;
      lib.enableComma = import ./enable-comma.nix { inherit nix-index-database; };

      overlays.goVcsStamping = (import ./go-vcs-stamping.nix { inherit (nixpkgs) lib; }).overlay;

      formatter = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ] (system: nixpkgs.legacyPackages.${system}.nixfmt-tree);
    };
}
