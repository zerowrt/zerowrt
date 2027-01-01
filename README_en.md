
<div align="center">

<p align="center">
  <img src="doc/banner.jpg" alt="ZeroWrt">
</p>

[简体中文](README.md) · [繁體中文](README_zh_TW.md) · [English](README_en.md) · [日本語](README_ja.md) · [한국어](README_ko.md)

</div>

# Welcome to the ZeroWrt source repository

Based on the official OpenWrt v25.12.7 stable release, with the Linux 7.4 kernel.

<div align="center">

![OpenWrt 25.12](https://img.shields.io/badge/OpenWrt-25.12-00B5E2?style=flat-square)
![Linux 7.4](https://img.shields.io/badge/Linux-7.4-FCC624?style=flat-square&logo=linux&logoColor=black)
![Platforms](https://img.shields.io/badge/Platforms-4-2EA44F?style=flat-square)
![License](https://img.shields.io/badge/License-GPL--2.0--only-blue?style=flat-square)
![Branch](https://img.shields.io/badge/Branch-zerowrt--25.12-F05032?style=flat-square&logo=git&logoColor=white)

</div>

ZeroWrt is a fork of [OpenWrt](https://openwrt.org) for users in mainland China. It ports more packages, supports more devices, and includes optimized default profiles and localization changes. The `zerowrt-25.12` branch follows the official OpenWrt 25.12.x point releases, and the kernel is Linux 7.4 on all supported platforms.

## Supported Platforms

| Platform | SoC | Notes |
| --- | --- | --- |
| **x86_64** | Generic x86/64 | PCs, mini PCs and virtual machines |
| **mediatek_filogic** | MediaTek Filogic | MT798x series devices |
| **qualcommax** | Qualcomm IPQ60xx / IPQ807x | NSS/PPE hardware offload |
| **qualcommbe** | Qualcomm IPQ53xx / IPQ95xx | Wi-Fi 7 devices |

Only the four platforms above are supported. The remaining targets kept in this repository have not been adapted to Linux 7.4; do not select them in `make menuconfig`.

The default Chinese UI relies on the Chinese language packs from the luci feed, enabled by the OpenWrt-Action build configuration.

All five feeds in `feeds.conf.default` intentionally track the floating `zerowrt-25.12` branch rather than a pinned commit, so they move together with the official OpenWrt 25.12.x point-release merges; update the feeds after pulling source updates.

## Official Channels

If you have technical questions to discuss or experience to share, feel free to join us through the following channels:

1. QQ group: 【探索无限】 (group number: `1128603251`) — [join here](https://qm.qq.com/q/eCDmWFetQk)
2. Issues and feature requests: [GitHub Issues](https://github.com/zerowrt/zerowrt/issues)

Prebuilt firmware images for the four supported platforms are published in the OpenWrt-Action builder repository: [OpenWrt-Action Releases](https://github.com/MinimaxFlora/OpenWrt-Action/releases). Please read the release notes before flashing, and make sure the image matches your device and platform.

## Learn More

The main repository uses several sub-repositories to manage packages by category. If you want to develop the web interface or port packages to ZeroWrt, please use the appropriate repository below.

- [LuCI Web Interface](https://github.com/zerowrt/luci): A modern, modular interface for controlling the device from a web browser.
- [ZeroWrt Packages](https://github.com/zerowrt/packages): A community repository of ported packages.
- [ZeroWrt Routing](https://github.com/zerowrt/routing): Packages focused on routing, including mesh routing.
- [ZeroWrt Telephony](https://github.com/zerowrt/telephony): Telephony packages.
- [ZeroWrt Video](https://github.com/zerowrt/video): Packages focused on display servers and clients (Xorg and Wayland).

## Notice

1. **Never build ZeroWrt as `root`.**
2. If you live in mainland China, make sure you have unrestricted Internet access before building.
3. The default login address is `10.0.0.1`, the username is `root`, and there is no password.

## How to Compile

1. Install a Linux distribution. Debian or Ubuntu LTS 22.04/24.04 is recommended.

2. Install dependencies:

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

3. Clone the source code, update the feeds, and configure the build. In `make menuconfig`, select one of the supported platforms: x86_64, mediatek_filogic, qualcommax, or qualcommbe.

   ```bash
   git clone -b zerowrt-25.12 --single-branch --filter=blob:none https://github.com/zerowrt/zerowrt
   cd zerowrt
   ./scripts/feeds update -a
   ./scripts/feeds install -a
   make menuconfig
   ```

4. Download the source archives and build the firmware. The `-j` option takes the number of parallel jobs; a single-threaded build (`-j1`) is recommended for the first build so that errors are easy to locate.

   ```bash
   make download -j8
   make V=s -j1
   ```

You are free to use this source code. If you redistribute it, please include a link to this GitHub repository. Thank you!

To rebuild:

```bash
cd zerowrt
git pull
./scripts/feeds update -a
./scripts/feeds install -a
make defconfig
make download -j8
make V=s -j$(nproc)
```

If you need to change the configuration:

```bash
rm -rf .config
make menuconfig
make V=s -j$(nproc)
```

The build output is written to the `bin/targets` directory.

### Building with WSL/WSL2

The `PATH` in WSL may contain Windows paths with spaces, which can break the build. Prefix `make` with a clean `PATH`:

```bash
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
```

NTFS drives mounted in a WSL distribution are case-insensitive by default, which usually triggers the following error during the build check:

```txt
Build dependency: OpenWrt can only be built on a case-sensitive filesystem
```

A simple fix is to create the target directory before cloning and enable case sensitivity on it:

```powershell
# Open a terminal as administrator
PS > fsutil.exe file setCaseSensitiveInfo <your_local_zerowrt_path> enable

# Clone this project into the case-sensitive directory <your_local_zerowrt_path>
PS > git clone -b zerowrt-25.12 https://github.com/zerowrt/zerowrt <your_local_zerowrt_path>
```

> Running `fsutil.exe` on a directory that already contains a clone has no effect; case sensitivity only applies to files added afterwards.

### Building on macOS

1. Install the macOS Command Line Tools (the full Xcode is not required):

   ```bash
   xcode-select --install
   ```

   Skip this step if Xcode is already installed.

2. Install Homebrew:

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

3. Use Homebrew to install the toolchain, dependencies, and basic packages:

   ```bash
   brew install coreutils diffutils findutils gawk gnu-getopt gnu-tar gnu-sed grep make \
     ncurses pkgconf wget quilt xz bash git rsync gpatch python3 python-setuptools go swig
   ```

4. Prepare a **case-sensitive** build volume. The default macOS APFS volume is usually case-insensitive, so do not build in your home directory. In Disk Utility, add an "APFS (Case-sensitive)" volume to the existing APFS container — for example, `ZeroWrt-build` — and keep the source tree and build directory in `/Volumes/ZeroWrt-build`. At least 100 GB of free space is recommended.

5. Start Bash and put the GNU tools first in `PATH`:

   ```bash
   eval "$(/opt/homebrew/bin/brew shellenv)" # Intel Mac: use /usr/local/bin/brew instead
   bash
   export BREW_PREFIX="$(brew --prefix)"
   for tool in coreutils diffutils findutils gnu-tar gnu-sed grep make; do
     export PATH="$BREW_PREFIX/opt/$tool/libexec/gnubin:$PATH"
   done
   export PATH="$BREW_PREFIX/opt/gnu-getopt/bin:$PATH"
   umask 022
   ```

6. Clone the source code into the case-sensitive volume and follow the feed and configuration steps above. Build as a normal user; never run `sudo make`.

   ```bash
   make defconfig
   make download -j8
   make V=s -j$(nproc)

   # If the build fails, rerun single-threaded with verbose output to find the first error
   make -j1 V=s
   ```

## Special Notes

1. This source code contains no backdoors and no closed-source components that could monitor or capture your HTTPS traffic. TLS security is the last line of defense; a clean, secure firmware is what we aim to deliver.

2. Thanks to the [OpenWrt](https://openwrt.org) project and all upstream contributors.

3. Thanks to [VIKINGYFY](https://github.com/VIKINGYFY) and the immortalwrt (owrt) project for the Qualcomm IPQ53xx/PPE offload and ath12k work on which the Xiaomi BE6500 support is based.

4. Thanks to [Julius Bairaktaris](https://github.com/JuliusBairaktaris) and the openwrt-ppe-nss project for the NSS Wi-Fi data-plane offload ported to Linux 7.4 in this branch.

ZeroWrt is licensed under [GPL-2.0-only](https://spdx.org/licenses/GPL-2.0-only.html).

## Donate

If you find this project helpful, consider donating to support its continued development: [pay.tatalvpai.vip](https://pay.tatalvpai.vip)
