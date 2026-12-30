<div dir="rtl">

# إيقاف التطبيقات غير المرغوبة على Android عبر ADB، بدون روت ومع إمكانية التراجع: Debloat Android

![يدان تمسكان هاتفًا: الإعلانات وأدوات التتبع متوقفة والمكالمات مفعّلة](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · **العربية** · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

أوقف من حاسوب Windows التطبيقات المثبتة مسبقًا على هاتف Android، وإعلانات شاشة القفل، وأدوات التتبع، وجزءًا من بيانات القياس. تستخدم الأداة ADB، **ولا تحتاج إلى روت**، **ولا تحذف شيئًا**، ويمكن التراجع بنقرة واحدة.

**الهواتف المستخدمة:**

- **OPPO Reno 13** (Android 16, ColorOS 16)
- **Samsung Galaxy S22 Ultra** (Android 16, One UI)

**[تنزيل ملف ZIP](../../archive/refs/heads/main.zip)**

<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="اترك إكرامية" width="266"></a>

**لماذا هذه الأداة**

- **لا إعداد على الحاسوب**: تنزّل ADB من Google تلقائيًا
- **تبقى بيانات التطبيقات**: تُعطَّل التطبيقات ولا تُحذف
- **معاينة وتراجع بنقرة مزدوجة**: يشمل التراجع إعدادات مثل DNS والحركات وشاشة القفل

![عرض توضيحي: Debloat Android](images/demo.gif)

## ما الذي تم اختباره

| الهاتف | الحالة |
|---|---|
| OPPO Reno 13 | طُبّقت التغييرات نفسها يدويًا عبر ADB. أما السكربت فشُغّل عليه في وضع المحاكاة فقط. |
| Samsung Galaxy S22 Ultra (SM-S908B) | أوقف السكربت 18 تطبيقًا ولم يرفض الهاتف أيًّا منها. لم تُختبر عليه الإعدادات ولا التراجع. |
| هاتف محاكى | تشغيل كامل وتراجع كامل |
| هواتف Samsung Galaxy S الأخرى وOPPO وrealme وOnePlus وXiaomi وPixel وغيرها | لم تُختبر. يعرض السكربت فقط التطبيقات التي يجدها على الهاتف. |

أسئلة السكربت بالإنجليزية: أجب بـ `y` (نعم) أو `n` (لا).

## المتطلبات والاعتماديات

| المطلوب | ضروري؟ | كيف تحصل عليه |
|---|---|---|
| Windows 10 أو 11 | نعم |  |
| Windows PowerShell 5.1 | نعم | موجود في Windows |
| هاتف Android مع تفعيل تصحيح أخطاء USB | نعم | موضّح في الخطوة 1 |
| كابل USB ينقل البيانات | نعم | الكابل المخصص للشحن فقط لا يعمل |
| ADB (Android SDK Platform-Tools) | نعم | يُنزَّل تلقائيًا من Google إلى مجلد `platform-tools` عند أول تشغيل |
| اتصال بالإنترنت | عند أول تشغيل فقط | لتنزيل ADB |
| [scrcpy](https://github.com/Genymobile/scrcpy), [LocalSend](https://localsend.org) | اختياري | عبر `PC-Extras.bat` |

لا حاجة إلى تثبيت Python أو Node.js أو Java، ولا إلى روت. احتفظ بنسخة احتياطية من صورك المهمة قبل البدء. على macOS أو Linux استخدم أوامر ADB اليدوية أدناه.

## 1. جهّز الهاتف

1. الإعدادات ← حول الجهاز ← الإصدار ← اضغط 7 مرات على **رقم الإصدار (Build number)**. في Samsung: الإعدادات ← حول الهاتف ← معلومات البرنامج.
2. الإعدادات ← النظام والتحديثات ← **خيارات المطور (Developer options)** ← فعّل **تصحيح أخطاء USB (USB debugging)**. في Samsung تجدها أسفل الإعدادات. إذا كان الخيار باللون الرمادي، فأوقف Auto Blocker من الأمان والخصوصية، ثم أعد تفعيله عند الانتهاء.
3. وصّل الهاتف وافتح قفله واضغط **سماح (Allow)**.

قد تختلف أسماء القوائم حسب الطراز.

## 2. شغّل السكربت

1. فك ضغط ملف ZIP كاملًا. لا تشغّله من داخل الملف المضغوط.
2. افتح **Simulate.bat** لترى ما يمكن إيقافه. لا يغيّر شيئًا.
3. افتح **Start.bat** وأجب بـ `y` أو `n`. أجب بـ `n` للتطبيقات التي تستخدمها.
4. أعد تشغيل الهاتف. تحقق من المكالمات والإنترنت وتطبيق البنك.
5. أوقف **تصحيح أخطاء USB**.

إذا ظهر تحذير من Windows، يمكنك أولًا قراءة `debloat.ps1` في المفكرة، ثم اختر More info ثم Run anyway.

![Simulate.bat](images/simulation.png)

## ماذا يفعل

| الخطوة | التغيير |
|---|---|
| التطبيقات الموصى بإيقافها، سؤال واحد | مجلة شاشة القفل، إحصاءات وتشخيصات OPPO وSamsung، خدمات Facebook وAmazon المخفية، OPPO Store، الكاريوكي |
| التطبيقات الاختيارية، سؤال لكل تطبيق | OPPO: المتصفح والبحث والموسيقى ومساحة الأطفال. Samsung: Bixby وAR Emoji وSamsung Free وGaming Hub وCustomization Service. وأيضًا Link to Windows وOneDrive وGoogle Meet وFiles by Google وCapCut وغيرها |
| DNS خاص من AdGuard | يحجب كثيرًا من الإعلانات وأدوات التتبع، لكن ليس إعلانات YouTube أو Facebook |
| الحركات | أسرع بمرتين |
| شاشة القفل | تخفي محتوى الإشعارات حتى تفتح القفل |
| الصفحة اليسرى (OPPO وrealme وOnePlus) | تزيل الصفحة الواقعة يسار الشاشة الرئيسية |

القائمة الكاملة في [`apps.txt`](apps.txt). احذف سطرًا لتخطي ذلك التطبيق.

## التراجع

وصّل الهاتف وافتح **Undo.bat**. تعود التطبيقات التي أوقفها السكربت إلى العمل، وتعود الإعدادات إلى قيمها السابقة.

احتفظ بملف `saved-….json`، ففيه سجل ما تغيّر على هاتفك.

## سطر الأوامر

<div dir="ltr">

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Apps recommended,com.heytap.browser -Settings dns,animations
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Undo
```

</div>

- `-Apps`: ‏`recommended` أو أسماء الحزم من `apps.txt` أو كلاهما
- `-Settings`: `dns`, `animations`, `lockscreen`, `leftpage`

عند استخدام `-Apps` أو `-Settings` لا يطرح السكربت أي أسئلة، ويغيّر فقط ما تحدده.

## الاستخدام مع Claude Code أو Codex أو أي أداة ذكاء اصطناعي أخرى في الطرفية

يشرح ملف [`AGENTS.md`](AGENTS.md) (بالإنجليزية) للوكيل كيف يشغّل السكربت بأمان. يقرؤه Codex تلقائيًا، ويقرؤه Claude Code من خلال `CLAUDE.md`. أما مع الأدوات الأخرى فاطلب منها قراءة `AGENTS.md` أولًا.

<div dir="ltr">

```
git clone https://github.com/johhhnny-sins/debloat-android
cd debloat-android
```

</div>

شغّل أداتك داخل هذا المجلد، ثم الصق ما يلي:

> اقرأ AGENTS.md. هاتفي Android موصول عبر USB. شغّل المحاكاة، واشرح لي وظيفة كل تطبيق، واسألني قبل أن تغيّر أي شيء.

## مقارنة بأدوات أخرى

| الأداة | حجم التنزيل لنظام Windows | تعمل على |
|---|---|---|
| **Debloat Android** | **1.2 MB** | الحاسوب عبر ADB |
| [UAD-ng 1.3.1](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) | 20 MB | الحاسوب عبر ADB |
| [Canta 4.3.1](https://github.com/samolego/Canta) | 5.9 MB (APK) | الهاتف مع Shizuku، أو متصفح Chromium على الحاسوب |

جرى التحقق في 30 ديسمبر 2026. تحتاج الأداتان الأوليان إلى تنزيل ADB من Google على حدة، وهذه الأداة تنزّله لك. تغطي UAD-ng وCanta تطبيقات وعلامات تجارية أكثر.

تضم قائمة هذه الأداة 47 تطبيقًا، بينما تضم قائمة UAD-ng أكثر من 5,400.

## المشكلات

- **ظهور "found: 0":** جرّب كابلًا أو منفذ USB آخر، وافتح قفل الهاتف، واختر وضع نقل الملفات، وتحقق من تصحيح أخطاء USB.
- **توقفت شبكة Wi-Fi في فندق أو مكتب:** اضبط DNS الخاص على "تلقائي" في إعدادات الاتصال.
- **ظهور "refused by the phone":** يحمي النظام هذا التطبيق، ويتابع السكربت مع البقية.
- **عادت التطبيقات بعد تحديث النظام:** شغّل `Start.bat` مرة أخرى.

## أوامر ADB اليدوية

على Windows أو macOS أو Linux مع تثبيت `adb`:

</div>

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

<div dir="rtl">

الأمر `disable-user` يوقف التطبيق، و`enable` يعيد تشغيله. دوّن القيمة القديمة لأي إعداد (`settings get`) قبل تغييره.

## المزيد من الأدوات المجانية

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.ar.md): نسخ بطاقات SD إلى قرصين والتحقق من كل ملف
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.ar.md): ضبط التعريض وتوازن اللون الأبيض دفعة واحدة في Lightroom Classic، بالتعلّم من تعديلاتك
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.ar.md): العثور على صور RAW التي لم تصدّرها ونقلها إلى مجلد منفصل
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.ar.md): تصغير صور JPG المسلَّمة إلى نحو الثلث، مع إمكانية التراجع
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.ar.md): نسخ الصور من هاتف Android إلى الحاسوب عبر USB مع التحقق منها
- [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv/blob/main/README.ar.md): تحرير الذاكرة على تلفاز LG webOS يعمل بصلاحيات الروت
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.ar.md): تحويل الإذاعات الأجنبية إلى نص على حاسوبك، مع خادم MCP لـ Claude
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.ar.md): حفظ سجل صفحات ومقالات WordPress في Git

## المساهمة

افتح [issue](../../issues) واذكر طراز الهاتف وإصدار Android وColorOS أو One UI، وما نجح وما فشل. لا تنشر ملف `saved-….json`، فاسمه يحتوي على الرقم التسلسلي للهاتف.

لديك سؤال أو فكرة؟ اكتب في [Discussions](../../discussions).

## الترخيص

[PolyForm Noncommercial 1.0.0](LICENSE). مجاني للاستخدام غير التجاري. للاستخدام التجاري، اسأل أولًا عبر [issue](../../issues). مشروع مستقل لا علاقة له بـ OPPO أو Samsung أو Google أو AdGuard. لا يتضمن المشروع ADB، بل يُنزَّل من Google بموجب ترخيصه الخاص. الاستخدام على مسؤوليتك.

صورتا اللافتة ([الصورة الرئيسية](https://pixabay.com/photos/smartphone-phone-typing-key-in-431231/) و[يد بإبهام مرفوع](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)) من Pixabay، وتبقيان خاضعتين لـ[رخصة محتوى Pixabay](https://pixabay.com/service/license-summary/).

</div>
