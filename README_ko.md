
<div align="center">

<p align="center">
  <img src="doc/banner.jpg" alt="ZeroWrt">
</p>

[简体中文](README.md) · [繁體中文](README_zh_TW.md) · [English](README_en.md) · [日本語](README_ja.md) · [한국어](README_ko.md)

</div>

# ZeroWrt 소스 저장소에 오신 것을 환영합니다

공식 OpenWrt v25.12.7 안정 릴리스 기반, Linux 7.4 커널 탑재.

<div align="center">

![OpenWrt 25.12](https://img.shields.io/badge/OpenWrt-25.12-00B5E2?style=flat-square)
![Linux 7.4](https://img.shields.io/badge/Linux-7.4-FCC624?style=flat-square&logo=linux&logoColor=black)
![플랫폼](https://img.shields.io/badge/%ED%94%8C%EB%9E%AB%ED%8F%BC-4-2EA44F?style=flat-square)
![라이선스](https://img.shields.io/badge/%EB%9D%BC%EC%9D%B4%EC%84%A0%EC%8A%A4-GPL--2.0--only-blue?style=flat-square)
![브랜치](https://img.shields.io/badge/%EB%B8%8C%EB%9E%9C%EC%B9%98-zerowrt--25.12-F05032?style=flat-square&logo=git&logoColor=white)

</div>

ZeroWrt는 [OpenWrt](https://openwrt.org)의 포크로, 중국 본토 사용자를 대상으로 더 많은 패키지를 이식하고, 더 많은 장치를 지원하며, 기본 최적화 프로필과 현지화 수정을 포함합니다. `zerowrt-25.12` 브랜치는 공식 OpenWrt 25.12.x 포인트 릴리스를 따르며, 지원되는 모든 플랫폼에서 Linux 7.4 커널을 사용합니다.

## 지원 플랫폼

| 플랫폼 | SoC | 설명 |
| --- | --- | --- |
| **x86_64** | 일반 x86/64 | PC, 미니 PC 및 가상 머신 |
| **mediatek_filogic** | MediaTek Filogic | MT798x 시리즈 장치 |
| **qualcommax** | Qualcomm IPQ60xx / IPQ807x | NSS/PPE 하드웨어 오프로드 지원 |
| **qualcommbe** | Qualcomm IPQ53xx / IPQ95xx | Wi-Fi 7 장치 |

## 공식 채널

기술적인 질문에 대해 토론하거나 공유하고 싶으시면 다음 채널에 자유롭게 참여해 주세요:

1. QQ 그룹: 【探索无限】, 그룹 번호는 `1128603251`, 참여 링크: [클릭하여 참여](https://qm.qq.com/q/eCDmWFetQk)
2. 이슈 및 기능 요청: [GitHub Issues](https://github.com/zerowrt/zerowrt/issues)

지원되는 네 플랫폼용으로 빌드된 펌웨어 이미지는 OpenWrt-Action 빌더 저장소에서 공개됩니다: [OpenWrt-Action Releases](https://github.com/MinimaxFlora/OpenWrt-Action/releases). 플래싱하기 전에 릴리스 노트를 읽어 보시고, 이미지가 사용 중인 장치 및 플랫폼과 일치하는지 확인해 주세요.

## 더 알아보기

메인 저장소는 카테고리별 패키지를 여러 하위 저장소로 관리합니다. 웹 인터페이스를 개발하거나 ZeroWrt에 패키지를 이식하고자 하신다면, 아래에서 적합한 저장소를 찾아보세요.

- [LuCI 웹 인터페이스](https://github.com/zerowrt/luci): 웹 브라우저를 통해 장치를 제어할 수 있는 현대적이고 모듈식인 인터페이스.
- [ZeroWrt 패키지](https://github.com/zerowrt/packages): 커뮤니티에서 이식한 패키지 저장소.
- [ZeroWrt 라우팅](https://github.com/zerowrt/routing): (메시) 라우팅에 특화된 패키지.
- [ZeroWrt 텔레포니](https://github.com/zerowrt/telephony): 텔레포니 관련 패키지.
- [ZeroWrt 비디오](https://github.com/zerowrt/video): 디스플레이 서버와 클라이언트(Xorg 및 Wayland)에 특화된 패키지.

## 주의 사항

1. **ZeroWrt를 `root`로 컴파일하지 마세요**
2. 중국 본토에 거주하고 계신다면, 컴파일하기 전에 **진짜** 인터넷에 접속할 수 있는지 확인해 주세요.
3. 기본 로그인 IP는 `10.0.0.1`, 사용자 이름은 `root`, 비밀번호는 *없음*입니다.

## 컴파일 방법

1. Linux 배포판을 설치하세요. Debian 또는 Ubuntu LTS 22/24를 권장합니다.

2. 의존성을 설치합니다:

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

3. 소스 코드를 복제하고, `feeds`를 업데이트한 뒤 설정합니다. `make menuconfig`에서 지원 플랫폼 중 하나(x86_64, mediatek_filogic, qualcommax, qualcommbe)를 선택하세요.

   ```bash
   git clone -b zerowrt-25.12 --single-branch --filter=blob:none https://github.com/zerowrt/zerowrt
   cd zerowrt
   ./scripts/feeds update -a
   ./scripts/feeds install -a
   make menuconfig
   ```

4. 소스 아카이브를 다운로드하고 펌웨어를 빌드합니다. `-j` 뒤에는 병렬 작업 수를 지정합니다. 첫 빌드에서는 오류를 찾기 쉬운 단일 스레드(`-j1`)를 권장합니다.

   ```bash
   make download -j8
   make V=s -j1
   ```

이 소스 코드는 자유롭게 사용할 수 있지만, 재배포할 때는 이 GitHub 저장소로 링크를 걸어 주세요. 협력해 주셔서 감사합니다!

다시 빌드:

```bash
cd zerowrt
git pull
./scripts/feeds update -a
./scripts/feeds install -a
make defconfig
make download -j8
make V=s -j$(nproc)
```

다시 설정해야 하는 경우:

```bash
rm -rf .config
make menuconfig
make V=s -j$(nproc)
```

빌드 결과물은 `bin/targets` 디렉터리로 출력됩니다.

### WSL/WSL2를 빌드 환경으로 사용하는 경우

WSL의 `PATH`에는 공백이 포함된 Windows 경로가 들어 있을 수 있어 컴파일이 실패할 수 있습니다. `make` 앞에 다음을 붙여 주세요:

```bash
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
```

WSL 배포판에 마운트된 NTFS 형식 드라이브는 기본적으로 대소문자를 구분하지 않으므로, WSL/WSL2 빌드 검사 시 다음 오류가 반환될 가능성이 매우 높습니다:

```txt
Build dependency: OpenWrt can only be built on a case-sensitive filesystem
```

간단한 해결책은 `git clone` 전에 저장소 디렉터리를 만들고 해당 디렉터리에 대소문자 구분을 활성화하는 것입니다:

```powershell
# 관리자 권한으로 터미널 열기
PS > fsutil.exe file setCaseSensitiveInfo <your_local_zerowrt_path> enable

# 이 프로젝트를 대소문자를 구분하는 디렉터리 <your_local_zerowrt_path>에 복제하기
PS > git clone -b zerowrt-25.12 https://github.com/zerowrt/zerowrt <your_local_zerowrt_path>
```

> 이미 복제된 프로젝트 디렉터리에 `fsutil.exe`를 실행해도 효과가 없습니다. 대소문자 구분은 새로 추가되는 파일 변경에만 적용됩니다.

### macOS 컴파일

1. macOS 명령줄 도구를 설치합니다(전체 Xcode는 필요하지 않습니다):

   ```bash
   xcode-select --install
   ```

   Xcode가 이미 설치되어 있다면 이 단계를 건너뛰세요.

2. Homebrew를 설치합니다:

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

3. Homebrew를 사용해 툴체인, 의존성, 기본 패키지를 설치합니다:

   ```bash
   brew install coreutils diffutils findutils gawk gnu-getopt gnu-tar gnu-sed grep make \
     ncurses pkgconf wget quilt xz bash git rsync gpatch python3 python-setuptools go swig
   ```

4. **대소문자를 구분하는** 빌드 파일 시스템을 준비합니다. 기본 macOS APFS는 일반적으로 대소문자를 구분하지 않으므로 기본 홈 디렉터리에서 직접 빌드하지 마세요. 디스크 유틸리티에서 기존 APFS 컨테이너에 "APFS(대소문자 구분)" 볼륨(예: `ZeroWrt-build`)을 추가하고, 소스 코드와 빌드 디렉터리를 `/Volumes/ZeroWrt-build`에 두세요. 최소 100 GB의 여유 공간을 권장합니다.

5. Bash에 들어가 GNU 도구 경로를 설정합니다:

   ```bash
   eval "$(/opt/homebrew/bin/brew shellenv)" # Intel Mac: 대신 /usr/local/bin/brew 사용
   bash
   export BREW_PREFIX="$(brew --prefix)"
   for tool in coreutils diffutils findutils gnu-tar gnu-sed grep make; do
     export PATH="$BREW_PREFIX/opt/$tool/libexec/gnubin:$PATH"
   done
   export PATH="$BREW_PREFIX/opt/gnu-getopt/bin:$PATH"
   umask 022
   ```

6. 위의 대소문자 구분 볼륨에서 소스 코드를 가져오고, 이 문서의 feeds 및 설정 단계에 따라 컴파일합니다. 일반 사용자를 사용하고, `sudo make`는 사용하지 마세요.

   ```bash
   make defconfig
   make download -j8
   make V=s -j$(nproc)

   # 실패하면 단일 스레드 상세 출력으로 첫 번째 오류를 찾기
   make -j1 V=s
   ```

## 특별 참고 사항

1. 이 소스 코드에는 백도어나 HTTPS 트래픽을 모니터링/캡처할 수 있는 클로즈드 소스 애플리케이션이 전혀 포함되어 있지 않습니다. SSL 보안은 사이버 보안의 마지막 보루이며, 깨끗하고 안전한 펌웨어를 제공하는 것이 저희가 지향하는 바입니다.

2. [OpenWrt](https://openwrt.org) 프로젝트와 모든 업스트림 기여자에게 감사드립니다.

3. Xiaomi BE6500 지원의 기반이 된 Qualcomm IPQ53xx/PPE 오프로드 및 ath12k 작업에 대해 [VIKINGYFY](https://github.com/VIKINGYFY)와 immortalwrt (owrt) 프로젝트에 감사드립니다.

4. 이 브랜치가 Linux 7.4로 이식한 NSS Wi-Fi 데이터 플레인 오프로드에 대해 [Julius Bairaktaris](https://github.com/JuliusBairaktaris)와 openwrt-ppe-nss 프로젝트에 감사드립니다.

ZeroWrt는 [GPL-2.0-only](https://spdx.org/licenses/GPL-2.0-only.html) 라이선스로 제공됩니다.

## 기부

이 프로젝트가 도움이 된다고 생각하신다면, 프로젝트가 계속 개발되고 개선될 수 있도록 기부로 응원해 주실 수 있습니다: [pay.tatalvpai.vip](https://pay.tatalvpai.vip)
