# ACC Visual Control (WebUI)

A lightweight, **multi-language**, **100% offline** Visual WebUI module for **VR25's Advanced Charging Controller (ACC)** — compatible with **KernelSU Next**, **KernelSU**, **Magisk**, and **APatch**.

> **Zero system modifications:** this module contains **only** `webroot/index.html` and standard module metadata. There are **no** `system/` overlays, **no** Zygisk libraries, **no** boot scripts, and **no** background daemons — keeping Play Integrity and banking apps completely untouched.

---

## Context & Why This Exists

[Advanced Charging Controller (ACC)](https://github.com/VR-25/acc) is one of the best tools on rooted Android devices for extending Li-ion battery lifespan by controlling charging limits, current, voltage, cooldown cycles, thermal thresholds, and auto-shutdown protection.

However, adjusting ACC settings on a daily basis — switching between an 80% daily cap, a slow overnight charge, a one-time 100% trip charge, configuring low-battery auto-shutdown, or inspecting live `acc -i` telemetry — usually requires typing terminal commands or installing separate legacy front-end apps.

**ACC Visual Control** solves this by delivering a clean, modern, mobile-first WebUI directly inside your root manager:
- **Single-file offline UI** (zero external CDNs, zero telemetry, zero trackers)
- **Built-in live language switcher** across 6 languages
- **Direct integration with `/dev/.vr25/acc/acc`** via the standard `ksu.exec` WebUI bridge (compatible with KernelSU, KernelSU Next, APatch, KsuWebUI Standalone, and MMRL)

---

## Features

### 1. Home Tab — Live Telemetry & 1-Tap Profiles
- **Real-time Battery Dashboard**: battery level (`%`), charging state, temperature (color-coded), current (`A`), voltage (`V`), and power (`W`) — auto-refreshed every 10 seconds.
- **Visual Threshold Bar**: shows both the **pause limit** (amber marker) and the **auto-shutdown limit** (red marker) right on the battery bar.
- **1-Tap Charging Profiles**:
  - **Daily (80%)**: `80%/70%`, unrestricted fast charging up to `70%`, `1500 mA` cooldown after `70%`, thermal limits `38/42/39°C`.
  - **Slow / Night Charge**: `80%/70%`, global `1500 mA` current cap, thermal limits `38/42/39°C`.
  - **Trip (100% once)**: runs `acc -f 100 -a` to charge once to `100%` and automatically restore your saved default profile on unplug.
- **One-Time Charge Shortcuts**: `85%`, `90%`, `95%`, and `100%` (`acc -f <cap> -a`).
- **Instant Charge Controls**: `Pause charging now` (`acc -d`) and `Resume charging now` (`acc -e`).
- **Quick Shortcut**: 1-tap button to jump straight to the full `acc -i` Status Viewer.

### 2. Settings Tab — Full ACC Parameter Editor
- **Charge Limits**: sliders for `pause_capacity` (`50%–95%`) and `resume_capacity` (`40%–90%`) with automatic `rc < pc` validation.
- **Auto Battery Shutdown (`shutdown_capacity`)**:
  - Enable/disable toggle (`0` disables), `1%–30%` slider, and quick chips (`Disabled`, `5%`, `10%`, `15%`, `20%`, `25%`).
  - **Smart live safety guard**: displays an inline warning if the chosen shutdown level is `>=` your current discharging battery level so you never trigger an unintended shutdown while adjusting settings.
- **Max Current & Voltage**: quick chips for `max_charging_current` (`Unlimited`, `500–3000 mA`) and `max_charging_voltage` (`Unlimited`, `4000–4300 mV`).
- **Cooldown Controls**: enable/disable toggle, start capacity (`cc`), cooldown current (`cdc`), charge interval (`cch`), and pause interval (`cp`).
- **4-Point Thermal Protection**: steppers for `cooldown_temp` (`ct`), `max_temp` (`mt`), `resume_temp` (`rt`), and `shutdown_temp` (`st`) with automatic `rt < mt < st` validation.

### 3. Advanced Tab — Status Viewer (`acc -i`), Idle Flags & Daemon Controls
- **Live Status Viewer (`acc -i`)**:
  - Structured key-value view of every field returned by `/dev/.vr25/acc/acc -i`
  - Visual `● ON (1)` / `○ OFF (0)` indicators for charger/gauge online rails (`usb/online`, `mtk-gauge/online`, etc.)
  - Timestamped raw output, instant **Refresh `acc -i`** button, and **1-tap Copy** button
- **Advanced ACC Toggles**:
  - `allow_idle_above_pcap`
  - `prioritize_batt_idle_mode` (charger bypass)
  - `off_mid`
  - `reboot_resume`
  - `reset_batt_stats_on_pause`
  - `reset_batt_stats_on_unplug`
  - `batt_status_workaround`
  - `capacity_mask`
- **Daemon Controls**: Start / Restart `accd` (`acc -D restart`) and Stop `accd` (`acc -D stop`).
- **Technical Diagnostics**: ACC version, daemon status, charger type, active `charging_switch`, and an expandable full `acc -s` viewer.

### 4. Multi-Language Support (Switchable Live)
Switch languages directly from the header dropdown (saved automatically in `localStorage`):
- 🇧🇷 **Português (`PT`)**
- 🇺🇸 **English (`EN`)**
- 🇪🇸 **Español (`ES`)**
- 🇷🇺 **Русский (`RU`)**
- 🇨🇳 **中文 (`ZH`)**
- 🇮🇩 **Bahasa Indonesia (`ID`)**

---

## Requirements

- Rooted Android device with **KernelSU Next**, **KernelSU**, **Magisk (v20.4+)**, or **APatch**
- **[VR25's ACC module](https://github.com/VR-25/acc)** installed and active (`/dev/.vr25/acc/acc`)

---

## Installation

1. Download the latest flashable ZIP from the [Releases](https://github.com/levirbl/acc-visual-control/releases) page (`ACC-Visual-Control-WebUI-v2.2.zip`).
2. Flash the ZIP in your root manager's **Modules** tab:
   - **KernelSU / KernelSU Next / APatch**: open the **WebUI** directly from the module card (no reboot required to use WebUI once extracted, or reboot if your manager requires it).
   - **Magisk**: flash normally in Magisk Modules, then open the WebUI using **KsuWebUI Standalone** or **MMRL**.
3. Built-in `updateJson` support allows future module updates directly from compatible managers.

---

## Building From Source

```bash
chmod +x scripts/build-zip.sh
./scripts/build-zip.sh
```

The verified flashable module ZIP will be generated in `dist/ACC-Visual-Control-WebUI-<version>.zip`.

---

## Sobre o Projeto (PT-BR)

O **ACC Visual Control (WebUI)** é um módulo visual leve, offline e multilíngue criado para facilitar o controle diário do **Advanced Charging Controller (ACC)** no Android com root (**KernelSU Next**, **KernelSU**, **Magisk** e **APatch**), sem modificar nenhum arquivo do sistema e sem afetar Play Integrity ou apps bancários.

Ele reúne em uma interface limpa de 3 abas (**Início**, **Ajustes** e **Avançado**):
- Monitoramento em tempo real da bateria e **Visualizador de Status (`acc -i`)** com cópia em 1 toque
- Perfis rápidos (*Dia a dia 80%*, *Carga Lenta 1500mA*, *Viagem 100% 1x* e carga única de `85/90/95/100%`)
- **Desligamento automático por porcentagem baixa (`shutdown_capacity`)** com proteção contra desligamento acidental
- Controle completo de corrente, tensão, cooldown, proteção térmica (`ct/mt/rt/st`), modo *Battery Idle* e controle do daemon `accd`
- Troca instantânea entre **6 idiomas** (`PT`, `EN`, `ES`, `RU`, `ZH`, `ID`)

---

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for the complete version history.

## License

Released under the [MIT License](LICENSE).
