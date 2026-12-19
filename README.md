<p align="center">
  <img src="docs/images/logo.jpg" alt="Metroid Fusion Recomp logo" width="80%">
</p>

<h1 align="center">Metroid Fusion Recomp — Windows x64 (Europa)</h1>

<p align="center">
  <b>Metroid Fusion ejecutándose de forma nativa en PC (Windows 10/11 x64).</b><br>
  Sin emulador ni BIOS: el propio código C del juego compilado para Windows x64 con SDL3 y Dear ImGui.
</p>

<p align="center">
  <a href="https://github.com/Akiyama93-INF/metroid-fs-recomp-win-eu/releases/latest"><img src="https://img.shields.io/badge/descargar-Windows%20x64%20(EU)-brightgreen" alt="Descargar Windows x64 EU"></a>
  <img src="https://img.shields.io/badge/plataforma-Windows%2010%2F11%20x64-blue" alt="Windows 10/11 x64">
  <img src="https://img.shields.io/badge/regi%C3%B3n-Europa%20(EU)-green" alt="Región Europa">
  <img src="https://img.shields.io/badge/hecho%20con-C%20%2B%20SDL3%20%2B%20ImGui-orange" alt="C + SDL3 + ImGui">
  <img src="https://img.shields.io/badge/licencia-MIT%20%2F%20GPL--3.0-lightgrey" alt="Licencia">
</p>

---

## ¿Qué es esto?

Este repositorio es un **fork enfocado directamente en PC (Windows 10/11 x64) y la región europea** de [kalasyan/metroid-fs-recomp](https://github.com/kalasyan/metroid-fs-recomp), basado en la decompilación [metroidret/mf](https://github.com/metroidret/mf).

No es un emulador ni un port de Android: compila el juego de forma nativa como ejecutable `mf.exe` (`PE32+ x86_64`) usando **SDL3** (enlazado estáticamente) y **Dear ImGui** para el menú de opciones. La versión europea conserva sus **5 idiomas originales**.

> **Aviso legal:** este repositorio y sus Releases **NO incluyen ninguna ROM, BIOS ni archivos protegidos del juego**. Los gráficos, el sonido y los textos se leen de tu propia ROM legal europea al iniciar el programa.

---

## Instalación rápida en Windows (sin compilar)

1. Descarga **`Metroid-Fusion-EU-Windows-x64.zip`** desde la sección **[Releases](https://github.com/Akiyama93-INF/metroid-fs-recomp-win-eu/releases/latest)**.
2. Extrae **la carpeta completa** en cualquier ubicación de tu PC. Mantén `mf.exe` junto a sus tres DLL (`libgcc_s_seh-1.dll`, `libstdc++-6.dll` y `libwinpthread-1.dll`). **No necesitas instalar MSYS2.**
3. Aporta tu propia copia legal de **Metroid Fusion (Europa)**:
   - Colócala junto a `mf.exe` con el nombre `mf_eu.gba`, **o**
   - Abre `mf.exe` directamente y selecciónala desde el selector de archivos (pulsa `Enter`, `Espacio` o haz clic).

### ROM requerida (solo región Europa)

| Región | Juego | SHA-1 esperado |
| --- | --- | --- |
| **EU** | *Metroid Fusion* (Europe) | `cc46d54b70c1ee38c856ee6e58ec712136763389` |

*No se modificó la verificación SHA-1: solo se acepta la versión europea.*

---

## Características en PC

- **Ejecutable nativo para Windows 10/11 x64** (`mf.exe`) con SDL3 enlazado estáticamente.
- **Guardado real en estaciones de guardado (SRAM)** + **4 ranuras de estados rápidos** (`F5` / `F8` y menú `ESC`) con miniatura y fecha.
- **Pantalla panorámica (Widescreen):** `16:10`, `16:9`, `2:1` o ajuste automático. Los menús, el mapa y las escenas mantienen la proporción `3:2` centrada.
- **Opciones de vídeo:** pantalla completa, escalado entero, filtro suave, rejilla LCD, líneas CRT y VSync.
- **Suavizado de movimiento:** sincronización con pantallas de `60/120 Hz` o mezcla de fotogramas para `90/144 Hz`.
- **Segunda pantalla opcional:** mapa del sector o estado de Samus en una ventana adicional.
- **Cámara rápida** (`x2` a `x10`, manteniéndola pulsada o alternándola).
- **Teclado y mando** totalmente remapeables, con vibración en mandos compatibles.
- **Motor de sonido original** compilado en C.
- **Sin BIOS ni emulador.**

---

## Capturas

<p align="center">
  <img src="docs/images/gameplay-1.png" width="49%" alt="Metroid Fusion en PC - captura 1">
  <img src="docs/images/gameplay-2.png" width="49%" alt="Metroid Fusion en PC - captura 2">
  <img src="docs/images/gameplay-3.png" width="49%" alt="Metroid Fusion en PC - captura 3">
  <img src="docs/images/gameplay-4.png" width="49%" alt="Metroid Fusion en PC - captura 4">
</p>

---

## Controles por defecto (teclado)

El **menú de opciones** pausa el juego y se abre con **`Esc`** (o **`F1`**). Desde ahí puedes remapear cualquier tecla o botón del mando, gestionar los estados rápidos y ajustar las opciones de vídeo.

| Botón GBA / Acción | Tecla por defecto |
| --- | --- |
| A | `X` |
| B | `Z` |
| L | `A` |
| R | `S` |
| Start | `Enter` |
| Select | `Backspace` |
| Cruceta | Flechas de dirección |
| Cámara rápida | `Tab` |
| Menú de opciones | `Esc` / `F1` |
| Guardado rápido (ranura actual) | `F5` |
| Carga rápida (ranura actual) | `F8` |

---

## Dónde se guardan las partidas y la configuración

Todos tus archivos de usuario se almacenan en:

```text
%APPDATA%\mf-android\mf\
```

*(Pulsa `Win + R` y escribe `%APPDATA%\mf-android\mf` para abrir la carpeta directamente.)*

- **`mf_eu.sav`** — Partida normal del juego (estaciones de guardado / SRAM, con las ranuras A, B y C).
- **`state_eu_1.mzs` .. `state_eu_4.mzs`** — Estados rápidos guardados con `F5` o desde el menú `Esc`.
- **`settings.ini`** — Configuración de controles, vídeo, audio y segunda pantalla.
- **`rom_eu.gba`** — Copia en caché de la ROM europea seleccionada.

---

## Cambios específicos de Windows x64 en este fork

Además de la compilación nativa PE/COFF para Windows x64 con MSYS2 UCRT64 y GCC 16, este fork incluye:

- Soporte Windows PE para el módulo y la sección `mf_state` en los estados rápidos (`port/src/savestate.c`).
- Directivas PE/COFF en los símbolos de RAM y el pegamento del enlazador (`port/game/linker_glue.c`, `tools/port/gen_ram_symbols.py`, `port/game/ram_symbols.c`).
- Normalización de rutas en Windows para el generador de assets (`tools/port/gen_assets.py`).
- **Corrección del crash `0xC0000005` al guardar en estaciones de guardado** (`SPOSE_SAVING` en `src/samus.c`).
- **Corrección de la persistencia SRAM en disco** (`Port_SramWritten()` en `src/sram/sram.c` para que `mf_eu.sav` se guarde realmente).

Consulta el detalle técnico completo en **[CAMBIOS-WINDOWS.txt](CAMBIOS-WINDOWS.txt)**.

---

## Compilar desde el código fuente (Windows x64)

Si prefieres compilar `mf.exe` tú mismo en lugar de bajar el Release:

1. Instala **[MSYS2](https://www.msys2.org/)** y abre la terminal **MSYS2 UCRT64**.
2. Instala las dependencias:
   ```bash
   pacman -Syu
   pacman -S --needed git mingw-w64-ucrt-x86_64-gcc mingw-w64-ucrt-x86_64-cmake mingw-w64-ucrt-x86_64-ninja mingw-w64-ucrt-x86_64-python
   ```
3. Desde la raíz del repositorio, ejecuta:
   ```bash
   bash Build-EU-Windows.sh
   ```
4. El ejecutable y las DLL necesarias quedarán en `build-eu-windows/mf.exe`.

Más detalles en **[README-Windows-EU.txt](README-Windows-EU.txt)**.

---

## Estado y pruebas

- Compilado y probado en **Windows 10 x64** (`MF_REGION=eu`, `MF_HOST=sdl`, Release) sin MSYS2 en `PATH`.
- Verificados: selector de ROM europea, verificación SHA-1, guardado real en estación de guardado (`mf_eu.sav` con checksums válidos), recarga tras cerrar/reabrir, continuación desde la estación de guardado y estados rápidos `F5`/`F8` (en la misma sesión y tras reiniciar el proceso).
- Todavía no se ha completado una partida entera de principio a fin a mano en Windows.

---

## Créditos y licencia

- Fork basado en **[kalasyan/metroid-fs-recomp](https://github.com/kalasyan/metroid-fs-recomp)** (capa del port bajo licencia **GPL-3.0**, ver [`port/LICENSE`](port/LICENSE)).
- Construido sobre la decompilación **[metroidret/mf](https://github.com/metroidret/mf)** (licencia **MIT**, ver [`LICENSE`](LICENSE)).
- Los archivos de `port/ppu/` mantienen la licencia de su proyecto original (ver [`port/ppu/README.md`](port/ppu/README.md)).
- *Metroid Fusion* es propiedad de Nintendo. Debes poseer tu propia copia legal del juego.
