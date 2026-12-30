# Debloat Android：ADB で不要なプリインストールアプリを無効化（root 不要・元に戻せます）

![スマートフォンを持つ両手：広告とトラッカーはオフ、通話はオン](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · **日本語** · [한국어](README.ko.md) · [Română](README.ro.md)

Windows PC から、Android スマートフォンのプリインストールアプリ、ロック画面の広告、トラッカー、一部のテレメトリを無効にします。ADB を使用し、**root は不要**、**何も削除せず**、ワンクリックで元に戻せます。

**使用した端末：**

- **OPPO Reno 13**（Android 16、ColorOS 16）
- **Samsung Galaxy S22 Ultra**（Android 16、One UI）

**[ZIP をダウンロード](../../archive/refs/heads/main.zip)**

<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="チップを送る" width="266"></a>

**選ぶ理由**

- **PC 側の準備は不要**：ADB を Google から自動でダウンロードします
- **アプリのデータは残る**：アプリは削除せず、無効にするだけです
- **ダブルクリックで確認と取り消し**：DNS、アニメーション、ロック画面などの設定も元に戻せます

![デモ: Debloat Android](images/demo.gif)

## テスト状況

| 端末 | 状況 |
|---|---|
| OPPO Reno 13 | 同じ変更を ADB で手動適用しました。スクリプト自体はシミュレーションモードでのみ実行しました。 |
| Samsung Galaxy S22 Ultra（SM-S908B） | スクリプトで 18 個のアプリを無効化し、端末に拒否されたものはありませんでした。設定の変更と復元はこの端末では未テストです。 |
| 仮想の端末（シミュレーション） | すべての処理と復元を実行 |
| その他の Samsung Galaxy S、OPPO、realme、OnePlus、Xiaomi、Pixel など | 未テスト。スクリプトは端末で見つかったアプリだけを表示します。 |

スクリプトの質問は英語です。`y`（はい）または `n`（いいえ）で答えてください。

## 動作環境と必要なもの

| 項目 | 必須 | 入手方法 |
|---|---|---|
| Windows 10 または 11 | 必須 |  |
| Windows PowerShell 5.1 | 必須 | Windows に標準で入っています |
| USB デバッグを有効にした Android スマートフォン | 必須 | 設定方法は手順 1 を参照 |
| データ通信対応の USB ケーブル | 必須 | 充電専用ケーブルは使えません |
| ADB (Android SDK Platform-Tools) | 必須 | 初回実行時に Google から `platform-tools` フォルダーへ自動でダウンロードされます |
| インターネット接続 | 初回のみ | ADB のダウンロードに使います |
| [scrcpy](https://github.com/Genymobile/scrcpy), [LocalSend](https://localsend.org) | 任意 | `PC-Extras.bat` でインストールできます |

Python、Node.js、Java のインストールも、root 化も必要ありません。始める前に、大切な写真をバックアップしてください。macOS や Linux では、下の手動 ADB コマンドを使ってください。

## 1. スマートフォンの準備

1. 設定 → デバイスについて → バージョン → **ビルド番号** を 7 回タップします。Samsung：設定 → 端末情報 → ソフトウェア情報。
2. 設定 → システムとアップデート → **開発者向けオプション** → **USB デバッグ** をオンにします。Samsung では設定の一番下にあります。USB デバッグがグレー表示の場合は、「セキュリティとプライバシー」で Auto Blocker をオフにし、作業後にオンへ戻してください。
3. スマートフォンを接続してロックを解除し、**許可** をタップします。

メニュー名は機種によって異なる場合があります。

## 2. スクリプトの実行

1. ZIP をすべて展開します。圧縮ファイルの中から直接実行しないでください。
2. **Simulate.bat** を開き、無効化できるアプリを確認します。何も変更されません。
3. **Start.bat** を開き、`y` または `n` で答えます。使っているアプリには `n` と答えてください。
4. スマートフォンを再起動し、通話、インターネット、銀行アプリを確認します。
5. **USB デバッグ** をオフにします。

Windows の警告が表示された場合は、先にメモ帳で `debloat.ps1` の内容を確認できます。その後「詳細情報」→「実行」を選びます。

![Simulate.bat](images/simulation.png)

## 変更内容

| 項目 | 変更 |
|---|---|
| 推奨アプリ（質問は 1 回） | ロック画面マガジン、OPPO と Samsung の統計・診断、Facebook と Amazon の隠れたサービス、OPPO Store、カラオケ |
| 任意のアプリ（1 つずつ質問） | OPPO：ブラウザ、検索、音楽、キッズスペース。Samsung：Bixby、AR Emoji、Samsung Free、Gaming Hub、Customization Service。ほかに Link to Windows、OneDrive、Google Meet、Files by Google、CapCut など |
| AdGuard プライベート DNS | 多くの広告とトラッカーをブロックします（YouTube や Facebook 内の広告は対象外） |
| アニメーション | 2 倍の速さ |
| ロック画面 | ロック解除まで通知の内容を非表示 |
| 左側のページ（OPPO、realme、OnePlus） | ホーム画面の左にあるページを削除 |

全リストは [`apps.txt`](apps.txt) にあります。行を削除すると、そのアプリは対象外になります。

## 元に戻す

スマートフォンを接続して **Undo.bat** を開きます。スクリプトが無効にしたアプリは再び有効になり、設定は以前の値に戻ります。

`saved-….json` は削除しないでください。端末で変更した内容が記録されています。

## コマンドライン

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Apps recommended,com.heytap.browser -Settings dns,animations
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Undo
```

- `-Apps`: `recommended`、`apps.txt` のパッケージ名、またはその両方
- `-Settings`: `dns`, `animations`, `lockscreen`, `leftpage`

`-Apps` または `-Settings` を付けると、スクリプトは質問をせず、指定した項目だけを変更します。

## Claude Code、Codex などの AI CLI で使う

[`AGENTS.md`](AGENTS.md)（英語）に、AI エージェントがスクリプトを安全に実行するための手順をまとめています。Codex は自動で読み込み、Claude Code は `CLAUDE.md` 経由で読み込みます。ほかのツールでは、最初に `AGENTS.md` を読むよう指示してください。

```
git clone https://github.com/johhhnny-sins/debloat-android
cd debloat-android
```

このフォルダーでツールを起動し、次の文を貼り付けます。

> AGENTS.md を読んでください。Android スマートフォンを USB で接続しています。まずシミュレーションを実行し、各アプリの役割を説明してください。変更する前に必ず確認してください。

## ほかのツールとの比較

| ツール | Windows 版のサイズ | 動作する場所 |
|---|---|---|
| **Debloat Android** | **1.2 MB** | PC（ADB 経由） |
| [UAD-ng 1.3.1](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) | 20 MB | PC（ADB 経由） |
| [Canta 4.3.1](https://github.com/samolego/Canta) | 5.9 MB (APK) | スマートフォン（Shizuku が必要）、または PC の Chromium 系ブラウザー |

2026 年 12 月 30 日に確認。上の 2 つには Google の ADB が別途必要ですが、このツールは自動でダウンロードします。対応するアプリやメーカーは UAD-ng と Canta のほうが多いです。

このツールのリストは 47 個のアプリ、UAD-ng は 5,400 個以上です。

## トラブルシューティング

- **「found: 0」と表示される：** 別のケーブルや USB ポートを試し、ロックを解除し、USB モードをファイル転送にして、USB デバッグを確認してください。
- **ホテルや職場の Wi-Fi が使えない：** 接続設定でプライベート DNS を「自動」にしてください。
- **「refused by the phone」と表示される：** システムがそのアプリを保護しています。スクリプトは残りの処理を続けます。
- **システム更新後にアプリが復活した：** `Start.bat` をもう一度実行してください。

## 手動の ADB コマンド

`adb` をインストールした Windows、macOS、Linux で使えます：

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

`disable-user` でアプリを無効にし、`enable` で再び有効にします。設定を変更する前に、元の値（`settings get`）を控えてください。

## その他の無料ツール

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.ja.md): SD カードを 2 台のドライブにコピーし、全ファイルを検証
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.ja.md): Lightroom Classic で露出とホワイトバランスを一括調整。自分の編集から学習
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.ja.md): 書き出していない RAW 写真を見つけて別フォルダーへ移動
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.ja.md): 納品済みの JPG 写真を約 3 分の 1 に縮小。元に戻せます
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.ja.md): Android スマホの写真を USB で PC にコピーして検証
- [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv/blob/main/README.ja.md): root 化した LG webOS テレビのメモリを解放
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.ja.md): 海外ラジオを PC で文字起こし。Claude 用 MCP サーバー付き
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.ja.md): WordPress の固定ページと投稿の履歴を Git に保存

## 協力する

機種名、Android と ColorOS または One UI のバージョン、うまくいった点と失敗した点を [issue](../../issues) に書いてください。`saved-….json` は公開しないでください。ファイル名に端末のシリアル番号が含まれています。

質問やアイデアは [Discussions](../../discussions) へどうぞ。

## ライセンス

[PolyForm Noncommercial 1.0.0](LICENSE)。非商用利用は無料です。商用利用は事前に [issue](../../issues) でご連絡ください。OPPO、Samsung、Google、AdGuard とは関係のない独立したプロジェクトです。ADB は同梱されておらず、独自のライセンスのもとで Google からダウンロードされます。自己責任でご使用ください。

バナーの写真 2 点（[メイン写真](https://pixabay.com/photos/smartphone-phone-typing-key-in-431231/)、[親指を立てた手](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)）は Pixabay のもので、[Pixabay コンテンツライセンス](https://pixabay.com/service/license-summary/)が適用されます。
