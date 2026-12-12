# NixOS 配置

个人 NixOS 的 flake 配置，跑在一台 KVM/QEMU 虚拟机上（hostname `Me`）。

## 特性

- **桌面**：GNOME + GDM
- **音频**：PipeWire（`pulse.enable`）
- **输入法**：Fcitx5，含 `fcitx5-chinese-addons`、`fcitx5-rime`
- **中文环境**：`zh_CN.UTF-8` locale，思源黑体/宋体、文泉驿、Maple Mono NF CN
- **网络代理**：Clash Verge（TUN 模式，来自 `zhouzhinian/clash-verge-nix`）
- **国内加速**：nixpkgs 走南大 git 镜像，二进制缓存用 SJTU / USTC

## 壁纸

![NixOS 壁纸](nixos.webp)

## 目录结构

| 文件 | 说明 |
| --- | --- |
| `flake.nix` | 入口：nixpkgs 输入 + `nixosConfigurations.Me` |
| `configuration.nix` | 主配置（引导、网络、用户、桌面、软件包、字体等） |
| `README.md` | 本文件 |
| `nixos.webp` | 桌面壁纸（3840×2160，WebP） |
| `screenshot.webp` | 桌面截图（GNOME 应用列表，1914×1071） |

## 使用

```bash
# 应用配置
sudo nixos-rebuild switch --flake /etc/nixos#Me

# 更新依赖（跟随 nixos-unstable，源为南大镜像）
cd /etc/nixos && sudo nix flake update

# 只构建不切换，先看看会不会炸
sudo nixos-rebuild dry-build --flake /etc/nixos#Me

# 回滚到上一个 generation
sudo nixos-rebuild switch --rollback
```

## 部署到新机器

`configuration.nix` 里 `imports` 了 `./hardware-configuration.nix`，并引用了 `modules/` 下的文件，
**这两者没有提交到本仓库**。在新机器上先克隆并补齐：

```bash
  mkdir -p /mnt/etc/nixos
  cd /mnt/etc/nixos
  git clone https://github.com/zhouzhinian/nixos-base.git

# 然后把文件夹nixos-base里的文件复制或者移动到 /etc/nixos/ 目录下 接着安装
# 第一次安装nixos-install只会读取configuration.nix的内容

nixos-install --option substituters https://mirrors.ustc.edu.cn/nix-channels/store
# 可以尝试更换一个substituter，比如 https://mirror.sjtu.edu.cn/nix-channels/store

# 等新机器安装后再
sudo nixos-rebuild switch

```


## 说明

- nixpkgs 输入使用南大镜像：

  ```nix
  nixpkgs.url = "git+https://mirrors.nju.edu.cn/git/nixpkgs.git?ref=nixos-unstable&shallow=1";
  ```

  换回官方源只需改成 `github:NixOS/nixpkgs/nixos-unstable`，再 `nix flake update nixpkgs`。

- `system.stateVersion = "27.05"` 只在首次安装时确定，**不要随手修改**。

- 用户名 `zhinian`、hostname `Me` 密码是1 ，都是写死的，换机器时记得同步修改 `configuration.nix`。

## 桌面截图

![桌面截图](screenshot.webp)
