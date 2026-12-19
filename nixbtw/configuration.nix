# Edit this configuration file to define what should be installed on # your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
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
  services.displayManager.sddm = {
    enable = true;
    theme = "breeze";
  };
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
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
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

    antigravity-cli
    atuin
    bat
    chezmoi
    dbeaver-bin
    difftastic
    dmidecode
    duckdb
    emacs-pgtk
    fastfetch
    fd
    file
    gcc
    gimp
    gnumake
    gocryptfs
    gramps
    inkscape
    inxi
    isync
    jq
    just
    keepassxc
    lm_sensors
    mesa-demos
    neovim
    nix-output-monitor
    nixd
    nixfmt
    nushell
    nvd
    pandoc
    pciutils
    pnpm
    qbittorrent
    ratarmount
    ripgrep
    shellcheck
    smartmontools
    tree
    unzip
    usbutils
    uv
    vicinae
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    vlc
    vulkan-tools
    wayland-utils
    wget

    (vscode.fhs.override {
      extraBwrapArgs = vscode.fhs.extraBwrapArgs ++ [
        "--ro-bind-try /etc/gitconfig /etc/gitconfig"
      ];
    })

    (pkgs.writeTextDir "share/sddm/themes/breeze/theme.conf.user" ''
      [General]
      background = ${pkgs.kdePackages.plasma-workspace-wallpapers}/share/wallpapers/Mountain/contents/images/5120x2880.png
    '')

    (pkgs.makeDesktopItem {
      name = "turn-off-screen";
      desktopName = "Turn Off Screen";
      comment = "Turn off display via DPMS without suspending";
      icon = "video-display";
      exec = "${pkgs.writeShellScript "turn-off-screen" ''
        sleep 1
        ${pkgs.kdePackages.libkscreen}/bin/kscreen-doctor --dpms off
      ''}";
      terminal = false;
      categories = [ "Utility" ];
    })
  ];

  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  environment.shellAliases = {
    g = "git";
    ll = "ls -alF";
    la = "ls -A";
    l = "ls -CF";
  };

  programs.bash.promptInit = ''
    # Git prompt
    export GIT_PS1_SHOWDIRTYSTATE=1
    export GIT_PS1_SHOWUPSTREAM="verbose"
    export GIT_PS1_SHOWCOLORHINTS=1
    export GIT_PS1_SHOWSTASHSTATE=1
    export GIT_PS1_SHOWCONFLICTSTATE="yes"
    source ${pkgs.git}/share/git/contrib/completion/git-prompt.sh
    PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]$(__git_ps1 " (%s)")\$ '
    case "$TERM" in
    xterm* | rxvt*)
      PS1="\[\e]0;\u@\h: \w\a\]$PS1"
      ;;
    esac

    # Attach ble.sh AFTER PS1 is set so it captures our git prompt
    [[ ! ''${BLE_VERSION-} ]] || ble-attach
  '';

  programs.bash.interactiveShellInit = ''
    # ble.sh (loaded early with --noattach, attached in promptInit after PS1)
    source ${pkgs.blesh}/share/blesh/ble.sh --noattach

    # Bash vi mode + Ctrl-C abort trick
    set -o vi
    bind -m vi-insert '"\C-c": "\e#"'
    bind -m vi-command '"\C-c": "#"'

    # Atuin shell history
    source ${pkgs.bash-preexec}/share/bash/bash-preexec.sh
    eval "$(atuin init bash --disable-up-arrow)"

    # pnpm
    export PNPM_HOME="$HOME/.local/share/pnpm"
    case ":$PATH:" in
    *":$PNPM_HOME/bin:"*) ;;
    *) export PATH="$PNPM_HOME/bin:$PATH" ;;
    esac

    # Pretty nixos-rebuild switch with package diff
    nrs() {
      local before
      before=$(readlink -f /run/current-system)
      sudo -v || return 1
      sudo nixos-rebuild switch --log-format internal-json "$@" 2>&1 | nom --json
      local status=''${PIPESTATUS[0]}
      if [ "$status" -eq 0 ]; then
        nvd diff "$before" /run/current-system
      fi
      return "$status"
    }

    # Sync mail archives
    mail-sync() (
      local cfg="$HOME/.dotfiles/private.toml"
      if [ ! -f "$cfg" ]; then
        echo "Missing config: $cfg" >&2
        return 1
      fi

      local db vault_dir mount_dir vault_entry kp_pass="" vault_pass="" mounted=0 env_vars=() channels=()
      db=$(nu -c "open '$cfg' | get mail.kp_db | path expand") || return 1
      vault_dir=$(nu -c "open '$cfg' | get mail.vault_dir | path expand") || return 1
      mount_dir=$(nu -c "open '$cfg' | get mail.mount_dir | path expand") || return 1
      vault_entry=$(nu -c "open '$cfg' | get mail.vault_kp_entry") || return 1

      cleanup() {
        unset kp_pass vault_pass "''${env_vars[@]}"
        if [ "$mounted" -eq 1 ]; then
          fusermount3 -u "$mount_dir" 2>/dev/null || echo "Warning: unmount failed for $mount_dir" >&2
        fi
      }
      trap cleanup EXIT

      read -rs -p "kp password: " kp_pass
      echo

      vault_pass=$(printf '%s\n' "$kp_pass" | keepassxc-cli show -q -a Password "$db" "$vault_entry" 2>/dev/null) || true
      if [ -z "$vault_pass" ]; then
        echo "Vault entry '$vault_entry' not found (or wrong kp password)." >&2
        return 1
      fi

      local email channel env_var kp_entry pass
      while IFS=$'\t' read -r email channel env_var kp_entry || [ -n "$channel" ]; do
        [ -n "$channel" ] || continue
        env_vars+=("$env_var")
        if pass=$(printf '%s\n' "$kp_pass" | keepassxc-cli show -q -a Password "$db" "$kp_entry" 2>/dev/null) && [ -n "$pass" ]; then
          export "$env_var=$pass"
          channels+=("$channel")
        else
          echo "Skipping $email (entry '$kp_entry' not found)"
        fi
        unset pass
      done < <(nu -c "open '$cfg' | get mail.accounts | each { |a| \$\"(\$a.email)\t(\$a.channel)\t(\$a.env_var)\t(\$a.kp_entry)\" } | str join (char nl)")
      unset kp_pass

      if [ "''${#channels[@]}" -eq 0 ]; then
        echo "No accounts ready to sync (missing entries)." >&2
        return 1
      fi

      mkdir -p "$mount_dir"
      printf '%s\n' "$vault_pass" | gocryptfs -q "$vault_dir" "$mount_dir" || return 1
      mounted=1
      unset vault_pass

      mbsync -V "''${channels[@]}"
    )
  '';

  programs.nix-ld.enable = true;

  programs.ssh.startAgent = true;

  fonts.packages = [
    pkgs.nerd-fonts.symbols-only
  ];

  # DLNA share for VLC on TV
  # services.minidlna = {
  #   enable = true;
  #   openFirewall = true;
  #   settings = {
  #     friendly_name = "nixbtw";
  #     db_dir = "/home/cshubh/tmp/minidlna";
  #     media_dir = [
  #       "V,/home/cshubh/Videos/Movies"
  #     ];
  #   };
  # };
  # systemd.services.minidlna.serviceConfig = {
  #   User = pkgs.lib.mkForce "cshubh";
  #   Group = pkgs.lib.mkForce "users";
  #   ProtectHome = pkgs.lib.mkForce false;
  #   PrivateUsers = pkgs.lib.mkForce false;
  #   ReadWritePaths = [ "/home/cshubh/tmp/minidlna" ];
  # };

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
