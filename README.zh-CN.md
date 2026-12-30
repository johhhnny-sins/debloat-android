# Debloat Android：用 ADB 停用预装软件，无需 Root，可还原

![双手拿着手机：广告和跟踪器已关闭，通话保持开启](images/banner.png)

[English](README.md) · **中文** · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

在 Windows 电脑上停用安卓手机的预装应用、锁屏广告、跟踪器和部分遥测。本工具使用 ADB，**无需 Root**，**不删除任何内容**，并可一键还原。

**使用过的手机：**

- **OPPO Reno 13**（Android 16，ColorOS 16）
- **Samsung Galaxy S22 Ultra**（Android 16，One UI）

**[下载 ZIP](../../archive/refs/heads/main.zip)**

<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="打赏支持" width="266"></a>

**为什么选它**

- **电脑上无需配置**：会自动从 Google 下载 ADB
- **应用数据保留**：应用只是停用，不会删除
- **双击即可预览和撤销**：撤销也包括 DNS、动画和锁屏等设置

![演示: Debloat Android](images/demo.gif)

## 测试情况

| 手机 | 状态 |
|---|---|
| OPPO Reno 13 | 相同的更改已通过 ADB 手动执行。脚本本身仅以模拟模式运行过。 |
| Samsung Galaxy S22 Ultra（SM-S908B） | 脚本停用了 18 个应用，手机没有拒绝任何一个。未在该手机上测试设置更改和还原。 |
| 模拟手机 | 完整运行并完整还原 |
| 其他三星 Galaxy S、OPPO、realme、一加、小米、Pixel 等 | 未测试。脚本只会列出在手机上找到的应用。 |

脚本中的提问为英文：输入 `y`（是）或 `n`（否）。

## 环境要求与依赖

| 项目 | 是否必需 | 如何获得 |
|---|---|---|
| Windows 10 或 11 | 必需 |  |
| Windows PowerShell 5.1 | 必需 | Windows 自带 |
| 已打开 USB 调试的安卓手机 | 必需 | 按下面第 1 步设置 |
| USB 数据线 | 必需 | 仅能充电的线不行 |
| ADB (Android SDK Platform-Tools) | 必需 | 首次运行时自动从 Google 下载到 `platform-tools` 文件夹 |
| 网络连接 | 仅首次运行 | 用于下载 ADB |
| [scrcpy](https://github.com/Genymobile/scrcpy), [LocalSend](https://localsend.org) | 可选 | 运行 `PC-Extras.bat` |

无需安装 Python、Node.js 或 Java，手机也不用 Root。开始前请先备份重要照片。macOS 或 Linux 用户请使用下面的手动 ADB 命令。

## 1. 设置手机

1. 设置 → 关于本机 → 版本信息 → 连续点击 **版本号** 7 次。三星：设置 → 关于手机 → 软件信息 → **编译编号**。
2. 设置 → 系统与更新 → **开发者选项** → 打开 **USB 调试**。三星的开发者选项在设置列表底部。如果 USB 调试为灰色，请先在“安全和隐私”中关闭 Auto Blocker，完成后再重新打开。
3. 连接并解锁手机，点击 **允许**。

不同机型的菜单名称可能不同。

## 2. 运行脚本

1. 解压整个 ZIP，不要直接在压缩包内运行。
2. 打开 **Simulate.bat**，查看哪些应用可以停用。此步骤不会更改任何内容。
3. 打开 **Start.bat**，输入 `y` 或 `n`。正在使用的应用请输入 `n`。
4. 重启手机，检查通话、网络和银行应用。
5. 关闭 **USB 调试**。

如果 Windows 弹出警告，可以先用记事本查看 `debloat.ps1`，然后选择“更多信息”→“仍要运行”。

![Simulate.bat](images/simulation.png)

## 具体更改

| 步骤 | 更改 |
|---|---|
| 推荐停用的应用（只问一次） | 锁屏杂志、OPPO 和三星的统计与诊断、隐藏的 Facebook 和 Amazon 服务、OPPO Store、卡拉 OK |
| 可选应用（逐个询问） | OPPO：浏览器、搜索、音乐、儿童空间。三星：Bixby、AR Emoji、Samsung Free、Gaming Hub、Customization Service。另有 Link to Windows、OneDrive、Google Meet、Files by Google、CapCut 等 |
| AdGuard 私人 DNS | 拦截许多广告和跟踪器，但无法拦截 YouTube 或 Facebook 内的广告 |
| 动画 | 速度加快一倍 |
| 锁屏 | 解锁前隐藏通知内容 |
| 左侧页面（OPPO、realme、一加） | 移除主屏幕左侧的页面 |

完整列表见 [`apps.txt`](apps.txt)。删除某一行即可跳过该应用。

## 还原

连接手机并打开 **Undo.bat**。脚本停用的应用会重新启用，设置会恢复为之前的值。

请保留 `saved-….json` 文件，其中记录了对您手机所做的更改。

## 命令行

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Apps recommended,com.heytap.browser -Settings dns,animations
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Undo
```

- `-Apps`: `recommended`、`apps.txt` 中的包名，或两者同时使用
- `-Settings`: `dns`, `animations`, `lockscreen`, `leftpage`

使用 `-Apps` 或 `-Settings` 时，脚本不会提问，只更改您列出的内容。

## 搭配 Claude Code、Codex 或其他 AI 命令行工具使用

[`AGENTS.md`](AGENTS.md)（英文）写明了 AI 代理如何安全地运行脚本。Codex 会自动读取，Claude Code 通过 `CLAUDE.md` 读取；使用其他工具时，请先让它阅读 `AGENTS.md`。

```
git clone https://github.com/johhhnny-sins/debloat-android
cd debloat-android
```

在该文件夹中启动你的工具，然后粘贴：

> 请阅读 AGENTS.md。我的安卓手机已通过 USB 连接。先运行模拟，说明每个应用的用途，在更改任何内容之前先问我。

## 与其他工具对比

| 工具 | Windows 版下载大小 | 运行位置 |
|---|---|---|
| **Debloat Android** | **1.2 MB** | 电脑，通过 ADB |
| [UAD-ng 1.3.1](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) | 20 MB | 电脑，通过 ADB |
| [Canta 4.3.1](https://github.com/samolego/Canta) | 5.9 MB (APK) | 手机（需要 Shizuku），或电脑上的 Chromium 浏览器 |

核对日期：2026 年 12 月 30 日。前两个工具都需要另外下载 Google 的 ADB；本工具会自动为你下载。UAD-ng 和 Canta 覆盖的应用和品牌更多。

本工具的列表中有 47 个应用，UAD-ng 则超过 5,400 个。

## 常见问题

- **显示“found: 0”：** 更换数据线或 USB 接口，解锁手机，将 USB 模式设为文件传输，并检查 USB 调试。
- **酒店或公司 Wi-Fi 无法使用：** 在连接设置中将私人 DNS 改为“自动”。
- **显示“refused by the phone”：** 系统保护该应用，脚本会继续处理其他应用。
- **系统更新后应用又出现：** 再次运行 `Start.bat`。

## 手动 ADB 命令

适用于已安装 `adb` 的 Windows、macOS 和 Linux：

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

`disable-user` 用于停用应用，`enable` 用于重新启用。更改设置前，请先用 `settings get` 记下原来的值。

## 更多免费工具

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.zh-CN.md): 将 SD 卡复制到两个硬盘并校验每个文件
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.zh-CN.md): 在 Lightroom Classic 中批量调整曝光和白平衡，从你自己的修图中学习
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.zh-CN.md): 找出从未导出的 RAW 照片并移到单独的文件夹
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.zh-CN.md): 将已交付的 JPG 照片缩小到约三分之一，可撤销
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.zh-CN.md): 通过 USB 将安卓手机照片复制到电脑并校验
- [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv/blob/main/README.zh-CN.md): 为已 root 的 LG webOS 电视释放内存
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.zh-CN.md): 在电脑上把外语广播转成文字，并为 Claude 提供 MCP 服务器
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.zh-CN.md): 用 Git 保存 WordPress 页面和文章的历史记录

## 参与贡献

请提交 [issue](../../issues)，注明手机型号、Android 及 ColorOS 或 One UI 版本，以及哪些成功、哪些失败。请勿公开 `saved-….json` 文件：文件名包含手机序列号。

有问题或想法？欢迎到 [Discussions](../../discussions) 交流。

## 许可证

[PolyForm Noncommercial 1.0.0](LICENSE)。非商业用途免费。商业用途请先通过 [issue](../../issues) 联系。独立项目，与 OPPO、三星、Google 或 AdGuard 无关。本项目不包含 ADB，ADB 从 Google 下载并适用其自身许可。使用风险由您自行承担。

横幅中的两张照片来自 Pixabay（[主图](https://pixabay.com/photos/smartphone-phone-typing-key-in-431231/)、[竖起大拇指的手](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)），仍适用 [Pixabay 内容许可](https://pixabay.com/service/license-summary/)。
