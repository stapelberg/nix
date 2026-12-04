{ config, pkgs, ... }:

{
  time.timeZone = "Europe/Zurich";

  i18n.supportedLocales = [
    "en_DK.UTF-8/UTF-8"
    "de_DE.UTF-8/UTF-8"
    "de_CH.UTF-8/UTF-8"
    "en_US.UTF-8/UTF-8"
  ];
  i18n.defaultLocale = "en_US.UTF-8";

  users.users.michael = {
    openssh.authorizedKeys.keys = [
      "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAqwL4IVlJjOna6DutsqDtt3Z+0iqrc1JY2D2U7x/5f5+XlzCDbNK2GtaXPwbIk5J1qvP6GsMELuwdZ/FPUKkxcMuKikHIes7Gpbr5zu+maEGPULaAEV1f5RpdKURb+UcyhqJSXrMfoELuVIH6xZBn7ZzXRaQDhu9nFBHNePcW+iC/lsk2eQlaao822TjL2Nwq2bwpBdhb1WsQFG6J7LkpAQ5TWdYSYrEoy5zmUMMJD3o5+1ST7aOGuUwIeeSMhBA6Cz0Pyx32XWqW33YoL2JtF7KPgz5kfnhL6Ssr7rIUqCvb+XIwjSkOyjSKeSH1lc5pPMOy0/vLRCocLxMYF/4ZK8s/mzELlF+3csRx60VflfPZReUQQFnpeANJb7zJK+/WEjMktU/eeW+mAxkpK1gN3cRJ5ntwFC4zsMVINVifThDh0zp59o9s9KIOcTY7cgejNZZEU2iX9f/+R+1r8KjSVB6uHQcqzUgIdzMmAKjGMmJ3jCEH0++LUlvcQa9WPRs02V4zlhM88dIRaDkyN72uHNKtd6Nl6F9lTaH0Cy9TRmZoW9dvwOGSTzFCyipaAXb09oBkAnWLcAyWdF3X3h/xRVDTYsFiXh/lxMV2zYk6ixJzpOCNx2LttsRLvXOTltsXtg56c9RqsZqhUxKkoPvilusjUw6fD/ulOiyrknH24+VSedB9FuCbJV4Hia27tXdnxizPjFt1hsytVHr2xH1G2gCLJrmRwUGynzxhWy+Mfqdyyk/eZCkSgqXSZw+VlbJpUAwJBx3ee9hVaauqdGGRi6CIgMUb+td5PXRmTuyko/VAZyyBcbxevbbwnqD+DJH/rADCOOHncH4/3mCnYpQ9RJpDXkj+dsgad+kioNs3M+b92hL51ZdTdqO+WYlZw0KwsuKOWvOhPDYNgABOhP/PiS7mLzPuVM1yCPeZg1XD5DjPlI2aepvtFJDUnlWT1lcBv6Xe7Y9BAs2F+4lgnZey2PjS9IllujFtK2fGJQdTYzxXdsyTIPd8GQ44MQr4Jc6npNz0gRQnqQpLU4Qe30dfi1o5MxvaHIBoQ3VFOcvRlJLIDXuaVtwBsNEj1v3Bf6eF0lAhHnd8xC9HOsD1c7tsxW6UPDmU9BPN1yV3ZFScQ1pVJqgTIgzO1wpllyYu8IJmuzyTduO1WuM2BRYsqqVxTHoEtRmo1/3gt0NUTcZqAOfPqZO9jkY30CkU6OfoOBvYivHJ8eJbR7pLTQiiojz0xAgVxqh1NA+9YatNDIQ5v/2Ew28wgWpYC3dVPMdfCPH6ntMmum3W4PpIphIQymz6f1UTd4w87Uh2cyOBll33tfSSLYEDjg+gi5DinHLrWkdX0YY2Vn62m/3lVj8Wn06JRKcPbKtUjhPNV/HaGKt6pCIiioO8jFPVJFpSpNXKXfxKdlwkg04i4cVoDP5jSpdsjmpzeiS/+6W6aaq6QONTpKzq861rnp/SAZk9AzlsM18l//gypLI2nHJMUKNyyI3ya20glpzaTDAe7iwCuMYo/V5EI0e/V1ZF4C0VGAhiYaRg/dS/To645uFSlGuRnxn46SR07t/BZqv3hRSv5NZuOzrj8yPMDhWHb+GvaVHvhg9f0hmmoCnkPGEtQts29F3mHhPcPqplXgM8QhFck6g6BI835hgKGLGPQYEzG1vM71awJU9GSWa4MHi81LeROHPEmaEfzmN0LDEVigsfpiV0/vsBILeSBUr7yRRO03uakeNCF5K/6ZsAK6obPbG6IJhGiqi3idtU1rjvSdooA853W7K8jOj9h2SwAIIT2zyWzAC8 michael@midna"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFGSGdjns3/K3vwrQvwtvEMruFIqDtV//CHWVLUm4XNt michael@midna"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHlXLvR47KGYvY27G0+QKqGl4100VcGNclmhrnloZP6/ michael@m1a.lan"
    ];

    isNormalUser = true;
    description = "Michael Stapelberg";
    extraGroups = [ "wheel" ];
    shell = pkgs.zsh;
    packages = with pkgs; [ ];
  };

  environment.systemPackages = with pkgs; [
    git # for checking out github.com/stapelberg/configfiles
    rsync
    zsh
    vim
    (import ./emacs-config.nix {
      inherit pkgs;
    })
    wget
    curl
    rxvt-unicode # for terminfo
    btop
    dool # dstat clone
    ncdu # often useful to get a sense of data
    lsof
    psmisc # for killall
  ];

  programs.zsh.enable = true;
  services.openssh.enable = true;

  # Adding michael as trusted user means
  # we can upgrade the system via SSH (see Makefile).
  nix.settings.trusted-users = [
    "michael"
    "root"
  ];

  # Enable flakes for interactive usage.
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Clean the Nix store every week.
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };
}
