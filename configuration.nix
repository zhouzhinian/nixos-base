# =====================================================================
# NixOS 主配置
# 桌面级设置；软件包/存储/驱动等细分设置见 modules/ 下对应文件
# =====================================================================
{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # ------------------------------------------------------------------
  # 引导 / 内核
  # ------------------------------------------------------------------
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # 开启硬件加速
  hardware.graphics.enable = true;

  # VM 支持：QEMU guest agent（优雅关机 / 查询 IP）
  services.qemuGuest.enable = true;
  # SPICE 显示：剪贴板共享 / 分辨率自适应
  services.spice-vdagentd.enable = true;
  # ------------------------------------------------------------------
  # 网络 / 时区
  # ------------------------------------------------------------------
  networking.hostName = "Me"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Shanghai";

  # ------------------------------------------------------------------
  # 声音（PipeWire）
  # ------------------------------------------------------------------
  # Enable sound.
  services.pulseaudio.enable = false;
  # OR
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # ------------------------------------------------------------------
  # 用户
  # ------------------------------------------------------------------
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.zhinian = { # 改成你自己的用户名
    isNormalUser = true;
    description = "治年"; # 登录界面显示，这里可以填自己的中文名字
    initialPassword = "1";  # 这里是用户zhinian的密码1
    extraGroups = [ "wheel" "networkmanager" "kvm" "video" "render" ];
  };

  #-------------------------------------------------------------------
  # 桌面系统
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # ------------------------------------------------------------------
  environment.systemPackages = with pkgs; [
    
    # 安装Deepseek-harness,终端dsh web启动
    deepseek-harness
    # 桌面 / 终端 / 启动器
    wl-clipboard
    git
    wget
    python3
    ripgrep
    jq
    yq-go
    eza
    fzf
    which
    file
    gnused
    zstd
    gnupg
    aria2
    tree
    zip
    xz
    unzip
    p7zip
    bat
    fd
    zoxide
    delta
    lazygit
    tldr
    ncdu
    satty
    yazi
    # 系统 / 开发工具
    btop
    fastfetch
    gh
    nix-index
    nix-output-monitor
    nixd
    nix-tree
    rustup
    ffmpeg
    yt-dlp
  ];

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # ------------------------------------------------------------------
  # Nix 设置
  # ------------------------------------------------------------------
  system.stateVersion = "27.05";

  nix.settings = {
    substituters = [
    "https://mirror.sjtu.edu.cn/nix-channels/store"
    "https://mirrors.ustc.edu.cn/nix-channels/store"
    "https://clash-verge-nix.cachix.org"
  ];
    trusted-public-keys = [
    "clash-verge-nix.cachix.org-1:g+AqiCs2ufjhX/u3EH82Zwxt29ie3k5eWuep/LFN7qc="
  ];
    experimental-features = [ "nix-command" "flakes" ];
    trusted-users = [ "root" "@wheel" ];
  };

  nixpkgs.config.allowUnfree = true;

  # Electron/Chromium 优先用 Wayland（xwayland-satellite 只作兜底）
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # ------------------------------------------------------------------
  # 中文环境
  # ------------------------------------------------------------------
  i18n = {
    defaultLocale = "zh_CN.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "zh_CN.UTF-8";
      LC_IDENTIFICATION = "zh_CN.UTF-8";
      LC_MEASUREMENT = "zh_CN.UTF-8";
      LC_MONETARY = "zh_CN.UTF-8";
      LC_NAME = "zh_CN.UTF-8";
      LC_NUMERIC = "zh_CN.UTF-8";
      LC_PAPER = "zh_CN.UTF-8";
      LC_TELEPHONE = "zh_CN.UTF-8";
      LC_TIME = "zh_CN.UTF-8";
    };
  };

  # ------------------------------------------------------------------
  # 输入法（Fcitx5）
  # ------------------------------------------------------------------
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = (with pkgs; [
      qt6Packages.fcitx5-chinese-addons # fcitx5-chinese-addons
      fcitx5-gtk
      qt6Packages.fcitx5-configtool    # fcitx5-configtool
      fcitx5-nord
      fcitx5-rime
    ]);
    fcitx5.waylandFrontend = true;
  };

  # ------------------------------------------------------------------
  # 字体
  # ------------------------------------------------------------------
  fonts = {
    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      nerd-fonts.adwaita-mono
      cascadia-code
      noto-fonts
      noto-fonts-cjk-sans    # 思源黑体 (无衬线)
      noto-fonts-cjk-serif   # 思源宋体 (衬线)
      wqy_zenhei
      wqy_microhei
      maple-mono."NF-CN"
    ];

    fontconfig.defaultFonts = {
      sansSerif = [ "Noto Sans CJK SC" ];
      serif = [ "Noto Serif CJK SC" ];
      monospace = [ "Maple Mono NF CN" ];
    };
  };

 }
