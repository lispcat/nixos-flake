{
  # System Flags

  # (no need to specify config prefix, because that's the
  # final state of the ENTIRE flake config)

  features = {
    # global
    global.enable = true;

    # applications
    virtualization.enable = true;
    flatpak.enable = false;
    # flatpak.enable = true;

    # firejail
    firejail.enable = true;

    # games
    games.enable = false;

    # hardware
    laptop-power.enable = false;

    # misc
    nix-ld.enable = false;

    # networking
    mullvad.enable = false;
    bluetooth.enable = false;
    dns-over-https.enable = true;
    sshd.enable = true;
    tailscale.enable = true;

    # server
    navidrome.enable = true;
    vpn-proxy.enable = false;
    slskd.enable = false;
    slskdn.enable = false;
    slskdn-vpn.enable = false;
    nicotine-vpn.enable = true;
    minecraft-vpn.enable = false;

    # renoise
    renoise.enable = false;

    # desktop
    greetd.enable = false;
    ly.enable = false;

    # wayland
    wayland.enable = false;
    hyprland.enable = false;
    river.enable = false;

    # xorg
    xorg.enable = false;
    xmonad.enable = false;

    # zsh
    zsh.enable = true;
  };
}
