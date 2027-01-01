
<div align="center">

<p align="center">
  <img src="doc/banner.jpg" alt="ZeroWrt">
</p>

[简体中文](README.md) · [繁體中文](README_zh_TW.md) · [English](README_en.md) · [日本語](README_ja.md) · [한국어](README_ko.md)

</div>

# 歡迎來到 ZeroWrt 原始碼倉庫

基於官方 OpenWrt v25.12.7 穩定版，搭載 Linux 7.4 核心。

<div align="center">

![OpenWrt 25.12](https://img.shields.io/badge/OpenWrt-25.12-00B5E2?style=flat-square)
![Linux 7.4](https://img.shields.io/badge/Linux-7.4-FCC624?style=flat-square&logo=linux&logoColor=black)
![平台](https://img.shields.io/badge/%E5%B9%B3%E5%8F%B0-4-2EA44F?style=flat-square)
![授權](https://img.shields.io/badge/%E6%8E%88%E6%AC%8A-GPL--2.0--only-blue?style=flat-square)
![分支](https://img.shields.io/badge/%E5%88%86%E6%94%AF-zerowrt--25.12-F05032?style=flat-square&logo=git&logoColor=white)

</div>

ZeroWrt 是 [OpenWrt](https://openwrt.org) 的一個分支，面向中國大陸使用者，移植了更多軟體套件、支援更多裝置，並包含預設最佳化設定與在地化修改。`zerowrt-25.12` 分支跟隨官方 OpenWrt 25.12.x 小版本更新，所有支援平台均使用 Linux 7.4 核心。

## 支援平台

| 平台 | 晶片 | 說明 |
| --- | --- | --- |
| **x86_64** | 通用 x86/64 | PC、小主機與虛擬機 |
| **mediatek_filogic** | MediaTek Filogic | MT798x 系列裝置 |
| **qualcommax** | Qualcomm IPQ60xx / IPQ807x | 支援 NSS/PPE 硬體卸載 |
| **qualcommbe** | Qualcomm IPQ53xx / IPQ95xx | Wi-Fi 7 裝置 |

## 官方渠道

如果您有技術問題需要討論或分享，歡迎加入以下渠道：

1. QQ 群：【探索无限】，群號為 `1128603251`，加群連結：[點擊加入](https://qm.qq.com/q/eCDmWFetQk)
2. 問題回報與功能請求：[GitHub Issues](https://github.com/zerowrt/zerowrt/issues)

四個支援平台的已編譯韌體由 OpenWrt-Action 編譯倉庫發布：[OpenWrt-Action Releases](https://github.com/MinimaxFlora/OpenWrt-Action/releases)。刷機前請閱讀發布說明，並確認韌體與您的裝置及平台相符。

## 了解更多

主倉庫使用多個子倉庫管理不同類別的軟體套件。如果您希望開發 Web 介面或為 ZeroWrt 移植軟體套件，請在下方找到合適的倉庫。

- [LuCI Web 介面](https://github.com/zerowrt/luci)：現代化、模組化的介面，可透過 Web 瀏覽器控制裝置。
- [ZeroWrt 軟體套件](https://github.com/zerowrt/packages)：社群移植軟體套件倉庫。
- [ZeroWrt 路由](https://github.com/zerowrt/routing)：專注於（網狀）路由的軟體套件。
- [ZeroWrt 電話](https://github.com/zerowrt/telephony)：電話相關軟體套件。
- [ZeroWrt 影片](https://github.com/zerowrt/video)：專注於顯示伺服器與用戶端（Xorg 和 Wayland）的軟體套件。

## 注意事項

1. **切勿以 `root` 使用者編譯 ZeroWrt**
2. 如果您居住在中國大陸，編譯前請確保您能夠存取**真正的**網際網路。
3. 預設登入 IP 為 `10.0.0.1`，使用者名稱為 `root`，密碼為*無*。

## 如何編譯

1. 安裝 Linux 發行版，推薦 Debian 或 Ubuntu LTS 22/24。

2. 安裝相依套件：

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

3. 複製原始碼、更新 `feeds` 並進行設定。在 `make menuconfig` 中，選擇一個支援的平台：x86_64、mediatek_filogic、qualcommax 或 qualcommbe。

   ```bash
   git clone -b zerowrt-25.12 --single-branch --filter=blob:none https://github.com/zerowrt/zerowrt
   cd zerowrt
   ./scripts/feeds update -a
   ./scripts/feeds install -a
   make menuconfig
   ```

4. 下載原始碼套件並編譯韌體。`-j` 後面接平行任務數；首次編譯建議用單執行緒（`-j1`），方便定位錯誤。

   ```bash
   make download -j8
   make V=s -j1
   ```

您可以自由使用本原始碼，但在再散布時請連結本 GitHub 倉庫。感謝您的合作！

重新編譯：

```bash
cd zerowrt
git pull
./scripts/feeds update -a
./scripts/feeds install -a
make defconfig
make download -j8
make V=s -j$(nproc)
```

如果需要重新設定：

```bash
rm -rf .config
make menuconfig
make V=s -j$(nproc)
```

編譯產物將輸出到 `bin/targets` 目錄。

### 如果您使用 WSL/WSL2 作為編譯環境

WSL 的 `PATH` 可能包含帶空格的 Windows 路徑，這可能導致編譯失敗。請在 `make` 前加上：

```bash
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
```

掛載到 WSL 發行版的 NTFS 格式磁碟機預設不區分大小寫，這很可能在 WSL/WSL2 編譯檢查時傳回以下錯誤：

```txt
Build dependency: OpenWrt can only be built on a case-sensitive filesystem
```

簡單的解決方法是在 `git clone` 前建立倉庫目錄，並為其啟用大小寫敏感：

```powershell
# 以系統管理員身分開啟終端機
PS > fsutil.exe file setCaseSensitiveInfo <your_local_zerowrt_path> enable

# 將本專案複製到區分大小寫的目錄 <your_local_zerowrt_path>
PS > git clone -b zerowrt-25.12 https://github.com/zerowrt/zerowrt <your_local_zerowrt_path>
```

> 對已複製的專案目錄執行 `fsutil.exe` 不會生效；大小寫敏感僅適用於新加入的檔案變更。

### macOS 編譯

1. 安裝 macOS 命令列工具（無需完整的 Xcode）：

   ```bash
   xcode-select --install
   ```

   如果已安裝 Xcode，請略過此步驟。

2. 安裝 Homebrew：

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

3. 使用 Homebrew 安裝工具鏈、相依套件和基礎軟體套件：

   ```bash
   brew install coreutils diffutils findutils gawk gnu-getopt gnu-tar gnu-sed grep make \
     ncurses pkgconf wget quilt xz bash git rsync gpatch python3 python-setuptools go swig
   ```

4. 準備一個**區分大小寫**的編譯檔案系統。預設的 macOS APFS 通常不區分大小寫，因此不要直接在預設主目錄中編譯。在「磁碟工具程式」中，向現有的 APFS 容器加入一個「APFS（區分大小寫）」卷宗，例如 `ZeroWrt-build`，並將原始碼和編譯目錄放在 `/Volumes/ZeroWrt-build` 中。建議至少預留 100 GB 可用空間。

5. 進入 Bash 並設定 GNU 工具路徑：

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

6. 在上述區分大小寫的卷宗中取得原始碼，並依照本文件中的 feeds 與設定步驟進行編譯。使用一般使用者；不要使用 `sudo make`。

   ```bash
   make defconfig
   make download -j8
   make V=s -j$(nproc)

   # 如果失敗，使用單執行緒詳細輸出找出第一個錯誤
   make -j1 V=s
   ```

## 特別說明

1. 本原始碼不包含任何後門或可監控/擷取您 HTTPS 流量的閉源應用程式。SSL 安全是網路安全的最後一道堡壘；我們應當交付乾淨、安全的韌體。

2. 感謝 [OpenWrt](https://openwrt.org) 專案及所有上游貢獻者。

3. 感謝 [VIKINGYFY](https://github.com/VIKINGYFY) 和 immortalwrt (owrt) 專案提供的 Qualcomm IPQ53xx/PPE 卸載與 ath12k 相關工作，小米 BE6500 的支援正是基於這些工作。

4. 感謝 [Julius Bairaktaris](https://github.com/JuliusBairaktaris) 和 openwrt-ppe-nss 專案提供的 NSS Wi-Fi 資料平面卸載，本分支將其移植到了 Linux 7.4。

ZeroWrt 採用 [GPL-2.0-only](https://spdx.org/licenses/GPL-2.0-only.html) 授權。

## 捐贈

如果您覺得本專案對您有幫助，可以捐贈以鼓勵本專案持續開發和改進：[pay.tatalvpai.vip](https://pay.tatalvpai.vip)
