# Edit this configuration file to define what should be installed on # your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

{
  imports = [ # Include the results of the hardware scan.
      /etc/nixos/hardware-configuration.nix
  ];

  # Use the systemd-boot EFI boot loader.
  # 2026-12-18 boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.enable = false;
  boot.loader.efi.efiSysMountPoint = "/boot/efi";
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.grub = {
    enable = true;
    device = "nodev";
    efiSupport = true;
    useOSProber = true;
  };

  networking.hostName = "nixbtw"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Kolkata";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_IN";
    LC_IDENTIFICATION = "en_IN";
    LC_MEASUREMENT = "en_IN";
    LC_MONETARY = "en_IN";
    LC_NAME = "en_IN";
    LC_NUMERIC = "en_IN";
    LC_PAPER = "en_IN";
    LC_TELEPHONE = "en_IN";
    LC_TIME = "en_IN";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    # jack.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."cshubh" = {
    isNormalUser = true;
    description = "Shubh";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
    #  thunderbird
    ];
  };

  # to see what is available in programs.*, run: nixos-option programs

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  programs.git = {
    enable = true;
    config = {
      init.defaultBranch = "master";
      user = {
        name = "Shubh A Chudasama";
        email = "commit@cshubh.com";
      };
      alias = {
        br = "branch";
        sw = "switch";
        ci = "commit";
        cia = "commit --amend";
        ckpt = "commit --message 'Checkpoint'";
        cif = "commit --fixup";
        st = "status";
        # I found the below hist alias in some tutorial while learning git and had been using ever since.
        # hist = log --pretty=format:'%C(yellow)%h %Creset%ad | %s%d [%an]' --graph --date=format:'%a %b %d %I:%M %p %Y'
        # below is a version of https://stackoverflow.com/questions/1441010/the-shortest-possible-output-from-git-log-containing-author-and-date/63145145#63145145
        # modified to match the structure of the `hist` alias I'm used to.
        hs = "log --pretty='%C(yellow)%h %C(cyan)%ad %Creset%s%C(auto)%d %Cblue[%aN]%C(reset)' --graph --date=format:'%a %b %d %I:%M %p %Y'";
        # Difftastic aliases, so `git dlog -p` is `git log -p`
        # with difftastic and likewise for the other subcommands.
        dlog = "-c diff.external=difft log --ext-diff";
        dshow = "-c diff.external=difft show --ext-diff";
        ddiff = "-c diff.external=difft diff";
      };
      core = {
        # 1. Text files checked-out from the repository will keep original EOL characters in your working tree.
        # 2. Text files in your working tree with CRLF characters are normalized to LF when committed back to the repository.
        # From: https://stackoverflow.com/questions/3206843/how-line-ending-conversions-work-with-git-core-autocrlf-between-different-operat/4425433#4425433
        # ╔═══════════════╦══════════════╦══════════════╦══════════════╗
        # ║ core.autocrlf ║     false    ║     input    ║     true     ║
        # ╠═══════════════╬══════════════╬══════════════╬══════════════╣
        # ║               ║ LF   => LF   ║ LF   => LF   ║ LF   => CRLF ║
        # ║ git checkout  ║ CR   => CR   ║ CR   => CR   ║ CR   => CR   ║
        # ║               ║ CRLF => CRLF ║ CRLF => CRLF ║ CRLF => CRLF ║
        # ╠═══════════════╬══════════════╬══════════════╬══════════════╣
        # ║               ║ LF   => LF   ║ LF   => LF   ║ LF   => LF   ║
        # ║ git commit    ║ CR   => CR   ║ CR   => CR   ║ CR   => CR   ║
        # ║               ║ CRLF => CRLF ║ CRLF => LF   ║ CRLF => LF   ║
        # ╚═══════════════╩══════════════╩══════════════╩══════════════╝
        # From: https://stackoverflow.com/questions/3206843/how-line-ending-conversions-work-with-git-core-autocrlf-between-different-operat/41282375#41282375
        autocrlf = "input";
      };
      merge.tool = "vscode";
      mergetool.vscode.cmd = "code --wait $MERGED";
      diff.tool = "vscode";
      difftool.vscode.cmd = "code --wait --diff $LOCAL $REMOTE";
    };
  };

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    chezmoi
    antigravity-cli
    ratarmount
  ];

  environment.shellAliases = {
    g = "git";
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
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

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
  system.stateVersion = "26.11"; # Did you read the comment?

}
