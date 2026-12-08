{
  pkgs,
  pkgs-stable,
  lib,
  config,
  ...
}:
{
  imports = [
    ../programs
    ../misc
    ../desktop
  ];

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";

  # Home-Manager configuration for the user's home environment
  home = {
    username = config.vars.username;
    homeDirectory = "/home/${config.vars.username}";
  };

  # Ensure common packages are installed
  home.packages =
    with pkgs;
    [
      playerctl
      mpv
      pavucontrol
      fastfetch
      tree
      nix-search-cli
      gparted
      kdePackages.ark
      libarchive
      _7zz
      unzip
      unrar
      foliate
      libreoffice
      krita
      gimp
      obs-studio
      kdePackages.gwenview
      teams-for-linux
      freecad
      qalculate-qt
      vscode-fhs
      prismlauncher
      osu-lazer-bin
      anki-bin
      telegram-desktop
    ]
    ++ [
      pkgs-stable.pulsar
    ]
    ++ [
      # orca slicer workaround
      (pkgs.symlinkJoin {
        name = "orca-slicer";
        paths = [ pkgs.orca-slicer ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          wrapProgram $out/bin/orca-slicer \
            --set WEBKIT_DISABLE_DMABUF_RENDERER 1
        '';
      })
    ];

  home.sessionVariables = {
    PICO_SDK_PATH = "${pkgs.pico-sdk}/lib/pico-sdk";
  };
  home.stateVersion = "24.11"; # It's perfectly fine and recommended to leave this value at the release version of the first install of this system.

}
