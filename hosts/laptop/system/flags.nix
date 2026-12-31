{
  # System Flags

  features = {
    # global
    global.enable = true;

    # applications
    virtualization.enable = true;
    flatpak.enable = true;

    # firejail
    firejail.enable = true;

    # games
    games.enable = true;

    # hardware
    laptop-power.enable = true;

    # misc
    nix-ld.enable = true;

    # networking
    mullvad.enable = false;
    bluetooth.enable = false;
    dns-over-https.enable = true;
    sshd.enable = false;
    tailscale.enable = true;

    # server
    navidrome.enable = false;
    vpn-proxy.enable = false;
    slskd.enable = false;
    slskdn.enable = false;
    slskdn-vpn.enable = false;
    nicotine-vpn.enable = false;
    minecraft-vpn.enable = false;

    # renoise
    renoise.enable = true;

    # desktop
    greetd.enable = false;
    ly.enable = true;

    # wayland
    wayland.enable = true;
    river.enable = false;
    hyprland.enable = true;

    # xorg
    xorg.enable = false;
    xmonad.enable = false;

    # zsh
    zsh.enable = true;

    # vpn proxy for p2p
  };
}
