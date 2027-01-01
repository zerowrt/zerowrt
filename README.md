
<div align="center">

<p align="center">
  <img src="doc/banner.jpg" alt="ZeroWrt">
</p>

[简体中文](README.md) · [繁體中文](README_zh_TW.md) · [English](README_en.md) · [日本語](README_ja.md) · [한국어](README_ko.md)

</div>

# 欢迎来到 ZeroWrt 源码仓库

基于官方 OpenWrt v25.12.7 稳定版，搭载 Linux 7.4 内核。

<div align="center">

![OpenWrt 25.12](https://img.shields.io/badge/OpenWrt-25.12-00B5E2?style=flat-square)
![Linux 7.4](https://img.shields.io/badge/Linux-7.4-FCC624?style=flat-square&logo=linux&logoColor=black)
![Platforms](https://img.shields.io/badge/%E5%B9%B3%E5%8F%B0-4-2EA44F?style=flat-square)
![License](https://img.shields.io/badge/%E8%AE%B8%E5%8F%AF%E8%AF%81-GPL--2.0--only-blue?style=flat-square)
![Branch](https://img.shields.io/badge/%E5%88%86%E6%94%AF-zerowrt--25.12-F05032?style=flat-square&logo=git&logoColor=white)

</div>

ZeroWrt 是 [OpenWrt](https://openwrt.org) 的一个分支，面向中国大陆用户，移植了更多软件包、支持更多设备，并包含默认优化配置与本地化修改。`zerowrt-25.12` 分支跟随官方 OpenWrt 25.12.x 小版本更新，所有支持平台均使用 Linux 7.4 内核。

## 支持平台

| 平台 | 芯片 | 说明 |
| --- | --- | --- |
| **x86_64** | 通用 x86/64 | PC、小主机与虚拟机 |
| **mediatek_filogic** | MediaTek Filogic | MT798x 系列设备 |
| **qualcommax** | Qualcomm IPQ60xx / IPQ807x | 支持 NSS/PPE 硬件卸载 |
| **qualcommbe** | Qualcomm IPQ53xx / IPQ95xx | Wi-Fi 7 设备 |

仅以上四个平台受支持。本仓保留的其余 target 尚未适配 Linux 7.4，请勿在 `make menuconfig` 中选择。

默认中文界面依赖 luci feed 提供的中文语言包，并由 OpenWrt-Action 的编译配置启用。

`feeds.conf.default` 中的五个 feed 均指向浮动的 `zerowrt-25.12` 分支而非固定提交，这是刻意设计：feed 随官方 OpenWrt 25.12.x 小版本合并一同更新，拉取源码更新后请同步更新 feeds。

## 官方渠道

如果您有技术问题需要讨论或分享，欢迎加入以下渠道：

1. QQ 群：【探索无限】，群号为 `1128603251`，加群链接：[点击加入](https://qm.qq.com/q/eCDmWFetQk)
2. 问题反馈与功能请求：[GitHub Issues](https://github.com/zerowrt/zerowrt/issues)

四个支持平台的已编译固件由 OpenWrt-Action 编译仓库发布：[OpenWrt-Action Releases](https://github.com/MinimaxFlora/OpenWrt-Action/releases)。刷机前请阅读发布说明，并确认固件与您的设备及平台相匹配。

## 了解更多

主仓库使用多个子仓库管理不同类别的软件包。如果您希望开发 Web 界面或为 ZeroWrt 移植软件包，请在下方找到合适的仓库。

- [LuCI Web 界面](https://github.com/zerowrt/luci)：现代化、模块化的界面，可通过 Web 浏览器控制设备。
- [ZeroWrt 软件包](https://github.com/zerowrt/packages)：社区移植软件包仓库。
- [ZeroWrt 路由](https://github.com/zerowrt/routing)：专注于（网状）路由的软件包。
- [ZeroWrt 电话](https://github.com/zerowrt/telephony)：电话相关软件包。
- [ZeroWrt 视频](https://github.com/zerowrt/video)：专注于显示服务器与客户端（Xorg 和 Wayland）的软件包。

## 注意事项

1. **切勿以 `root` 用户编译 ZeroWrt**
2. 如果您居住在中国大陆，编译前请确保您能够访问**真正的**互联网。
3. 默认登录 IP 为 `10.0.0.1`，用户名为 `root`，密码为*无*。

## 如何编译

1. 安装 Linux 发行版，推荐 Debian 或 Ubuntu LTS 22.04/24.04。

2. 安装依赖：

   ```bash
   sudo apt update -y
   sudo apt full-upgrade -y
   sudo apt install -y ack antlr3 asciidoc autoconf automake autopoint binutils bison build-essential \
     bzip2 ccache clang cmake cpio curl device-tree-compiler flex gawk gcc-multilib g++-multilib gettext \
     genisoimage git gperf haveged help2man intltool libc6-dev-i386 libelf-dev libfuse-dev libglib2.0-dev \
     libgmp3-dev libltdl-dev libmpc-dev libmpfr-dev libncurses5-dev libncursesw5-dev libpython3-dev \
     libreadline-dev libssl-dev libtool llvm lrzsz libnsl-dev ninja-build p7zip p7zip-full patch pkgconf \
     python3 python3-pyelftools python3-setuptools qemu-utils rsync scons squashfs-tools subversion \
     swig texinfo uglifyjs upx-ucl unzip vim wget xmlto xxd xz-utils zlib1g-dev
   ```

3. 克隆源码、更新 `feeds` 并进行配置。在 `make menuconfig` 中，选择一个支持的平台：x86_64、mediatek_filogic、qualcommax 或 qualcommbe。

   ```bash
   git clone -b zerowrt-25.12 --single-branch --filter=blob:none https://github.com/zerowrt/zerowrt
   cd zerowrt
   ./scripts/feeds update -a
   ./scripts/feeds install -a
   make menuconfig
   ```

4. 下载源码包并编译固件。`-j` 后面跟并行任务数；首次编译建议用单线程（`-j1`），方便定位报错。

   ```bash
   make download -j8
   make V=s -j1
   ```

您可以自由使用本源码；如需再分发，请附上本 GitHub 仓库的链接。感谢支持！

再次编译：

```bash
cd zerowrt
git pull
./scripts/feeds update -a
./scripts/feeds install -a
make defconfig
make download -j8
make V=s -j$(nproc)
```

如果需要修改配置：

```bash
rm -rf .config
make menuconfig
make V=s -j$(nproc)
```

编译产物输出到 `bin/targets` 目录。

### 使用 WSL/WSL2 编译

WSL 的 `PATH` 可能包含带空格的 Windows 路径，会导致编译失败。执行 `make` 前请先设置干净的 `PATH`：

```bash
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
```

挂载到 WSL 的 NTFS 驱动器默认不区分大小写，编译检查时通常会报以下错误：

```txt
Build dependency: OpenWrt can only be built on a case-sensitive filesystem
```

简单解决方法是先创建目标目录并启用大小写敏感，再克隆：

```powershell
# 以管理员身份打开终端
PS > fsutil.exe file setCaseSensitiveInfo <your_local_zerowrt_path> enable

# 将本项目克隆到区分大小写的目录 <your_local_zerowrt_path>
PS > git clone -b zerowrt-25.12 https://github.com/zerowrt/zerowrt <your_local_zerowrt_path>
```

> 对已经克隆好的目录运行 `fsutil.exe` 不会生效；大小写敏感只对之后新增的文件起作用。

### macOS 编译

1. 安装 macOS 命令行工具（无需完整的 Xcode）：

   ```bash
   xcode-select --install
   ```

   如果已安装 Xcode，请跳过此步骤。

2. 安装 Homebrew：

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

3. 使用 Homebrew 安装工具链、依赖和基础软件包：

   ```bash
   brew install coreutils diffutils findutils gawk gnu-getopt gnu-tar gnu-sed grep make \
     ncurses pkgconf wget quilt xz bash git rsync gpatch python3 python-setuptools go swig
   ```

4. 准备一个**区分大小写**的编译文件系统。默认的 macOS APFS 通常不区分大小写，因此不要直接在默认主目录中编译。在“磁盘工具”中，向现有的 APFS 容器添加一个“APFS（区分大小写）”卷，例如 `ZeroWrt-build`，并将源码和编译目录放在 `/Volumes/ZeroWrt-build` 中。建议至少预留 100 GB 可用空间。

5. 进入 Bash 并配置 GNU 工具路径：

   ```bash
   eval "$(/opt/homebrew/bin/brew shellenv)" # Intel Mac：改用 /usr/local/bin/brew
   bash
   export BREW_PREFIX="$(brew --prefix)"
   for tool in coreutils diffutils findutils gnu-tar gnu-sed grep make; do
     export PATH="$BREW_PREFIX/opt/$tool/libexec/gnubin:$PATH"
   done
   export PATH="$BREW_PREFIX/opt/gnu-getopt/bin:$PATH"
   umask 022
   ```

6. 在上述区分大小写的卷中获取源码，并按照本文档中的 feeds 与配置步骤进行编译。使用普通用户；不要使用 `sudo make`。

   ```bash
   make defconfig
   make download -j8
   make V=s -j$(nproc)

   # 如果失败，使用单线程详细输出定位第一个错误
   make -j1 V=s
   ```

## 特别说明

1. 本源码不包含任何后门，也没有可监控或捕获 HTTPS 流量的闭源组件。TLS 安全是最后一道防线；我们要交付的是干净、安全的固件。

2. 感谢 [OpenWrt](https://openwrt.org) 项目及所有上游贡献者。

3. 感谢 [VIKINGYFY](https://github.com/VIKINGYFY) 和 immortalwrt (owrt) 项目提供的 Qualcomm IPQ53xx/PPE 卸载与 ath12k 相关工作，小米 BE6500 的支持正是基于这些工作。

4. 感谢 [Julius Bairaktaris](https://github.com/JuliusBairaktaris) 和 openwrt-ppe-nss 项目提供的 NSS Wi-Fi 数据平面卸载，本分支将其移植到了 Linux 7.4。

ZeroWrt 采用 [GPL-2.0-only](https://spdx.org/licenses/GPL-2.0-only.html) 许可证。

## 捐赠

如果本项目对您有帮助，欢迎捐赠支持它持续开发：[pay.tatalvpai.vip](https://pay.tatalvpai.vip)
