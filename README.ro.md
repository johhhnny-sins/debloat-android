# Debloat Android: scoate aplicațiile inutile cu ADB, fără root, reversibil

![Două mâini țin un telefon: reclamele și urmărirea oprite, apelurile pornite](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · **Română**

Oprește de pe un PC cu Windows aplicațiile preinstalate, reclamele de pe ecranul blocat, urmărirea și o parte din telemetria telefonului tău Android. Folosește ADB, **nu cere root**, **nu șterge nimic** și se anulează cu un clic.

**Telefoane folosite:**

- **OPPO Reno 13** (Android 16, ColorOS 16)
- **Samsung Galaxy S22 Ultra** (Android 16, One UI)

**[Descarcă pachetul (ZIP)](../../archive/refs/heads/main.zip)**

<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Las%C4%83_un_bac%C8%99i%C8%99-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Lasă un bacșiș" width="327"></a>

**De ce asta**

- **Nimic de configurat pe PC**: descarcă singur ADB, de la Google
- **Datele aplicațiilor rămân**: aplicațiile sunt dezactivate, nu șterse
- **Simulare și anulare cu dublu clic**: anularea cuprinde și setări ca DNS, animații și ecranul de blocare

![Demo: Debloat Android](images/demo.gif)

## Ce s-a testat

| Telefon | Stare |
|---|---|
| OPPO Reno 13, Android 16, ColorOS 16 | Aceleași schimbări au fost făcute manual, prin ADB. Scriptul a rulat pe el doar în modul de simulare. |
| Samsung Galaxy S22 Ultra (SM-S908B), Android 16 | Scriptul a oprit 18 aplicații și telefonul nu a refuzat niciuna. Setările și anularea nu au fost rulate pe el. |
| Telefon simulat | Rulare completă și anulare completă |
| Alte modele Samsung Galaxy S, OPPO, realme, OnePlus, Xiaomi, Pixel etc. | Netestat. Scriptul propune doar aplicațiile pe care le găsește pe telefon. |

Întrebările scriptului sunt în engleză: răspunzi cu `y` sau `d` (da) și `n` (nu).

## Cerințe și dependențe

| Ce | Obligatoriu? | De unde îl iei |
|---|---|---|
| Windows 10 sau 11 | Da |  |
| Windows PowerShell 5.1 | Da | Vine cu Windows |
| Telefon Android cu Depanarea USB pornită | Da | Vezi pasul 1 |
| Cablu USB de date | Da | Unul care doar încarcă nu merge |
| ADB (Android SDK Platform-Tools) | Da | Se descarcă singur de la Google, în folderul `platform-tools`, la prima pornire |
| Internet | Doar la prima pornire | Pentru descărcarea ADB |
| [scrcpy](https://github.com/Genymobile/scrcpy), [LocalSend](https://localsend.org) | Opțional | Cu `PC-Extras.bat` |

Nu instalezi Python, Node.js sau Java și nu ai nevoie de root. Înainte să începi, fă o copie a pozelor importante. Pe macOS sau Linux, folosește comenzile din „Procedura manuală”.

## 1. Pregătește telefonul

1. Setări → Despre dispozitiv → Versiune → apasă de 7 ori pe **Numărul versiunii**. Pe Samsung: Setări → Despre telefon → Informații software.
2. Setări → Sistem și actualizări → **Opțiuni pentru dezvoltatori** → pornește **Depanare USB**. Pe Samsung, opțiunile sunt la finalul Setărilor. Dacă Depanare USB e gri, oprește Auto Blocker din Securitate și confidențialitate, apoi repornește-l la final.
3. Leagă telefonul la PC, deblochează-l și apasă **Permite** la întrebarea despre depanare.

Numele din meniu pot diferi puțin de la un model la altul.

## 2. Pornește

1. Dezarhivează tot pachetul într-un folder. Nu-l porni din arhivă.
2. Opțional: dublu clic pe **Simulate.bat**. Arată ce s-ar opri, fără să schimbe nimic.
3. Dublu clic pe **Start.bat** și răspunde cu `y` (da) sau `n` (nu).
4. Repornește telefonul. Verifică apelurile, internetul și aplicația băncii.
5. Oprește **Depanare USB**.

Dacă Windows avertizează că fișierul vine de pe internet, poți citi întâi `debloat.ps1` cu Notepad. Apoi: Mai multe informații → Executare oricum.

## Ce face

| Pas | Ce se schimbă |
|---|---|
| Grup, o singură întrebare | revista de pe ecranul blocat, statistici și diagnostic OPPO și Samsung, serviciile Facebook și Amazon ascunse, magazinul OPPO, karaoke |
| Întrebare la fiecare | OPPO: browser, căutare, muzică, spațiul pentru copii. Samsung: Bixby, AR Emoji, Samsung Free, Gaming Hub, Customization Service. Plus Link to Windows, OneDrive, Google Meet, Files by Google, CapCut și altele |
| DNS privat AdGuard | blochează multe reclame și urmăriri din aplicații, nu și pe cele din YouTube sau Facebook |
| Animații | de două ori mai rapide |
| Ecran blocat | ascunde conținutul notificărilor până deblochezi |
| Pagina din stânga (OPPO, realme, OnePlus) | dispare de pe ecranul principal |

Lista completă e în `apps.txt`. Ca să sari peste o aplicație, șterge linia ei.

**Răspunde `n`** la aplicațiile pe care le folosești. Browserul OPPO se oprește doar dacă ai alt browser.

Exemplu de afișare la `Simulate.bat`, scurtat, de pe un telefon OPPO simulat:

![Simulate.bat cu lista aplicațiilor care pot fi oprite](images/simulation.png)

## Anulare

Leagă telefonul și pornește **Undo.bat**. Aplicațiile oprite de script pornesc la loc, iar setările revin la valorile dinainte.

Nu șterge fișierul `saved-….json`: acolo e ținut minte ce s-a schimbat pe telefonul tău. Fiecare își folosește propria copie a pachetului.

## Linie de comandă

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Apps recommended,com.heytap.browser -Settings dns,animations
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Undo
```

- `-Apps`: `recommended`, nume de pachete din `apps.txt` sau ambele
- `-Settings`: `dns`, `animations`, `lockscreen`, `leftpage`

Cu `-Apps` sau `-Settings`, scriptul nu întreabă nimic și schimbă doar ce ai scris.

## Cu Claude Code, Codex sau alt AI din terminal

[`AGENTS.md`](AGENTS.md) (în engleză) îi explică agentului cum rulează scriptul în siguranță. Codex îl citește singur, iar Claude Code îl încarcă prin `CLAUDE.md`. În orice alt program, cere-i întâi să citească `AGENTS.md`.

```
git clone https://github.com/johhhnny-sins/debloat-android
cd debloat-android
```

Pornește programul în folderul acela, apoi lipește:

> Citește AGENTS.md. Telefonul meu Android e legat prin USB. Rulează simularea, explică-mi ce face fiecare aplicație și întreabă-mă înainte să schimbi ceva.

## Față de alte programe

| Unealtă | Descărcare pentru Windows | Rulează pe |
|---|---|---|
| **Debloat Android** | **1,2 MB** | PC, prin ADB |
| [UAD-ng 1.3.1](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) | 20 MB | PC, prin ADB |
| [Canta 4.3.1](https://github.com/samolego/Canta) | 5,9 MB (APK) | Telefon, cu Shizuku, sau un browser Chromium pe PC |

Verificat pe 30 decembrie 2026. Primele două au nevoie separat de ADB, de la Google; unealta aceasta îl descarcă singură. UAD-ng și Canta acoperă mai multe aplicații și mărci.

Unealta aceasta are 47 de aplicații în listă; UAD-ng are peste 5.400.

## Probleme

- **„found: 0”:** alt cablu sau alt port USB, telefonul deblocat, modul USB „Transfer fișiere”. Verifică și „Depanare USB”.
- **Nu merge internetul pe un Wi-Fi (hotel, firmă):** Setări → Conexiuni → DNS privat → Automat.
- **„refused by the phone”:** sistemul telefonului protejează aplicația. Restul merge mai departe.
- **Au reapărut aplicații după o actualizare de sistem:** pornește din nou `Start.bat`.

## Procedura manuală, fără script

Aceleași comenzi, scrise de tine într-un terminal cu `adb`:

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

`disable-user` oprește aplicația, `enable` o pornește la loc. Notează valoarea veche a unei setări (`settings get`) înainte s-o schimbi. Celelalte setări sunt la finalul fișierului `debloat.ps1`.

## De făcut manual

Scriptul nu umblă la permisiuni (pe OPPO, ColorOS le blochează prin adb). În Setări → Aplicații:

- **TikTok, Facebook, Messenger, Instagram:** scoate locația și contactele, dacă nu ai nevoie de ele acolo.
- **Chrome:** oprește „Instalare aplicații necunoscute”.
- **App Market (OPPO):** nu se poate opri; oprește-i notificările.

## Opțional, pe PC

**PC-Extras.bat** instalează cu `winget`:

- **scrcpy:** vezi și controlezi telefonul de pe PC, cu Depanarea USB pornită
- **LocalSend:** trimiți fișiere prin Wi-Fi; pe telefon îl iei din Play Store

## Alte unelte gratuite

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.ro.md): Copiază cardurile SD pe două discuri și verifică fiecare fișier
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.ro.md): Expunere și temperatură de culoare în serie în Lightroom Classic, învățate din editările tale
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.ro.md): Găsește pozele RAW pe care nu le-ai exportat și le mută separat
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.ro.md): Face pozele JPG livrate de vreo trei ori mai mici, cu anulare
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.ro.md): Copiază pozele de pe un telefon Android pe PC prin USB, cu verificare
- [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv/blob/main/README.ro.md): Eliberează memorie pe un televizor LG webOS cu root
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.ro.md): Transformă radioul străin în text pe PC-ul tău, cu server MCP pentru Claude
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.ro.md): Păstrează în Git istoricul paginilor și articolelor WordPress

## Contribuie

Ai alt model? Deschide un [issue](../../issues) cu:

- modelul, versiunea de Android și de ColorOS sau One UI
- ce aplicații au mers oprite și ce a refuzat telefonul
- ce s-a stricat, dacă s-a stricat ceva

Pentru o aplicație nouă, trimite un pull request cu o linie în `apps.txt`, în forma `ask|nume.pachet|Ce este`. Spune pe ce model ai testat-o. Nu publica fișierul `saved-….json`: numele lui conține seria telefonului.

Ai o întrebare sau o idee? Scrie în [Discussions](../../discussions).

## Licență

[PolyForm Noncommercial 1.0.0](LICENSE). Gratuit pentru folosire necomercială. Pentru folosire comercială, anunță întâi printr-un [issue](../../issues). Proiect independent, fără legătură cu OPPO, Samsung, Google sau AdGuard. `adb` nu e inclus: se descarcă de la Google, sub licența lui.

Folosești pachetul pe răspunderea ta. Citește fiecare întrebare înainte să răspunzi.

Bannerul folosește două poze de pe Pixabay ([poza principală](https://pixabay.com/photos/smartphone-phone-typing-key-in-431231/), [mâna cu degetul mare ridicat](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)), care rămân sub [licența Pixabay](https://pixabay.com/service/license-summary/).
