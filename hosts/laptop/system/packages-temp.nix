{ pkgs, pkgs-stable, ... }:

let
  # base-emacs = pkgs.emacs30-pgtk;
  # base-emacs = pkgs-stable.emacs-gtk;
  base-emacs = pkgs-stable.emacs-pgtk;
  emacs-with-pkgs =
    (pkgs.emacsPackagesFor base-emacs).emacsWithPackages (epkgs: [
      epkgs.vterm
      epkgs.jinx
    ]);
  tex-custom = (pkgs.texliveSmall.withPackages (
    ps: with ps; [
      scheme-basic
      dvisvgm dvipng # for preview and export as html
      wrapfig amsmath ulem hyperref capt-of
      preview newunicodechar cm-super fontspec
      unicode-math lualatex-math xits mathtools enumitem
      preprint minted upquote lineno underscore
    ]
  ));
in {

  environment.systemPackages = with pkgs; [

    ### Custom ######################################################

    emacs-with-pkgs
    tex-custom

    ## Emacs dependencies
    w3m  # for w3m
    latexminted # for org export code coloring
    emacs-lsp-booster

    ### Basic #######################################################

    home-manager
    vim
    git
    wget
    unrar-free
    curl
    zip
    unzip
    tree
    fzf
    fd
    trash-cli
    neovim
    strace
    alacritty
    feh
    tmux
    btop
    htop
    glances
    nethogs
    ffmpeg
    croc
    exiftool
    ripgrep
    tldr
    acpi
    # findutils
    hyfetch
    uwufetch

    pkgs-stable.mpv             # slow to compile dependency: rusty
    pkgs-stable.yt-dlp          # slow to compile dependency: rusty

    ### Desktop #####################################################

    gtk3
    glib  # gsettings
    rofi
    mako  # notification daemon
    libnotify  # notify-send
    alsa-utils  # provides amixer, aplay
    brightnessctl
    playerctl
    wlr-which-key # which-key functionality
    kooha
    networkmanagerapplet
    pavucontrol
    thunar
    showmethekey
    # nicotine-plus
    # proxychains-ng
    projectm_3
    (retroarch.withCores (cores: with cores; [
      melonds
      desmume
    ]))

    # TODO: integrate docker-compose file into nixos config using sops.
    (writeShellScriptBin "nicotine" ''
      #!${runtimeShell}
      exec proxychains4 ${nicotine-plus}/bin/nicotine "$@"
    '')

    ### Xorg ###

    # (migrated)

    ### Dev/Scripts #################################################

    gcc
    valgrind
    pkg-config
    # libxkbcommon
    clang-tools
    devenv
    # ghc
    gnumake
    colordiff
    poppler-utils  # for pdftotext
    vorbis-tools  # for vorbiscomment
    # jmtpfs  # unmaintained
    zig
    cargo
    cargo-modules
    cargo-binstall
    rustc
    rustfmt
    rustPackages.clippy
    rust-analyzer
    lua-language-server
    jdt-language-server
    haskell-language-server
    jdk
    nixd
    typst
    # python3Full
    # inputs.rustowl-flake.packages.${system}.rustowl
    # espeak
    nix-output-monitor
    # vulnix
    nix-diff
    xlsfonts
    fontconfig
    clojure
    babashka
    leiningen
    essentia-extractor
    restic
    stow
    eww
    jq

    # python

    (python313.withPackages (ps: [
      ps.prompt-toolkit
      ps.python-lsp-server
    ]))



    ## Cyber

    # (pkgs-stable.cutter.withPlugins (ps: with ps; [jsdec rz-ghidra]))
    pe-bear

    ### Music #######################################################

    #-- slow when ran remotely --#
    beets
    # picard
    # chromaprint
    kid3
    spek

    sshfs
    feishin

    ### Applications ################################################

    firefox
    pkgs-stable.librewolf
    qutebrowser
    gimp
    keepassxc
    krita
    pkgs-stable.calibre
    ungoogled-chromium
    kdePackages.kdeconnect-kde
    libreoffice-stable hunspell hunspellDicts.en-us-large
    obs-studio
    vesktop
    # nheko
    element-desktop
    # pkgs-stable.mtpaint
    anki
    signal-desktop
    milkytracker
    goattracker
    furnace
    # pkgs-stable.openmsx
    boops
    kdePackages.kdenlive
    # temp fix for mixxx till 2.6
    mixxx
    pkgs-stable.obsidian
    # (mixxx.overrideAttrs (oldAttrs: {
    #   version = "2.5-bleeding";
    #   src = fetchFromGitHub {
    #     owner = "mixxxdj";
    #     repo = "mixxx";
    #     rev = "16d57ca6f7496103d2a1376ceafcff823bc31fa0";
    #     hash = "sha256-qea93tb1uTXwJeJpPYbXemQpBZBPos1WXR/bKgXNjUc=";
    #   };
    # }))
    prismlauncher
    qbittorrent
    pkgs-stable.bottles
    # pkgs-stable.wineasio
    (pkgs-stable.wineasio.overrideAttrs {
      buildInputs = [
        pkgs.pkgsi686Linux.pipewire.jack
        pkgs.pipewire.jack
      ];
    })
    pipewire.jack

    j4-dmenu-desktop
    virt-manager

    # pkgs-stable.wireshark

    ### Relocate later ###
    bspwm
    sxhkd

    ani-cli

  ];

  fonts.packages = with pkgs; [
    # mono
    fira-code
    hack-font
    # jetbrains-mono
    maple-mono.truetype
    pkgs-stable.iosevka
    aporetic
    nerd-fonts.iosevka

    # bitmap
    tamzen
    uw-ttyp0
    # efont-unicode ; sizing mid
    unifont
    profont
    nerd-fonts.profont
    # envypn-font ; tiny
    # zpix-pixel-font ; bdf, can't use?
    proggyfonts
    scientifica
    terminus_font

    # variable
    vollkorn
    recursive
    # xits-math # archived upstream
    liberation_ttf

    # japanese
    ipaexfont

    # latex
    libertinus

    # symbols
    font-awesome
    nerd-fonts.symbols-only

    # nerdfonts
    # (pkgs.nerdfonts.override {fonts = ["NerdFontsSymbolsOnly"];})

    # reapertips theme deps
    fira
    roboto

    # reaper theme: ros solaris blue (added in ~/.local/share/fonts)
    # montserrat
    # metric

    # (pkgs-stable.iosevka.override {
    #   set = "Custom";
    #   privateBuildPlan = ''
    #     [buildPlans.IosevkaCustom]
    #     family = "Iosevka Custom"
    #     spacing = "normal"
    #     serifs = "sans"
    #     noCvSs = true
    #     exportGlyphNames = false

    #       [buildPlans.IosevkaCustom.ligations]
    #       inherits = "dlig"

    #     [buildPlans.IosevkaCustom.weights.Regular]
    #     shape = 400
    #     menu = 400
    #     css = 400

    #     [buildPlans.IosevkaCustom.weights.Bold]
    #     shape = 700
    #     menu = 700
    #     css = 700

    #     [buildPlans.IosevkaCustom.slopes.Upright]
    #     angle = 0
    #     shape = "upright"
    #     menu = "upright"
    #     css = "normal"

    #     [buildPlans.IosevkaCustom.slopes.Italic]
    #     angle = 9.4
    #     shape = "italic"
    #     menu = "italic"
    #     css = "italic"
    #   '';
    # })
  ];

  # prevent system freezing during package builds (im looking at you python)
  nix.settings.max-jobs = 2;  # limit concurrent derivations
  nix.settings.cores = 6;     # cores per build job

  services.earlyoom.enable = true; # kills freezing builds before full freeze
}
