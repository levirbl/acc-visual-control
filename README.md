<div align="center">

# ACC Visual Control (WebUI)

**A lightweight, multi-language, 100% offline Visual WebUI / GUI module for [VR25's Advanced Charging Controller (ACC)](https://github.com/VR-25/acc)** — a modern, zero-APK alternative to AccA for **KernelSU Next**, **KernelSU**, **Magisk**, **APatch**, and **MMRL**.

[![Latest Release](https://img.shields.io/github/v/release/levirbl/acc-visual-control?style=flat-square&color=3b82f6)](https://github.com/levirbl/acc-visual-control/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/levirbl/acc-visual-control/total?style=flat-square&color=10b981)](https://github.com/levirbl/acc-visual-control/releases)
[![License: MIT](https://img.shields.io/github/license/levirbl/acc-visual-control?style=flat-square&color=6366f1)](LICENSE)
[![Root Managers](https://img.shields.io/badge/Root-KSU%20Next%20%7C%20KernelSU%20%7C%20Magisk%20%7C%20APatch-0ea5e9?style=flat-square)](https://github.com/levirbl/acc-visual-control/releases/latest)
[![Languages](https://img.shields.io/badge/Languages-EN%20%7C%20PT%20%7C%20ES%20%7C%20RU%20%7C%20ZH%20%7C%20ID-8b5cf6?style=flat-square)](#context--why-this-exists)
[![Play Integrity Safe](https://img.shields.io/badge/Play%20Integrity-Zero%20%2Fsystem%20Mods-22c55e?style=flat-square)](#context--why-this-exists)

</div>

> **Zero system modifications:** this module contains **only** `webroot/index.html` and standard module metadata. There are **no** `system/` overlays, **no** Zygisk libraries, **no** boot scripts, and **no** background daemons — keeping Play Integrity and banking apps completely untouched.

---

## Screenshots

<div align="center">
<table>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/home.jpg" alt="ACC Visual Control - Home Tab" width="260" /><br />
      <b>Home</b><br />
      <sub>Live 1s–10s telemetry, SVG sparkline &amp; Instant Idle / Bypass</sub>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/settings.jpg" alt="ACC Visual Control - Settings Tab" width="260" /><br />
      <b>Settings</b><br />
      <sub>Charge limits, auto-shutdown & mcc/mcv</sub>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/advanced.jpg" alt="ACC Visual Control - Advanced Tab" width="260" /><br />
      <b>Advanced</b><br />
      <sub>Battery health, switch tester & idle_apps</sub>
    </td>
  </tr>
</table>
</div>

---

## Context & Why This Exists

[Advanced Charging Controller (ACC)](https://github.com/VR-25/acc) is one of the best tools on rooted Android devices for extending Li-ion battery lifespan by controlling charging limits, current, voltage, cooldown cycles, thermal thresholds, bypass apps, schedules, and auto-shutdown protection.

**ACC Visual Control** delivers a clean, modern, mobile-first WebUI directly inside your root manager:
- **Single-file offline UI** (zero external CDNs, zero telemetry, zero trackers)
- **Built-in live language switcher** across 6 languages (`EN`, `PT`, `ES`, `RU`, `ZH`, `ID`)
- **Direct integration with ACC** (`/dev/.vr25/acc/acc` with `/data/adb/vr25/acc/acc.sh` fallback) via the standard `ksu.exec` WebUI bridge (compatible with KernelSU, KernelSU Next, APatch, KsuWebUI Standalone, and MMRL)

### Why ACC Visual Control vs. AccA / Terminal?

| Feature | ACC Visual Control (WebUI) | Legacy AccA App | ACC CLI (`acc`) |
| --- | :---: | :---: | :---: |
| Runs natively inside KSU / KSU Next / APatch / MMRL | **Yes** | No (separate APK) | Terminal only |
| Uses your installed upstream `VR-25/acc` directly | **Yes (always up to date)** | Bundles older ACC builds | Yes |
| Zero `/system` mods / Play Integrity safe | **Yes** | Extra root app | Yes |
| Live Power (W) & Temp (°C) SVG Sparkline | **Yes (100% offline)** | No | No |
| Visual `idle_apps` picker & Switch Tester (`acc -t`) | **Yes** | Limited / Outdated | Manual CLI |
| Custom persistent profiles + 1-tap `1x` full charge | **Yes** | Basic | Manual CLI |
| Live multi-language switcher (6 languages) | **Yes** | Partial | Outdated |

---

## Features

### 1. Home Tab — Live Telemetry, Sparkline, Profiles & Timed Overrides
- **Daemon, Bypass & Timer Safety Banners**: warns immediately if `accd` is stopped (with 1-tap restart), shows a live **⚡ Instant Idle / Bypass** banner + 1-tap toggle card to lock Battery Idle (`0.00A`) at any percentage (auto-selecting a verified `[i]` switch with thermal watchdog and 1-tap **▶ Return** / auto-restore on unplug), or displays active timed overrides.
- **Real-time Battery Dashboard + SVG Sparkline**: battery level (`%`), charging/Idle state, color-coded temperature (`ct`/`mt` aware), current (`A`), voltage (`V`), power (`W`), and an offline dual-line SVG sparkline tracking live Power and Temperature — with configurable live refresh rate (**`1s` / `2s` / `5s` / `10s`** via direct `/sys/class/power_supply/` reads, automatically paused while hidden).
- **Visual Threshold Bar**: shows both the **pause limit** (amber marker — accurately reflecting `85/90/95/100% 1x` one-time targets) and the **auto-shutdown limit** (red marker).
- **1-Tap Built-in & Custom Profiles**:
  - **Daily (80%)**: `80%/70%`, unrestricted fast charging up to `70%`, smooth continuous `1500 mA` cooldown (`cch= cp=`), thermal limits `38/42/39°C`.
  - **Slow / Night Charge**: `80%/70%`, global `1500 mA` current cap, thermal limits `38/42/39°C`.
  - **Trip (100% once)** & **`85/90/95/100% 1x` shortcuts**: runs `acc -f <cap> -a` (with unplugged guard so you never trigger an auto-cancelled session).
  - **Custom User Profiles**: save, apply, and delete your own profiles in `/data/adb/vr25/acc-data/webui-profiles.json` (includes a 1-tap **Gamer Bypass 60%** template).
- **Timed & Manual Overrides**: detached `30m` / `1h` Pause & Resume timers that automatically restart `accd` when done, plus manual Pause/Resume controls with clear warnings.

### 2. Settings Tab — Full ACC Parameter Editor & Night Scheduler
- **Charge Limits**: sliders for `pause_capacity` (`50%–95%`) and `resume_capacity` (`40%–90%`) with automatic `rc < pc` validation and millivolt-limit protection warning.
- **Auto Battery Shutdown (`shutdown_capacity`)**: toggle, `1%–30%` slider, quick chips, and live discharging/charging safety warnings.
- **Max Current & Voltage**: quick chips for `max_charging_current` (`Unlimited`, `500–3000 mA`) with `.mcc-read` unplugged guard and `max_charging_voltage` (`Unlimited`, `4000–4300 mV`).
- **Cooldown Controls**: toggle (cleanly clears `cc/cdc/cch/cp` when off), start capacity (`cc < pc`), continuous cooldown current (`cdc` with empty `cch= cp=`), or optional pause cycles (`cch`/`cp`).
- **4-Point Thermal Protection**: steppers for `ct`, `mt` (up to `50°C`), `rt`, and `st` aligned with ACC's `rt < mt < st` and `mt - rt <= 10°C` rules.
- **Visual Night Scheduler (`at HH:MM`)**: configure slow night charging start/restore times and current limit using ACC's native scheduler without touching other custom scripts in `config.txt`.

### 3. Advanced Tab — Health, Switches, `idle_apps`, Status, Logs & Diagnostics
- **Battery Health Card**: displays kernel `charge_full / charge_full_design` health %, `cycle_count`, and on-demand ACC estimate (`acc -H <mAh>`).
- **Charging Switch Selector & Tester**: lists switches from `working-switches.log` with `[Idle]` / `[Discharge]` badges, lets you lock a switch (`--`) or use `Automatic`, and runs background `acc -t` testing with live progress tracking.
- **Visual `idle_apps` Bypass Manager**: searchable third-party package picker (`pm list packages -3`) to pause charging in Battery Idle while games or heavy apps are in the foreground on power.
- **Advanced ACC Toggles**: `allow_idle_above_pcap`, `prioritize_batt_idle_mode` (preserving `no` if untouched), `off_mid`, `reboot_resume` (with clear reboot danger warning), `reset_batt_stats_on_pause`, `reset_batt_stats_on_unplug`, `batt_status_workaround`, `current_workaround` (restricts current control to `battery/*` nodes to prevent 1.5A AICR caps on MediaTek/Xiaomi), and `capacity_mask`.
- **Daemon Controls, Live Status Viewer (`acc -i`), Log Viewer & Diagnostics Export**: start/restart/stop `accd`, structured `acc -i` telemetry viewer, `accd.log`/`acc.log` tail viewer, and 1-tap copy or save of a full diagnostics report (`Downloads/acc-diagnostico.txt`).

---

## Requirements

- Rooted Android device with **KernelSU Next**, **KernelSU**, **Magisk (v20.4+)**, or **APatch**
- **[VR25's ACC module](https://github.com/VR-25/acc)** installed and active

---

## Installation

1. Download the latest flashable ZIP from the [Releases](https://github.com/levirbl/acc-visual-control/releases/latest) page (`ACC-Visual-Control-WebUI-v2.5.zip`).
2. Flash the ZIP in your root manager's **Modules** tab:
   - **KernelSU / KernelSU Next / APatch**: open the **WebUI** directly from the module card.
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

Na **v2.5**, além do botão **⚡ Idle / Bypass Agora** (com saída limpa via FCC em Charge Pumps PD/PPS sem queda de USB, proteção contra captura de cooldown em `constant_charge_current`, novo controle visual de **`current_workaround`**, destravamento seguro de permissões/AICR MediaTek e diagnóstico expandido com votables), taxa de atualização ao vivo (**`1s / 2s / 5s / 10s`**) e **banner visual offline** no card do KernelSU Next / MMRL, o módulo traz tudo da v2.4:
- **Perfis personalizados persistentes** (incluindo modelo *Gamer Bypass 60%*)
- **Gráfico SVG em tempo real** de Potência (W) e Temperatura (°C) + **Saúde da Bateria** (kernel, ciclos e `acc -H`)
- **Seletor e testador visual de Charging Switch** (`working-switches.log` + `acc -t`)
- **Gerenciador visual de `idle_apps`** para Battery Idle automático em jogos/apps pesados
- **Ações temporizadas (30m/1h)** com retorno automático do `accd` + **banner de alerta** quando o daemon estiver parado
- **Agendador noturno visual (`at HH:MM`)**, **Visualizador de logs (`accd`/`acc`)** e **Exportação de diagnóstico completo**

---

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for the complete version history.

## License

Released under the [MIT License](LICENSE).
