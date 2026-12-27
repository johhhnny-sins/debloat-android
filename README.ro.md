# Debloat Android

![Debloat Android: aplicațiile inutile și reclamele oprite, apelurile, mesajele și banca pornite](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · **Română**

Oprește aplicațiile inutile, reclamele și o parte din telemetrie. **Nu șterge nimic** și nu cere root. Tot ce schimbă scriptul se poate anula.

**Telefoane folosite:**

- **OPPO Reno 13** (Android 16, ColorOS 16)
- **Samsung Galaxy S22 Ultra** (Android 16, One UI)

**[Descarcă pachetul (ZIP)](../../archive/refs/heads/main.zip)**

<a href="https://ko-fi.com/johhhnnysins"><img src="https://img.shields.io/badge/F%C4%83--mi_cinste_cu_o_cafea-FF5E5B?style=for-the-badge&logo=ko-fi&logoColor=white" alt="Fă-mi cinste cu o cafea pe Ko-fi" width="420"></a>

**Cât e testat:** aceleași comenzi au fost aplicate pe un OPPO Reno 13 (Android 16, ColorOS 16). Scriptul a fost rulat cap-coadă, cu anulare, pe un telefon simulat. Pe un Samsung Galaxy S22 Ultra (Android 16), scriptul a oprit 18 aplicații și telefonul n-a refuzat niciuna; acolo nu au fost rulate setările și anularea. Pornește și pe alte modele Galaxy S, OPPO, realme și OnePlus, dar acolo nu a fost testat. Pe alte telefoane Android îți dă un avertisment și propune doar aplicațiile pe care le găsește. Întrebările scriptului sunt în engleză; răspunzi cu `y` sau `d` (da) și `n` (nu).

## Ce îți trebuie

- PC cu Windows 10 sau 11 și internet
- cablu USB care transferă date, nu doar încarcă
- o copie a pozelor importante, ca înainte de orice umblat la telefon

Programul `adb` se descarcă singur de la Google la prima pornire, în folderul pachetului.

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

## Contribuie

Ai alt model? Deschide un [issue](../../issues) cu:

- modelul, versiunea de Android și de ColorOS sau One UI
- ce aplicații au mers oprite și ce a refuzat telefonul
- ce s-a stricat, dacă s-a stricat ceva

Pentru o aplicație nouă, trimite un pull request cu o linie în `apps.txt`, în forma `ask|nume.pachet|Ce este`. Spune pe ce model ai testat-o. Nu publica fișierul `saved-….json`: numele lui conține seria telefonului.

## Licență

[PolyForm Noncommercial 1.0.0](LICENSE). Gratuit pentru folosire necomercială. Pentru folosire comercială, anunță întâi printr-un [issue](../../issues). Proiect independent, fără legătură cu OPPO, Samsung, Google sau AdGuard. `adb` nu e inclus: se descarcă de la Google, sub licența lui.

Folosești pachetul pe răspunderea ta. Citește fiecare întrebare înainte să răspunzi.
