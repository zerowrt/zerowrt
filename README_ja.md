
<div align="center">

<p align="center">
  <img src="doc/banner.jpg" alt="ZeroWrt">
</p>

[简体中文](README.md) · [繁體中文](README_zh_TW.md) · [English](README_en.md) · [日本語](README_ja.md) · [한국어](README_ko.md)

</div>

# ZeroWrt ソースリポジトリへようこそ

公式 OpenWrt v25.12.7 安定版をベースに、Linux 7.4 カーネルを搭載。

<div align="center">

![OpenWrt 25.12](https://img.shields.io/badge/OpenWrt-25.12-00B5E2?style=flat-square)
![Linux 7.4](https://img.shields.io/badge/Linux-7.4-FCC624?style=flat-square&logo=linux&logoColor=black)
![プラットフォーム](https://img.shields.io/badge/%E3%83%97%E3%83%A9%E3%83%83%E3%83%88%E3%83%95%E3%82%A9%E3%83%BC%E3%83%A0-4-2EA44F?style=flat-square)
![ライセンス](https://img.shields.io/badge/%E3%83%A9%E3%82%A4%E3%82%BB%E3%83%B3%E3%82%B9-GPL--2.0--only-blue?style=flat-square)
![ブランチ](https://img.shields.io/badge/%E3%83%96%E3%83%A9%E3%83%B3%E3%83%81-zerowrt--25.12-F05032?style=flat-square&logo=git&logoColor=white)

</div>

ZeroWrt は [OpenWrt](https://openwrt.org) のフォークで、中国本土のユーザーを対象に、より多くのパッケージを移植し、より多くのデバイスをサポートし、デフォルトで最適化されたプロファイルとローカライズ変更を含んでいます。`zerowrt-25.12` ブランチは公式 OpenWrt 25.12.x ポイントリリースに追随し、すべてのサポート対象プラットフォームで Linux 7.4 カーネルを使用します。

## サポート対象プラットフォーム

| プラットフォーム | SoC | 説明 |
| --- | --- | --- |
| **x86_64** | 汎用 x86/64 | PC、ミニ PC、仮想マシン |
| **mediatek_filogic** | MediaTek Filogic | MT798x シリーズデバイス |
| **qualcommax** | Qualcomm IPQ60xx / IPQ807x | NSS/PPE ハードウェアオフロード対応 |
| **qualcommbe** | Qualcomm IPQ53xx / IPQ95xx | Wi-Fi 7 デバイス |

## 公式チャンネル

技術的な質問について議論や共有をしたい場合は、以下のチャンネルへお気軽にご参加ください：

1. QQ グループ：【探索无限】、グループ番号は `1128603251`、参加リンク：[クリックして参加](https://qm.qq.com/q/eCDmWFetQk)
2. 不具合報告と機能リクエスト：[GitHub Issues](https://github.com/zerowrt/zerowrt/issues)

サポート対象の 4 プラットフォーム向けにビルド済みファームウェアイメージは、OpenWrt-Action ビルダーリポジトリで公開されています：[OpenWrt-Action Releases](https://github.com/MinimaxFlora/OpenWrt-Action/releases)。書き込み前にリリースノートをお読みいただき、イメージがお使いのデバイスとプラットフォームに一致していることをご確認ください。

## 詳しく知る

メインリポジトリでは、異なるカテゴリのパッケージを複数のサブリポジトリで管理しています。Web インターフェースの開発や ZeroWrt へのパッケージ移植を行いたい場合は、以下から適切なリポジトリをお選びください。

- [LuCI Web インターフェース](https://github.com/zerowrt/luci)：Web ブラウザ経由でデバイスを制御できる、モダンでモジュール式のインターフェース。
- [ZeroWrt パッケージ](https://github.com/zerowrt/packages)：コミュニティによる移植パッケージのリポジトリ。
- [ZeroWrt ルーティング](https://github.com/zerowrt/routing)：（メッシュ）ルーティングに特化したパッケージ。
- [ZeroWrt テレフォニー](https://github.com/zerowrt/telephony)：テレフォニー関連パッケージ。
- [ZeroWrt ビデオ](https://github.com/zerowrt/video)：ディスプレイサーバーとクライアント（Xorg および Wayland）に特化したパッケージ。

## 注意事項

1. **ZeroWrt を `root` でコンパイルしないでください**
2. 中国本土にお住まいの場合は、コンパイル前に**本当の**インターネットに接続できることをご確認ください。
3. デフォルトのログイン IP は `10.0.0.1`、ユーザー名は `root`、パスワードは*なし*です。

## コンパイル方法

1. Linux ディストリビューションをインストールしてください。Debian または Ubuntu LTS 22/24 が推奨です。

2. 依存パッケージをインストールします：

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

3. ソースコードをクローンし、`feeds` を更新して設定します。`make menuconfig` で、サポート対象プラットフォームのいずれか（x86_64、mediatek_filogic、qualcommax、qualcommbe）を選択してください。

   ```bash
   git clone -b zerowrt-25.12 --single-branch --filter=blob:none https://github.com/zerowrt/zerowrt
   cd zerowrt
   ./scripts/feeds update -a
   ./scripts/feeds install -a
   make menuconfig
   ```

4. ソースアーカイブをダウンロードしてファームウェアをビルドします。`-j` には並列ジョブ数を指定します。初回ビルドでは、エラーを特定しやすいシングルスレッド（`-j1`）を推奨します。

   ```bash
   make download -j8
   make V=s -j1
   ```

このソースコードは自由に使用できますが、再配布する際はこの GitHub リポジトリへのリンクを記載してください。ご協力ありがとうございます！

再ビルド：

```bash
cd zerowrt
git pull
./scripts/feeds update -a
./scripts/feeds install -a
make defconfig
make download -j8
make V=s -j$(nproc)
```

再設定が必要な場合：

```bash
rm -rf .config
make menuconfig
make V=s -j$(nproc)
```

ビルド成果物は `bin/targets` ディレクトリに出力されます。

### WSL/WSL2 をビルド環境として使用する場合

WSL の `PATH` にはスペースを含む Windows パスが含まれている可能性があり、コンパイルが失敗する原因となります。`make` の前に以下を付けてください：

```bash
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
```

WSL ディストリビューションにマウントされた NTFS 形式のドライブはデフォルトで大文字・小文字を区別しないため、WSL/WSL2 のビルドチェック時に以下のエラーが返る可能性が非常に高くなります：

```txt
Build dependency: OpenWrt can only be built on a case-sensitive filesystem
```

簡単な解決策は、`git clone` の前にリポジトリディレクトリを作成し、そのディレクトリで大文字・小文字の区別を有効にすることです：

```powershell
# 管理者としてターミナルを開く
PS > fsutil.exe file setCaseSensitiveInfo <your_local_zerowrt_path> enable

# このプロジェクトを大文字・小文字を区別するディレクトリ <your_local_zerowrt_path> にクローンする
PS > git clone -b zerowrt-25.12 https://github.com/zerowrt/zerowrt <your_local_zerowrt_path>
```

> すでにクローン済みのプロジェクトディレクトリに対して `fsutil.exe` を実行しても効果はありません。大文字・小文字の区別は、新たに追加されるファイルの変更にのみ適用されます。

### macOS でのコンパイル

1. macOS コマンドラインツールをインストールします（完全な Xcode は不要です）：

   ```bash
   xcode-select --install
   ```

   Xcode がすでにインストールされている場合は、この手順をスキップしてください。

2. Homebrew をインストールします：

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

3. Homebrew を使用してツールチェーン、依存パッケージ、基本パッケージをインストールします：

   ```bash
   brew install coreutils diffutils findutils gawk gnu-getopt gnu-tar gnu-sed grep make \
     ncurses pkgconf wget quilt xz bash git rsync gpatch python3 python-setuptools go swig
   ```

4. **大文字・小文字を区別する**ビルド用ファイルシステムを用意します。デフォルトの macOS APFS は通常、大文字・小文字を区別しないため、デフォルトのホームディレクトリで直接ビルドしないでください。ディスクユーティリティで、既存の APFS コンテナに「APFS（大文字/小文字を区別）」ボリューム（例：`ZeroWrt-build`）を追加し、ソースコードとビルドディレクトリを `/Volumes/ZeroWrt-build` に配置してください。少なくとも 100 GB の空き容量が推奨です。

5. Bash に入り、GNU ツールのパスを設定します：

   ```bash
   eval "$(/opt/homebrew/bin/brew shellenv)" # Intel Mac：代わりに /usr/local/bin/brew を使用
   bash
   export BREW_PREFIX="$(brew --prefix)"
   for tool in coreutils diffutils findutils gnu-tar gnu-sed grep make; do
     export PATH="$BREW_PREFIX/opt/$tool/libexec/gnubin:$PATH"
   done
   export PATH="$BREW_PREFIX/opt/gnu-getopt/bin:$PATH"
   umask 022
   ```

6. 上記の大文字・小文字を区別するボリュームでソースコードを取得し、本ドキュメントの feeds と設定の手順に従ってコンパイルします。通常ユーザーを使用し、`sudo make` は使用しないでください。

   ```bash
   make defconfig
   make download -j8
   make V=s -j$(nproc)

   # 失敗した場合は、シングルスレッドの詳細出力で最初のエラーを特定する
   make -j1 V=s
   ```

## 特記事項

1. このソースコードには、バックドアや、HTTPS トラフィックを監視/キャプチャできるクローズドソースアプリケーションは一切含まれていません。SSL セキュリティはサイバーセキュリティの最後の砦です。クリーンで安全なファームウェアを提供することこそが私たちの目指すところです。

2. [OpenWrt](https://openwrt.org) プロジェクトとすべての上流コントリビューターに感謝します。

3. Xiaomi BE6500 サポートの基盤となっている Qualcomm IPQ53xx/PPE オフロードと ath12k に関する作業について、[VIKINGYFY](https://github.com/VIKINGYFY) 氏と immortalwrt (owrt) プロジェクトに感謝します。

4. 本ブランチが Linux 7.4 に移植した NSS Wi-Fi データプレーンオフロードについて、[Julius Bairaktaris](https://github.com/JuliusBairaktaris) 氏と openwrt-ppe-nss プロジェクトに感謝します。

ZeroWrt は [GPL-2.0-only](https://spdx.org/licenses/GPL-2.0-only.html) ライセンスで提供されています。

## 寄付

このプロジェクトが役に立つと思われた場合は、プロジェクトの開発と改善の継続を応援するためにご寄付いただけます：[pay.tatalvpai.vip](https://pay.tatalvpai.vip)
