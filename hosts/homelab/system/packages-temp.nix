{ inputs, pkgs, pkgs-stable, ... }:

let
  # beets-filetote-custom =
  #   pkgs-stable.python314Packages.callPackage ./packages/beets-filetote.nix {};
in
{
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [

    ### Basic ###

    home-manager
    vim
    git
    tree
    emacs
    fzf
    fd
    tmux
    unzip
    trash-cli
    neovim
    alacritty
    mpv
    btop
    htop
    glances
    nethogs
    ffmpeg
    yt-dlp
    croc
    exiftool
    ripgrep
    tldr
    cmake
    gnumake
    # findutils
    xauth # needed for x11 forwarding?
    wget
    unrar-free

    ### Applications ###

    librewolf
    kdePackages.dolphin # good default

    ### X utils ###

    xdg-utils # for xdg-mime

    ### Code ###

    cargo

    ### Music ###

    sshfs
    picard
    chromaprint
    ## beets custom
    # (pkgs-stable.python314Packages.beets.override {
    #   pluginOverrides = {
    #     filetote = {
    #       enable = true;
    #       propagatedBuildInputs = [
    #         beets-filetote-custom
    #       ];
    #     };
    #   };
    # })
    pkgs-stable.python314Packages.beets

    spek
    nicotine-plus
    kid3
    (pkgs.losslessaudiochecker.overrideAttrs (old: {
      src = pkgs.requireFile {
        name = "LAC-Linux-64bit.tar.gz";
        sha256 = "1i1zbl7sqwxwmhw89lgz922l5k85in3y76zb06h8j3zd0lb20wkq";
        message = "Run: nix-store --add-fixed sha256 /path/to/LAC-Linux-64bit.tar.gz";
      };
    }))
    flac

    ### Scripts ###

    # DISABLED: forces build of python, freezes system

    (python314.withPackages (ps: [
      ps.prompt-toolkit
      ps.yt-dlp
    ]))
    # python314

    ### MC ###

    rcon-cli

  ];

  # prevent system freezing during package builds (im looking at you python)
  nix.settings.max-jobs = 2; # limit concurrent derivation builds
  nix.settings.cores = 2;    # cores per build job

  services.earlyoom.enable = true; # kills freezing builds before full freeze
}
