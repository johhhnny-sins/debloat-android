<div dir="rtl">

# Debloat Android: إيقاف التطبيقات غير المرغوبة عبر ADB، بدون روت وقابل للتراجع

![Debloat Android](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · **العربية** · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

أوقف من حاسوب Windows التطبيقات المثبتة مسبقًا على هاتف Android، وإعلانات شاشة القفل، وأدوات التتبع، وجزءًا من بيانات القياس. تستخدم الأداة ADB، **ولا تحتاج إلى روت**، **ولا تحذف شيئًا**، ويمكن التراجع بنقرة واحدة.

**الهواتف المستخدمة:**

- **OPPO Reno 13** (Android 16, ColorOS 16)
- **Samsung Galaxy S22 Ultra** (Android 16, One UI)

**[تنزيل ملف ZIP](../../archive/refs/heads/main.zip)**

<a href="https://ko-fi.com/johhhnnysins"><img src="https://img.shields.io/badge/Buy_me_a_coffee-FF5E5B?style=for-the-badge&logo=ko-fi&logoColor=white" alt="Buy me a coffee on Ko-fi" width="340"></a>

## ما الذي تم اختباره

| الهاتف | الحالة |
|---|---|
| OPPO Reno 13 | طُبّقت التغييرات نفسها يدويًا عبر ADB. أما السكربت فشُغّل عليه في وضع المحاكاة فقط. |
| Samsung Galaxy S22 Ultra (SM-S908B) | أوقف السكربت 18 تطبيقًا ولم يرفض الهاتف أيًّا منها. لم تُختبر عليه الإعدادات ولا التراجع. |
| هاتف محاكى | تشغيل كامل وتراجع كامل |
| هواتف Samsung Galaxy S الأخرى وOPPO وrealme وOnePlus وXiaomi وPixel وغيرها | لم تُختبر. يعرض السكربت فقط التطبيقات التي يجدها على الهاتف. |

أسئلة السكربت بالإنجليزية: أجب بـ `y` (نعم) أو `n` (لا).

## ما تحتاج إليه

- حاسوب بنظام Windows 10 أو 11 واتصال بالإنترنت
- كابل USB لنقل البيانات، وليس للشحن فقط
- نسخة احتياطية من صورك المهمة

يُنزَّل `adb` تلقائيًا من Google عند أول تشغيل.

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

## المساهمة

افتح [issue](../../issues) واذكر طراز الهاتف وإصدار Android وColorOS أو One UI، وما نجح وما فشل. لا تنشر ملف `saved-….json`، فاسمه يحتوي على الرقم التسلسلي للهاتف.

## الترخيص

[PolyForm Noncommercial 1.0.0](LICENSE). مجاني للاستخدام غير التجاري. للاستخدام التجاري، اسأل أولًا عبر [issue](../../issues). مشروع مستقل لا علاقة له بـ OPPO أو Samsung أو Google أو AdGuard. لا يتضمن المشروع ADB، بل يُنزَّل من Google بموجب ترخيصه الخاص. الاستخدام على مسؤوليتك.

</div>
