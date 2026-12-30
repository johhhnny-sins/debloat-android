# Debloat Android: ADB से फ़ालतू ऐप बंद करें, बिना रूट, वापस बदलने योग्य

![फ़ोन पकड़े हुए दो हाथ: विज्ञापन और ट्रैकर बंद, कॉल चालू](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · **हिन्दी** · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

Windows PC से अपने Android फ़ोन के पहले से इंस्टॉल ऐप, लॉक स्क्रीन के विज्ञापन, ट्रैकर और कुछ टेलीमेट्री बंद करें। यह ADB का उपयोग करता है, **रूट की ज़रूरत नहीं**, **कुछ भी डिलीट नहीं करता** और एक क्लिक से सब वापस हो जाता है।

**इस्तेमाल किए गए फ़ोन:**

- **OPPO Reno 13** (Android 16, ColorOS 16)
- **Samsung Galaxy S22 Ultra** (Android 16, One UI)

**[ZIP डाउनलोड करें](../../archive/refs/heads/main.zip)**

<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="टिप देकर सहयोग करें" width="266"></a>

**यही क्यों**

- **PC पर कुछ सेट नहीं करना**: ADB ख़ुद Google से डाउनलोड करता है
- **ऐप का डेटा बना रहता है**: ऐप बंद किए जाते हैं, मिटाए नहीं
- **डबल-क्लिक से प्रीव्यू और undo**: undo में DNS, एनिमेशन और लॉक स्क्रीन जैसी सेटिंग भी शामिल हैं

![डेमो: Debloat Android](images/demo.gif)

## क्या जाँचा गया है

| फ़ोन | स्थिति |
|---|---|
| OPPO Reno 13 | यही बदलाव ADB से हाथ से किए गए। स्क्रिप्ट इस पर केवल सिमुलेशन मोड में चलाई गई। |
| Samsung Galaxy S22 Ultra (SM-S908B) | स्क्रिप्ट ने 18 ऐप बंद किए और फ़ोन ने किसी को मना नहीं किया। सेटिंग और वापसी (Undo) इस पर नहीं जाँची गईं। |
| सिम्युलेटेड फ़ोन | पूरी प्रक्रिया और पूरी वापसी |
| दूसरे Samsung Galaxy S, OPPO, realme, OnePlus, Xiaomi, Pixel आदि | जाँच नहीं हुई। स्क्रिप्ट केवल वही ऐप दिखाती है जो फ़ोन पर मिलते हैं। |

स्क्रिप्ट के सवाल अंग्रेज़ी में हैं: `y` (हाँ) या `n` (नहीं) लिखें।

## ज़रूरी चीज़ें और डिपेंडेंसी

| क्या | ज़रूरी? | कहाँ से मिलेगा |
|---|---|---|
| Windows 10 या 11 | हाँ |  |
| Windows PowerShell 5.1 | हाँ | Windows में पहले से मौजूद |
| Android फ़ोन, जिसमें USB डीबगिंग चालू हो | हाँ | नीचे चरण 1 देखें |
| डेटा वाली USB केबल | हाँ | सिर्फ़ चार्ज करने वाली केबल से काम नहीं चलेगा |
| ADB (Android SDK Platform-Tools) | हाँ | पहली बार चलाने पर Google से अपने-आप `platform-tools` फ़ोल्डर में डाउनलोड होता है |
| इंटरनेट | सिर्फ़ पहली बार | ADB डाउनलोड करने के लिए |
| [scrcpy](https://github.com/Genymobile/scrcpy), [LocalSend](https://localsend.org) | वैकल्पिक | `PC-Extras.bat` चलाएँ |

Python, Node.js या Java की ज़रूरत नहीं है, और फ़ोन को रूट भी नहीं करना पड़ता। शुरू करने से पहले अपनी ज़रूरी फ़ोटो का बैकअप ले लें। macOS या Linux पर नीचे दिए गए ADB कमांड हाथ से चलाएँ।

## 1. फ़ोन तैयार करें

1. सेटिंग → डिवाइस के बारे में → वर्शन → **बिल्ड नंबर (Build number)** पर 7 बार टैप करें। Samsung: सेटिंग → फ़ोन के बारे में → सॉफ़्टवेयर जानकारी।
2. सेटिंग → सिस्टम और अपडेट → **डेवलपर विकल्प (Developer options)** → **USB डीबगिंग (USB debugging)** चालू करें। Samsung में यह सेटिंग के सबसे नीचे है। अगर USB डीबगिंग धूसर दिखे, तो सुरक्षा और गोपनीयता में Auto Blocker बंद करें और काम के बाद फिर चालू करें।
3. फ़ोन जोड़ें, अनलॉक करें और **अनुमति दें (Allow)** पर टैप करें।

मेन्यू के नाम मॉडल के अनुसार अलग हो सकते हैं।

## 2. स्क्रिप्ट चलाएँ

1. पूरी ZIP निकालें (extract)। इसे आर्काइव के अंदर से न चलाएँ।
2. **Simulate.bat** खोलें और देखें कि क्या बंद हो सकता है। इससे कुछ नहीं बदलता।
3. **Start.bat** खोलें और `y` या `n` लिखें। जो ऐप आप इस्तेमाल करते हैं, उनके लिए `n` लिखें।
4. फ़ोन रीस्टार्ट करें। कॉल, इंटरनेट और बैंक ऐप जाँचें।
5. **USB डीबगिंग** बंद करें।

अगर Windows चेतावनी दे, तो पहले `debloat.ps1` को Notepad में पढ़ सकते हैं। फिर More info → Run anyway चुनें।

![Simulate.bat](images/simulation.png)

## यह क्या करता है

| चरण | बदलाव |
|---|---|
| सुझाए गए ऐप, एक ही सवाल | लॉक स्क्रीन मैगज़ीन, OPPO और Samsung के आँकड़े और डायग्नोस्टिक, Facebook और Amazon की छिपी सेवाएँ, OPPO Store, कराओके |
| वैकल्पिक ऐप, हर एक के लिए सवाल | OPPO: ब्राउज़र, खोज, संगीत, किड्स स्पेस। Samsung: Bixby, AR Emoji, Samsung Free, Gaming Hub, Customization Service। साथ में Link to Windows, OneDrive, Google Meet, Files by Google, CapCut और अन्य |
| AdGuard प्राइवेट DNS | कई विज्ञापन और ट्रैकर रोकता है, पर YouTube या Facebook के विज्ञापन नहीं |
| ऐनिमेशन | दोगुने तेज़ |
| लॉक स्क्रीन | अनलॉक करने तक नोटिफ़िकेशन की सामग्री छिपाता है |
| बायाँ पेज (OPPO, realme, OnePlus) | होम स्क्रीन के बाईं ओर का पेज हटाता है |

पूरी सूची [`apps.txt`](apps.txt) में है। किसी ऐप को छोड़ने के लिए उसकी लाइन हटा दें।

## वापस बदलें

फ़ोन जोड़ें और **Undo.bat** खोलें। स्क्रिप्ट से बंद हुए ऐप फिर चालू हो जाते हैं और सेटिंग पहले जैसी हो जाती हैं।

`saved-….json` फ़ाइल संभालकर रखें: इसमें आपके फ़ोन पर हुए बदलाव दर्ज हैं।

## कमांड लाइन

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Apps recommended,com.heytap.browser -Settings dns,animations
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Undo
```

- `-Apps`: `recommended`, `apps.txt` के पैकेज नाम, या दोनों
- `-Settings`: `dns`, `animations`, `lockscreen`, `leftpage`

`-Apps` या `-Settings` के साथ स्क्रिप्ट कोई सवाल नहीं पूछती और सिर्फ़ वही बदलती है जो आपने लिखा है।

## Claude Code, Codex या किसी और AI CLI के साथ इस्तेमाल

[`AGENTS.md`](AGENTS.md) (अंग्रेज़ी में) AI एजेंट को बताती है कि स्क्रिप्ट सुरक्षित तरीके से कैसे चलानी है। Codex इसे अपने-आप पढ़ता है और Claude Code इसे `CLAUDE.md` के ज़रिए पढ़ता है। किसी और टूल में पहले उससे `AGENTS.md` पढ़ने को कहें।

```
git clone https://github.com/johhhnny-sins/debloat-android
cd debloat-android
```

उसी फ़ोल्डर में अपना टूल शुरू करें और यह पेस्ट करें:

> AGENTS.md पढ़ो। मेरा Android फ़ोन USB से जुड़ा है। पहले सिमुलेशन चलाओ, बताओ कि हर ऐप क्या करता है, और कुछ भी बदलने से पहले मुझसे पूछो।

## दूसरे टूल से तुलना

| टूल | Windows के लिए डाउनलोड | कहाँ चलता है |
|---|---|---|
| **Debloat Android** | **1.2 MB** | PC, ADB से |
| [UAD-ng 1.3.1](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) | 20 MB | PC, ADB से |
| [Canta 4.3.1](https://github.com/samolego/Canta) | 5.9 MB (APK) | फ़ोन, Shizuku के साथ, या PC पर Chromium ब्राउज़र |

30 दिसंबर 2026 को जाँचा गया। पहले दोनों को Google का ADB अलग से चाहिए; यह टूल उसे अपने-आप डाउनलोड कर लेता है। UAD-ng और Canta ज़्यादा ऐप और ब्रांड कवर करते हैं।

इस टूल की सूची में 47 ऐप हैं; UAD-ng में 5,400 से ज़्यादा।

## समस्याएँ

- **"found: 0":** दूसरी केबल या USB पोर्ट आज़माएँ, फ़ोन अनलॉक करें, USB मोड को फ़ाइल ट्रांसफ़र पर रखें और USB डीबगिंग जाँचें।
- **होटल या ऑफ़िस का Wi-Fi नहीं चल रहा:** कनेक्शन सेटिंग में प्राइवेट DNS को ऑटोमैटिक करें।
- **"refused by the phone":** सिस्टम उस ऐप की रक्षा करता है। स्क्रिप्ट बाकी ऐप के साथ आगे बढ़ती है।
- **सिस्टम अपडेट के बाद ऐप लौट आए:** `Start.bat` फिर चलाएँ।

## हाथ से ADB कमांड

Windows, macOS और Linux पर, जहाँ `adb` इंस्टॉल हो:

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

`disable-user` ऐप को बंद करता है और `enable` उसे फिर चालू करता है। सेटिंग बदलने से पहले उसका पुराना मान (`settings get`) लिख लें।

## और मुफ़्त टूल

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.hi.md): SD कार्ड को दो ड्राइव पर कॉपी करता है और हर फ़ाइल जाँचता है
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.hi.md): Lightroom Classic में एक साथ कई फ़ोटो का एक्सपोज़र और व्हाइट बैलेंस, आपकी अपनी एडिटिंग से सीखकर
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.hi.md): वे RAW फ़ोटो ढूँढता है जिन्हें आपने कभी एक्सपोर्ट नहीं किया और उन्हें अलग रखता है
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.hi.md): डिलीवर की गई JPG फ़ोटो को लगभग एक तिहाई आकार का बनाता है, वापस लाने की सुविधा के साथ
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.hi.md): Android फ़ोन की फ़ोटो USB से PC पर कॉपी करता है और जाँचता है
- [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv/blob/main/README.hi.md): रूट किए हुए LG webOS टीवी की मेमोरी खाली करता है
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.hi.md): विदेशी रेडियो को आपके PC पर टेक्स्ट में बदलता है, Claude के लिए MCP सर्वर के साथ
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.hi.md): WordPress के पेज और पोस्ट का इतिहास Git में रखता है

## योगदान

[issue](../../issues) खोलें और फ़ोन का मॉडल, Android और ColorOS या One UI का वर्शन, क्या चला और क्या नहीं चला, यह लिखें। अपनी `saved-….json` फ़ाइल सार्वजनिक न करें: उसके नाम में फ़ोन का सीरियल नंबर होता है।

कोई सवाल या सुझाव है? [Discussions](../../discussions) में लिखें।

## लाइसेंस

[PolyForm Noncommercial 1.0.0](LICENSE)। गैर-व्यावसायिक उपयोग के लिए मुफ़्त। व्यावसायिक उपयोग के लिए पहले [issue](../../issues) में पूछें।  स्वतंत्र प्रोजेक्ट, OPPO, Samsung, Google या AdGuard से कोई संबंध नहीं। ADB शामिल नहीं है; यह Google से उसके अपने लाइसेंस के तहत डाउनलोड होता है। अपने जोखिम पर उपयोग करें।

बैनर की दोनों फ़ोटो ([मुख्य फ़ोटो](https://pixabay.com/photos/smartphone-phone-typing-key-in-431231/), [अंगूठा दिखाता हाथ](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)) Pixabay से ली गई हैं और उन पर [Pixabay का कंटेंट लाइसेंस](https://pixabay.com/service/license-summary/) लागू रहता है।
