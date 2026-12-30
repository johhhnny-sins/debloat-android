# Debloat Android: ADB로 불필요한 기본 앱 끄기, 루팅 불필요, 되돌리기 가능

![휴대전화를 든 두 손: 광고와 추적기는 꺼짐, 통화는 켜짐](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · **한국어** · [Română](README.ro.md)

Windows PC에서 Android 휴대전화의 기본 설치 앱, 잠금 화면 광고, 추적기, 일부 원격 측정을 끕니다. ADB를 사용하며 **루팅이 필요 없고**, **아무것도 삭제하지 않으며**, 클릭 한 번으로 되돌릴 수 있습니다.

**사용한 휴대전화:**

- **OPPO Reno 13** (Android 16, ColorOS 16)
- **Samsung Galaxy S22 Ultra** (Android 16, One UI)

**[ZIP 다운로드](../../archive/refs/heads/main.zip)**

<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="팁 보내기" width="266"></a>

**이 도구를 고르는 이유**

- **PC에서 설정할 것이 없음**: Google에서 ADB를 자동으로 내려받습니다
- **앱 데이터 유지**: 앱을 삭제하지 않고 사용 중지만 합니다
- **더블클릭으로 미리 보기와 되돌리기**: DNS, 애니메이션, 잠금 화면 같은 설정도 되돌립니다

![데모: Debloat Android](images/demo.gif)

## 테스트 현황

| 휴대전화 | 상태 |
|---|---|
| OPPO Reno 13 | 같은 변경을 ADB로 직접 적용했습니다. 스크립트 자체는 시뮬레이션 모드로만 실행했습니다. |
| Samsung Galaxy S22 Ultra (SM-S908B) | 스크립트가 앱 18개를 껐고 휴대전화가 거부한 앱은 없었습니다. 설정 변경과 되돌리기는 이 기기에서 테스트하지 않았습니다. |
| 가상 휴대전화(시뮬레이션) | 전체 실행 및 전체 되돌리기 |
| 기타 Samsung Galaxy S, OPPO, realme, OnePlus, Xiaomi, Pixel 등 | 테스트하지 않았습니다. 스크립트는 휴대전화에서 찾은 앱만 보여 줍니다. |

스크립트의 질문은 영어로 나옵니다. `y`(예) 또는 `n`(아니요)으로 답하세요.

## 요구 사항 및 의존성

| 항목 | 필수 여부 | 준비 방법 |
|---|---|---|
| Windows 10 또는 11 | 필수 |  |
| Windows PowerShell 5.1 | 필수 | Windows에 기본 포함 |
| USB 디버깅을 켠 Android 휴대전화 | 필수 | 아래 1단계 참고 |
| 데이터 전송용 USB 케이블 | 필수 | 충전 전용 케이블은 사용할 수 없습니다 |
| ADB (Android SDK Platform-Tools) | 필수 | 처음 실행할 때 Google에서 `platform-tools` 폴더로 자동으로 내려받습니다 |
| 인터넷 연결 | 첫 실행 때만 | ADB를 내려받는 데 사용합니다 |
| [scrcpy](https://github.com/Genymobile/scrcpy), [LocalSend](https://localsend.org) | 선택 | `PC-Extras.bat`으로 설치 |

Python, Node.js, Java를 설치하거나 휴대전화를 루팅할 필요가 없습니다. 시작하기 전에 중요한 사진을 백업해 두세요. macOS나 Linux에서는 아래의 수동 ADB 명령을 사용하세요.

## 1. 휴대전화 준비

1. 설정 → 기기 정보 → 버전 → **빌드 번호**를 7번 누릅니다. Samsung: 설정 → 휴대전화 정보 → 소프트웨어 정보.
2. 설정 → 시스템 및 업데이트 → **개발자 옵션** → **USB 디버깅**을 켭니다. Samsung은 설정 맨 아래에 있습니다. USB 디버깅이 회색이면 보안 및 개인정보 보호에서 Auto Blocker를 끄고, 작업이 끝나면 다시 켜세요.
3. 휴대전화를 연결하고 잠금을 해제한 뒤 **허용**을 누릅니다.

메뉴 이름은 모델마다 다를 수 있습니다.

## 2. 스크립트 실행

1. ZIP 전체의 압축을 풉니다. 압축 파일 안에서 바로 실행하지 마세요.
2. **Simulate.bat**을 열어 끌 수 있는 앱을 확인합니다. 아무것도 바뀌지 않습니다.
3. **Start.bat**을 열고 `y` 또는 `n`으로 답합니다. 사용하는 앱에는 `n`으로 답하세요.
4. 휴대전화를 다시 시작하고 통화, 인터넷, 은행 앱을 확인합니다.
5. **USB 디버깅**을 끕니다.

Windows 경고가 나타나면 먼저 메모장으로 `debloat.ps1`을 읽어 볼 수 있습니다. 그런 다음 추가 정보 → 실행을 선택하세요.

![Simulate.bat](images/simulation.png)

## 변경 내용

| 단계 | 변경 |
|---|---|
| 권장 앱, 질문 한 번 | 잠금 화면 매거진, OPPO 및 Samsung 통계와 진단, 숨겨진 Facebook 및 Amazon 서비스, OPPO Store, 노래방 |
| 선택 앱, 앱마다 질문 | OPPO: 브라우저, 검색, 음악, 어린이 공간. Samsung: Bixby, AR Emoji, Samsung Free, Gaming Hub, Customization Service. 그 밖에 Link to Windows, OneDrive, Google Meet, Files by Google, CapCut 등 |
| AdGuard 프라이빗 DNS | 많은 광고와 추적기를 차단하지만 YouTube나 Facebook 광고는 차단하지 않습니다 |
| 애니메이션 | 두 배 빠르게 |
| 잠금 화면 | 잠금을 해제할 때까지 알림 내용을 숨깁니다 |
| 왼쪽 페이지(OPPO, realme, OnePlus) | 홈 화면 왼쪽 페이지를 제거합니다 |

전체 목록은 [`apps.txt`](apps.txt)에 있습니다. 줄을 지우면 해당 앱을 건너뜁니다.

## 되돌리기

휴대전화를 연결하고 **Undo.bat**을 엽니다. 스크립트가 끈 앱이 다시 켜지고 설정은 이전 값으로 돌아갑니다.

`saved-….json` 파일을 보관하세요. 휴대전화에서 변경한 내용이 저장되어 있습니다.

## 명령줄

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Apps recommended,com.heytap.browser -Settings dns,animations
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Undo
```

- `-Apps`: `recommended`, `apps.txt`의 패키지 이름 또는 둘 다
- `-Settings`: `dns`, `animations`, `lockscreen`, `leftpage`

`-Apps` 또는 `-Settings`를 사용하면 스크립트가 질문하지 않고 지정한 항목만 변경합니다.

## Claude Code, Codex 등 AI CLI와 함께 사용하기

[`AGENTS.md`](AGENTS.md)(영문)에는 AI 에이전트가 스크립트를 안전하게 실행하는 방법이 적혀 있습니다. Codex는 이 파일을 자동으로 읽고, Claude Code는 `CLAUDE.md`를 통해 읽습니다. 다른 도구에서는 먼저 `AGENTS.md`를 읽으라고 요청하세요.

```
git clone https://github.com/johhhnny-sins/debloat-android
cd debloat-android
```

해당 폴더에서 도구를 실행한 뒤 다음을 붙여 넣으세요.

> AGENTS.md를 읽어 줘. 내 Android 휴대전화가 USB로 연결되어 있어. 시뮬레이션을 실행해서 각 앱이 무슨 일을 하는지 설명하고, 무엇이든 바꾸기 전에 나에게 먼저 물어봐.

## 다른 도구와 비교

| 도구 | Windows용 다운로드 | 실행 위치 |
|---|---|---|
| **Debloat Android** | **1.2 MB** | PC, ADB 사용 |
| [UAD-ng 1.3.1](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) | 20 MB | PC, ADB 사용 |
| [Canta 4.3.1](https://github.com/samolego/Canta) | 5.9 MB (APK) | 휴대전화(Shizuku 필요) 또는 PC의 Chromium 브라우저 |

2026년 12월 30일에 확인했습니다. 위의 두 도구에는 Google의 ADB가 따로 필요하며, 이 도구는 자동으로 내려받습니다. UAD-ng와 Canta는 더 많은 앱과 제조사를 다룹니다.

이 도구의 목록에는 앱 47개가 있고, UAD-ng에는 5,400개가 넘습니다.

## 문제 해결

- **"found: 0"이 나올 때:** 다른 케이블이나 USB 포트를 써 보고, 잠금을 해제하고, USB 모드를 파일 전송으로 바꾼 뒤 USB 디버깅을 확인하세요.
- **호텔이나 회사 Wi-Fi가 안 될 때:** 연결 설정에서 프라이빗 DNS를 자동으로 바꾸세요.
- **"refused by the phone"이 나올 때:** 시스템이 그 앱을 보호합니다. 스크립트는 나머지를 계속 진행합니다.
- **시스템 업데이트 후 앱이 다시 나타날 때:** `Start.bat`을 다시 실행하세요.

## 수동 ADB 명령

`adb`가 설치된 Windows, macOS, Linux에서 사용할 수 있습니다:

```
adb devices
adb shell pm list packages
adb shell pm disable-user --user 0 com.heytap.pictorial
adb shell pm enable --user 0 com.heytap.pictorial

adb shell settings get global private_dns_mode
adb shell settings put global private_dns_specifier dns.adguard-dns.com
adb shell settings put global private_dns_mode hostname
adb shell settings put global window_animation_scale 0.5
```

`disable-user`는 앱을 끄고 `enable`은 다시 켭니다. 설정을 바꾸기 전에 이전 값(`settings get`)을 적어 두세요.

## 다른 무료 도구

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.ko.md): SD 카드를 두 드라이브에 복사하고 모든 파일을 검증
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.ko.md): Lightroom Classic에서 노출과 화이트 밸런스를 일괄 보정, 내 편집에서 학습
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.ko.md): 내보내지 않은 RAW 사진을 찾아 따로 옮기기
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.ko.md): 납품한 JPG 사진을 약 3분의 1 크기로 축소, 되돌리기 가능
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.ko.md): Android 휴대폰 사진을 USB로 PC에 복사하고 검증
- [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv/blob/main/README.ko.md): 루팅된 LG webOS TV의 메모리 확보
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.ko.md): 외국 라디오를 PC에서 텍스트로 변환, Claude용 MCP 서버 포함
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.ko.md): WordPress 페이지와 글의 변경 기록을 Git에 저장

## 기여하기

휴대전화 모델, Android 및 ColorOS 또는 One UI 버전, 잘된 점과 안 된 점을 [issue](../../issues)로 남겨 주세요. `saved-….json` 파일은 공개하지 마세요. 파일 이름에 휴대전화 일련번호가 들어 있습니다.

질문이나 아이디어는 [Discussions](../../discussions)에 남겨 주세요.

## 라이선스

[PolyForm Noncommercial 1.0.0](LICENSE). 비상업적 사용은 무료입니다. 상업적으로 사용하려면 먼저 [issue](../../issues)로 문의해 주세요. OPPO, Samsung, Google, AdGuard와 관련 없는 독립 프로젝트입니다. ADB는 포함되어 있지 않으며 Google에서 자체 라이선스에 따라 다운로드됩니다. 사용에 따른 책임은 사용자에게 있습니다.

배너에 쓰인 사진 두 장([메인 사진](https://pixabay.com/photos/smartphone-phone-typing-key-in-431231/), [엄지를 든 손](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/))은 Pixabay에서 가져왔으며 [Pixabay 콘텐츠 라이선스](https://pixabay.com/service/license-summary/)가 적용됩니다.
