# Debloat Android : supprimer les bloatwares avec ADB, sans root et réversible

![Deux mains tiennent un téléphone : publicités et traqueurs désactivés, appels activés](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · **Français** · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

Désactivez depuis un PC Windows les applications préinstallées, les publicités de l'écran de verrouillage, les traqueurs et une partie de la télémétrie de votre téléphone Android. L'outil utilise ADB, **ne demande pas de root**, **ne supprime rien** et s'annule en un clic.

**Téléphones utilisés :**

- **OPPO Reno 13** (Android 16, ColorOS 16)
- **Samsung Galaxy S22 Ultra** (Android 16, One UI)

**[Télécharger le ZIP](../../archive/refs/heads/main.zip)**

<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Laisser un pourboire" width="266"></a>

**Pourquoi celui-ci**

- **Rien à configurer sur le PC** : il télécharge ADB de Google tout seul
- **Les données des applis restent** : elles sont désactivées, pas supprimées
- **Aperçu et annulation d’un double-clic** : l’annulation couvre aussi le DNS, les animations et l’écran de verrouillage

![Démonstration: Debloat Android](images/demo.gif)

## Ce qui a été testé

| Téléphone | État |
|---|---|
| OPPO Reno 13 | Les mêmes changements ont été appliqués à la main via ADB. Le script n'y a été lancé qu'en mode simulation. |
| Samsung Galaxy S22 Ultra (SM-S908B) | Le script a désactivé 18 applications et le téléphone n'en a refusé aucune. Les réglages et l'annulation n'y ont pas été testés. |
| Téléphone simulé | Exécution complète et annulation complète |
| Autres Samsung Galaxy S, OPPO, realme, OnePlus, Xiaomi, Pixel, etc. | Non testés. Le script ne propose que les applications trouvées sur le téléphone. |

Les questions du script sont en anglais : répondez `y` (oui) ou `n` (non).

## Prérequis et dépendances

| Élément | Obligatoire ? | Où le trouver |
|---|---|---|
| Windows 10 ou 11 | Oui |  |
| Windows PowerShell 5.1 | Oui | Fourni avec Windows |
| Téléphone Android avec le débogage USB activé | Oui | Voir l'étape 1 |
| Câble USB de données | Oui | Un câble de charge seule ne convient pas |
| ADB (Android SDK Platform-Tools) | Oui | Téléchargé depuis Google dans le dossier `platform-tools` au premier lancement |
| Connexion Internet | Au premier lancement | Pour télécharger ADB |
| [scrcpy](https://github.com/Genymobile/scrcpy), [LocalSend](https://localsend.org) | Facultatif | Avec `PC-Extras.bat` |

Inutile d'installer Python, Node.js ou Java, ni de rooter le téléphone. Avant de commencer, sauvegardez vos photos importantes. Sous macOS ou Linux, utilisez les commandes ADB manuelles plus bas.

## 1. Préparer le téléphone

1. Paramètres → À propos de l'appareil → Version → touchez 7 fois **Numéro de build**. Sur Samsung : Paramètres → À propos du téléphone → Informations sur le logiciel.
2. Paramètres → Système et mises à jour → **Options pour les développeurs** → activez **Débogage USB**. Sur Samsung, ces options sont en bas des Paramètres. Si le débogage USB est grisé, désactivez Auto Blocker dans Sécurité et confidentialité, puis réactivez-le à la fin.
3. Branchez le téléphone, déverrouillez-le et touchez **Autoriser**.

Les noms des menus peuvent varier selon le modèle.

## 2. Lancer le script

1. Extrayez tout le ZIP. Ne le lancez pas depuis l'archive.
2. Ouvrez **Simulate.bat** pour voir ce qui pourrait être désactivé. Rien n'est modifié.
3. Ouvrez **Start.bat** et répondez `y` ou `n`. Répondez `n` pour les applications que vous utilisez.
4. Redémarrez le téléphone. Vérifiez les appels, internet et votre application bancaire.
5. Désactivez le **Débogage USB**.

Si Windows affiche un avertissement, vous pouvez d'abord lire `debloat.ps1` dans le Bloc-notes. Ensuite : Informations complémentaires → Exécuter quand même.

![Simulate.bat](images/simulation.png)

## Ce que fait le script

| Étape | Changement |
|---|---|
| Applications recommandées, une seule question | Magazine de l'écran de verrouillage, statistiques et diagnostics OPPO et Samsung, services cachés de Facebook et Amazon, OPPO Store, karaoké |
| Applications facultatives, une question chacune | OPPO : navigateur, recherche, musique, espace enfants. Samsung : Bixby, AR Emoji, Samsung Free, Gaming Hub, Customization Service. Aussi Link to Windows, OneDrive, Google Meet, Files by Google, CapCut et d'autres |
| DNS privé AdGuard | Bloque beaucoup de publicités et de traqueurs, mais pas les publicités de YouTube ou Facebook |
| Animations | Deux fois plus rapides |
| Écran de verrouillage | Masque le contenu des notifications jusqu'au déverrouillage |
| Page de gauche (OPPO, realme, OnePlus) | Retire la page à gauche de l'écran d'accueil |

La liste complète est dans [`apps.txt`](apps.txt). Supprimez une ligne pour ignorer cette application.

## Annuler

Branchez le téléphone et ouvrez **Undo.bat**. Les applications désactivées par le script sont réactivées et les réglages reprennent leurs valeurs précédentes.

Gardez le fichier `saved-….json` : il contient ce qui a été modifié sur votre téléphone.

## Ligne de commande

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Apps recommended,com.heytap.browser -Settings dns,animations
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Undo
```

- `-Apps`: `recommended`, des noms de paquets de `apps.txt`, ou les deux
- `-Settings`: `dns`, `animations`, `lockscreen`, `leftpage`

Avec `-Apps` ou `-Settings`, le script ne pose aucune question et ne modifie que ce que vous indiquez.

## Avec Claude Code, Codex ou une autre IA en ligne de commande

[`AGENTS.md`](AGENTS.md) (en anglais) explique à l'agent comment lancer le script sans risque. Codex le lit automatiquement et Claude Code le charge par `CLAUDE.md`. Avec un autre outil, demandez-lui d'abord de lire `AGENTS.md`.

```
git clone https://github.com/johhhnny-sins/debloat-android
cd debloat-android
```

Lancez votre outil dans ce dossier, puis collez :

> Lis AGENTS.md. Mon téléphone Android est branché en USB. Lance la simulation, explique-moi à quoi sert chaque application et demande-moi mon accord avant de modifier quoi que ce soit.

## Comparaison avec d’autres outils

| Outil | Téléchargement pour Windows | S’utilise sur |
|---|---|---|
| **Debloat Android** | **1,2 MB** | PC, via ADB |
| [UAD-ng 1.3.1](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) | 20 MB | PC, via ADB |
| [Canta 4.3.1](https://github.com/samolego/Canta) | 5,9 MB (APK) | Téléphone, avec Shizuku, ou navigateur Chromium sur PC |

Vérifié le 30 décembre 2026. Les deux premiers ont besoin d’ADB de Google, à part ; cet outil le télécharge pour vous. UAD-ng et Canta couvrent plus d’applications et de marques.

Cet outil a 47 applis dans sa liste ; UAD-ng en a plus de 5 400.

## Problèmes

- **« found: 0 » :** essayez un autre câble ou port USB, déverrouillez le téléphone, choisissez le mode USB transfert de fichiers et vérifiez le débogage USB.
- **Un Wi-Fi d'hôtel ou de bureau ne marche plus :** remettez le DNS privé sur Automatique dans les paramètres de connexion.
- **« refused by the phone » :** le système protège cette application. Le script continue avec les autres.
- **Des applications sont revenues après une mise à jour :** relancez `Start.bat`.

## Commandes ADB manuelles

Sous Windows, macOS ou Linux, avec `adb` installé :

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

`disable-user` désactive une application et `enable` la réactive. Notez l'ancienne valeur d'un réglage (`settings get`) avant de le modifier.

## D’autres outils gratuits

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.fr.md): Copie les cartes SD sur deux disques et vérifie chaque fichier
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.fr.md): Exposition et balance des blancs par lot dans Lightroom Classic, apprises de vos propres retouches
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.fr.md): Trouve les photos RAW jamais exportées et les met de côté
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.fr.md): Réduit les photos JPG livrées à environ un tiers, avec annulation
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.fr.md): Copie les photos d’un téléphone Android vers un PC en USB, avec vérification
- [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv/blob/main/README.fr.md): Libère de la mémoire sur un téléviseur LG webOS rooté
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.fr.md): Transforme la radio étrangère en texte sur votre PC, avec un serveur MCP pour Claude
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.fr.md): Garde dans Git l’historique de vos pages et articles WordPress

## Contribuer

Ouvrez une [issue](../../issues) avec le modèle du téléphone, les versions d'Android et de ColorOS ou One UI, ce qui a marché et ce qui a échoué. Ne publiez pas votre fichier `saved-….json` : son nom contient le numéro de série du téléphone.

Une question ou une idée ? Écrivez dans [Discussions](../../discussions).

## Licence

[PolyForm Noncommercial 1.0.0](LICENSE). Gratuit pour un usage non commercial. Pour un usage commercial, demandez d’abord dans une [issue](../../issues). Projet indépendant, sans lien avec OPPO, Samsung, Google ou AdGuard. ADB n'est pas inclus ; il est téléchargé depuis Google sous sa propre licence. À utiliser à vos risques.

La bannière utilise deux photos de Pixabay ([photo principale](https://pixabay.com/photos/smartphone-phone-typing-key-in-431231/), [pouce levé](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)), qui restent soumises à la [licence de contenu Pixabay](https://pixabay.com/service/license-summary/).
