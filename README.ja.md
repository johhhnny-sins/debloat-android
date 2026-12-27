# Debloat Android：ADB で不要なプリインストールアプリを無効化（root 不要・元に戻せます）

![Debloat Android](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · **日本語** · [한국어](README.ko.md) · [Română](README.ro.md)

Windows PC から、Android スマートフォンのプリインストールアプリ、ロック画面の広告、トラッカー、一部のテレメトリを無効にします。ADB を使用し、**root は不要**、**何も削除せず**、ワンクリックで元に戻せます。

**使用した端末：**

- **OPPO Reno 13**（Android 16、ColorOS 16）
- **Samsung Galaxy S22 Ultra**（Android 16、One UI）

**[ZIP をダウンロード](../../archive/refs/heads/main.zip)**

<a href="https://ko-fi.com/johhhnnysins"><img src="https://img.shields.io/badge/Buy_me_a_coffee-FF5E5B?style=for-the-badge&logo=ko-fi&logoColor=white" alt="Buy me a coffee on Ko-fi" width="340"></a>

## テスト状況

| 端末 | 状況 |
|---|---|
| OPPO Reno 13 | 同じ変更を ADB で手動適用しました。スクリプト自体はシミュレーションモードでのみ実行しました。 |
| Samsung Galaxy S22 Ultra（SM-S908B） | スクリプトで 18 個のアプリを無効化し、端末に拒否されたものはありませんでした。設定の変更と復元はこの端末では未テストです。 |
| 仮想の端末（シミュレーション） | すべての処理と復元を実行 |
| その他の Samsung Galaxy S、OPPO、realme、OnePlus、Xiaomi、Pixel など | 未テスト。スクリプトは端末で見つかったアプリだけを表示します。 |

スクリプトの質問は英語です。`y`（はい）または `n`（いいえ）で答えてください。

## 必要なもの

- インターネットに接続した Windows 10 または 11 の PC
- データ転送対応の USB ケーブル（充電専用は不可）
- 大切な写真のバックアップ

初回起動時に `adb` が Google から自動でダウンロードされます。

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

## 協力する

機種名、Android と ColorOS または One UI のバージョン、うまくいった点と失敗した点を [issue](../../issues) に書いてください。`saved-….json` は公開しないでください。ファイル名に端末のシリアル番号が含まれています。

## ライセンス

[PolyForm Noncommercial 1.0.0](LICENSE)。非商用利用は無料です。商用利用は事前に [issue](../../issues) でご連絡ください。OPPO、Samsung、Google、AdGuard とは関係のない独立したプロジェクトです。ADB は同梱されておらず、独自のライセンスのもとで Google からダウンロードされます。自己責任でご使用ください。
