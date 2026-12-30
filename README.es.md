# Debloat Android: elimina el bloatware con ADB, sin root y reversible

![Dos manos sostienen un teléfono: anuncios y rastreadores desactivados, llamadas activadas](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · **Español** · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

Desactiva desde un PC con Windows las aplicaciones preinstaladas, los anuncios de la pantalla de bloqueo, los rastreadores y parte de la telemetría de tu teléfono Android. Usa ADB, **no necesita root**, **no borra nada** y se deshace con un clic.

**Teléfonos usados:**

- **OPPO Reno 13** (Android 16, ColorOS 16)
- **Samsung Galaxy S22 Ultra** (Android 16, One UI)

**[Descargar ZIP](../../archive/refs/heads/main.zip)**

<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Deja una propina" width="266"></a>

**Por qué esta**

- **Nada que configurar en el PC**: descarga ADB de Google por sí sola
- **Los datos de las apps se conservan**: se desactivan, no se borran
- **Vista previa y deshacer con doble clic**: deshacer incluye ajustes como DNS, animaciones y pantalla de bloqueo

![Demostración: Debloat Android](images/demo.gif)

## Qué se ha probado

| Teléfono | Estado |
|---|---|
| OPPO Reno 13 | Los mismos cambios se aplicaron a mano por ADB. El script solo se ejecutó en modo simulación. |
| Samsung Galaxy S22 Ultra (SM-S908B) | El script desactivó 18 aplicaciones y el teléfono no rechazó ninguna. No se probaron allí los ajustes ni la opción de deshacer. |
| Teléfono simulado | Ejecución completa y restauración completa |
| Otros Samsung Galaxy S, OPPO, realme, OnePlus, Xiaomi, Pixel, etc. | Sin probar. El script solo ofrece las aplicaciones que encuentra en el teléfono. |

Las preguntas del script están en inglés: responde `y` (sí) o `n` (no).

## Requisitos y dependencias

| Qué | ¿Obligatorio? | Cómo se consigue |
|---|---|---|
| Windows 10 u 11 | Sí |  |
| Windows PowerShell 5.1 | Sí | Viene con Windows |
| Teléfono Android con la depuración USB activada | Sí | Se explica en el paso 1 |
| Cable USB de datos | Sí | Uno que solo carga no sirve |
| ADB (Android SDK Platform-Tools) | Sí | Se descarga de Google en la carpeta `platform-tools` la primera vez que lo ejecutas |
| Conexión a internet | Solo la primera vez | Para descargar ADB |
| [scrcpy](https://github.com/Genymobile/scrcpy), [LocalSend](https://localsend.org) | Opcional | Con `PC-Extras.bat` |

No hace falta instalar Python, Node.js ni Java, ni rootear el teléfono. Antes de empezar, haz una copia de tus fotos importantes. En macOS o Linux, usa los comandos ADB manuales de más abajo.

## 1. Prepara el teléfono

1. Ajustes → Acerca del dispositivo → Versión → pulsa 7 veces **Número de compilación**. En Samsung: Ajustes → Acerca del teléfono → Información de software.
2. Ajustes → Sistema y actualizaciones → **Opciones de desarrollador** → activa **Depuración USB**. En Samsung, están al final de Ajustes. Si la opción aparece en gris, desactiva Auto Blocker en Seguridad y privacidad y vuelve a activarlo al terminar.
3. Conecta el teléfono, desbloquéalo y pulsa **Permitir**.

Los nombres de los menús pueden variar según el modelo.

## 2. Ejecuta el script

1. Extrae todo el ZIP. No lo ejecutes desde dentro del archivo.
2. Abre **Simulate.bat** para ver qué se podría desactivar. No cambia nada.
3. Abre **Start.bat** y responde `y` o `n`. Responde `n` para las aplicaciones que uses.
4. Reinicia el teléfono. Comprueba las llamadas, internet y la aplicación del banco.
5. Desactiva la **Depuración USB**.

Si Windows muestra un aviso, puedes leer antes `debloat.ps1` en el Bloc de notas. Después: Más información → Ejecutar de todas formas.

![Simulate.bat](images/simulation.png)

## Qué hace

| Paso | Cambio |
|---|---|
| Aplicaciones recomendadas, una sola pregunta | Revista de la pantalla de bloqueo, estadísticas y diagnóstico de OPPO y Samsung, servicios ocultos de Facebook y Amazon, OPPO Store, karaoke |
| Aplicaciones opcionales, una pregunta por cada una | OPPO: navegador, búsqueda, música, espacio infantil. Samsung: Bixby, AR Emoji, Samsung Free, Gaming Hub, Customization Service. También Link to Windows, OneDrive, Google Meet, Files by Google, CapCut y otras |
| DNS privado de AdGuard | Bloquea muchos anuncios y rastreadores, pero no los anuncios de YouTube o Facebook |
| Animaciones | El doble de rápidas |
| Pantalla de bloqueo | Oculta el contenido de las notificaciones hasta que desbloqueas |
| Página izquierda (OPPO, realme, OnePlus) | Quita la página a la izquierda de la pantalla de inicio |

La lista completa está en [`apps.txt`](apps.txt). Borra una línea para omitir esa aplicación.

## Deshacer

Conecta el teléfono y abre **Undo.bat**. Las aplicaciones que desactivó el script se activan de nuevo y los ajustes vuelven a sus valores anteriores.

Conserva el archivo `saved-….json`: guarda lo que se cambió en tu teléfono.

## Línea de comandos

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Apps recommended,com.heytap.browser -Settings dns,animations
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Undo
```

- `-Apps`: `recommended`, nombres de paquetes de `apps.txt` o ambos
- `-Settings`: `dns`, `animations`, `lockscreen`, `leftpage`

Con `-Apps` o `-Settings`, el script no hace preguntas y cambia solo lo que indiques.

## Úsalo con Claude Code, Codex u otra IA de terminal

[`AGENTS.md`](AGENTS.md) (en inglés) le explica al agente cómo ejecutar el script sin riesgos. Codex lo lee automáticamente y Claude Code lo carga a través de `CLAUDE.md`. Con cualquier otra herramienta, pídele primero que lea `AGENTS.md`.

```
git clone https://github.com/johhhnny-sins/debloat-android
cd debloat-android
```

Abre tu herramienta en esa carpeta y pega esto:

> Lee AGENTS.md. Mi teléfono Android está conectado por USB. Ejecuta la simulación, explícame qué hace cada aplicación y pregúntame antes de cambiar nada.

## Comparación con otras herramientas

| Herramienta | Descarga para Windows | Funciona en |
|---|---|---|
| **Debloat Android** | **1,2 MB** | PC, mediante ADB |
| [UAD-ng 1.3.1](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) | 20 MB | PC, mediante ADB |
| [Canta 4.3.1](https://github.com/samolego/Canta) | 5,9 MB (APK) | Teléfono, con Shizuku, o un navegador Chromium en el PC |

Comprobado el 30 de diciembre de 2026. Las dos primeras necesitan ADB de Google aparte; esta herramienta lo descarga por ti. UAD-ng y Canta cubren más aplicaciones y marcas.

Esta herramienta tiene 47 aplicaciones en su lista; UAD-ng, más de 5.400.

## Problemas

- **«found: 0»:** prueba otro cable o puerto USB, desbloquea el teléfono, elige el modo USB de transferencia de archivos y revisa la Depuración USB.
- **No funciona una red Wi-Fi de hotel u oficina:** pon el DNS privado en Automático en los ajustes de conexión.
- **«refused by the phone»:** el sistema protege esa aplicación. El script continúa con las demás.
- **Las aplicaciones volvieron tras una actualización:** ejecuta `Start.bat` otra vez.

## Comandos ADB manuales

En Windows, macOS o Linux con `adb` instalado:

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

`disable-user` desactiva una aplicación y `enable` la activa de nuevo. Anota el valor anterior de un ajuste (`settings get`) antes de cambiarlo.

## Más herramientas gratuitas

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.es.md): Copia tarjetas SD a dos discos y verifica cada archivo
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.es.md): Exposición y balance de blancos por lotes en Lightroom Classic, aprendidos de tus propias ediciones
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.es.md): Encuentra las fotos RAW que nunca exportaste y las aparta
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.es.md): Reduce las fotos JPG entregadas a cerca de un tercio, con opción de deshacer
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.es.md): Copia fotos de un móvil Android al PC por USB, con verificación
- [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv/blob/main/README.es.md): Libera memoria en un televisor LG webOS con root
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.es.md): Convierte la radio extranjera en texto en tu PC, con un servidor MCP para Claude
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.es.md): Guarda en Git el historial de tus páginas y entradas de WordPress

## Contribuir

Abre un [issue](../../issues) con el modelo del teléfono, las versiones de Android y de ColorOS o One UI, qué funcionó y qué falló. No publiques tu archivo `saved-….json`: su nombre contiene el número de serie del teléfono.

¿Tienes una pregunta o una idea? Escríbela en [Discussions](../../discussions).

## Licencia

[PolyForm Noncommercial 1.0.0](LICENSE). Gratis para uso no comercial. Para uso comercial, pregunta antes en un [issue](../../issues). Proyecto independiente, sin relación con OPPO, Samsung, Google ni AdGuard. ADB no está incluido; se descarga de Google con su propia licencia. Úsalo bajo tu propia responsabilidad.

El banner usa dos fotos de Pixabay ([foto principal](https://pixabay.com/photos/smartphone-phone-typing-key-in-431231/), [pulgar hacia arriba](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)), que siguen sujetas a la [licencia de contenido de Pixabay](https://pixabay.com/service/license-summary/).
