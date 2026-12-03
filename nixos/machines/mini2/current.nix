# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  security.sudo.wheelNeedsPassword = false;

  networking.hostName = "mini2"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Static LAN address (see laptop.nix): DHCP lease changes break Flannel.
  # Declared as a NetworkManager profile (NM owns networking on this box; the
  # scripted networking.interfaces/defaultGateway options are not applied
  # while NM is enabled). Priority 100 beats NM's auto "Wired connection".
  networking.networkmanager.ensureProfiles.profiles.lan-static = {
    connection = {
      id = "lan-static";
      type = "ethernet";
      interface-name = "eno1";
      autoconnect = true;
      autoconnect-priority = 100;
    };
    ipv4 = {
      method = "manual";
      address1 = "192.168.1.5/24,192.168.1.1";
      dns = "192.168.1.2;1.1.1.1;";
      ignore-auto-dns = true;
    };
    ipv6.method = "ignore";
  };

  # Set your time zone.
  time.timeZone = "Europe/London";
  services.timesyncd.enable = true;

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  # i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  # Enable the X11 windowing system.
  # services.xserver.enable = true;


  

  # Configure keymap in X11
  # services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # Enable sound.
  # services.pulseaudio.enable = true;
  # OR
  # services.pipewire = {
  #   enable = true;
  #   pulse.enable = true;
  # };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.bklimczak = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    # initialPassword omitted from git (only applied when the user is first
    # created; the live /etc/nixos copy still carries it).
  };

  # programs.firefox.enable = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    neovim
    wget
    pkgs.kubernetes
    util-linux
    cni-plugins
    nfs-utils
  ];

  virtualisation.containerd.enable = true;
  virtualisation.containerd.settings.plugins."io.containerd.grpc.v1.cri".cni = {
	bin_dir = "/opt/cni/bin";
	conf_dir = "/etc/cni/net.d";
  };
  swapDevices = [];

system.activationScripts.cinPlugins = ''
mkdir -p /opt/cni/bin
ln -sf ${pkgs.cni-plugins}/bin/* /opt/cni/bin
'';

boot.kernelModules = ["br_netfilter" "overlay" "nf_conntrack" "nf_nat" "xt_conntrack" "nf_tables"];
boot.kernel.sysctl = {
	"net.bridge.bridge-nf-call-iptables" = 1;
	"net.ipv4.ip_forward" = 1;
};

  systemd.services.kubelet = {
	description = "Kubernetes kubelet";
	wantedBy = ["multi-user.target"];
	after = ["containerd.service"];
	serviceConfig = {
		Environment = "PATH=/run/current-system/sw/bin:/usr/bin:/bin";
		ExecStart = ''${pkgs.kubernetes}/bin/kubelet \
		--bootstrap-kubeconfig=/etc/kubernetes/bootstrap-kubelet.conf \
		--kubeconfig=/etc/kubernetes/kubelet.conf \
		--config=/var/lib/kubelet/config.yaml
		--container-runtime-endpoint=unix:///run/containerd/containerd.sock
		'';
		Restart = "always";
	};
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}
