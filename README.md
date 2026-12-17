# ACC Visual Control (WebUI)

A lightweight, **multi-language**, **100% offline** Visual WebUI module for **VR25's Advanced Charging Controller (ACC)** — compatible with **KernelSU Next**, **KernelSU**, **Magisk**, and **APatch**.

> **Zero system modifications:** this module contains **only** `webroot/index.html` and standard module metadata. There are **no** `system/` overlays, **no** Zygisk libraries, **no** boot scripts, and **no** background daemons — keeping Play Integrity and banking apps completely untouched.

---

## Context & Why This Exists

[Advanced Charging Controller (ACC)](https://github.com/VR-25/acc) is one of the best tools on rooted Android devices for extending Li-ion battery lifespan by controlling charging limits, current, voltage, cooldown cycles, thermal thresholds, bypass apps, schedules, and auto-shutdown protection.

**ACC Visual Control** delivers a clean, modern, mobile-first WebUI directly inside your root manager:
- **Single-file offline UI** (zero external CDNs, zero telemetry, zero trackers)
- **Built-in live language switcher** across 6 languages (`PT`, `EN`, `ES`, `RU`, `ZH`, `ID`)
- **Direct integration with ACC** (`/dev/.vr25/acc/acc` with `/data/adb/vr25/acc/acc.sh` fallback) via the standard `ksu.exec` WebUI bridge (compatible with KernelSU, KernelSU Next, APatch, KsuWebUI Standalone, and MMRL)

---

## Features

### 1. Home Tab — Live Telemetry, Sparkline, Profiles & Timed Overrides
- **Daemon & Timer Safety Banners**: warns immediately if `accd` is stopped (with 1-tap restart) or shows live remaining time for active timed overrides (with 1-tap cancel).
- **Real-time Battery Dashboard + SVG Sparkline**: battery level (`%`), charging/Idle state, color-coded temperature (`ct`/`mt` aware), current (`A`), voltage (`V`), power (`W`), and an offline dual-line SVG sparkline tracking live Power and Temperature — auto-refreshed every 10s (automatically paused while hidden).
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
- **Advanced ACC Toggles**: `allow_idle_above_pcap`, `prioritize_batt_idle_mode` (preserving `no` if untouched), `off_mid`, `reboot_resume` (with clear reboot danger warning), `reset_batt_stats_on_pause`, `reset_batt_stats_on_unplug`, `batt_status_workaround`, and `capacity_mask`.
- **Daemon Controls, Live Status Viewer (`acc -i`), Log Viewer & Diagnostics Export**: start/restart/stop `accd`, structured `acc -i` telemetry viewer, `accd.log`/`acc.log` tail viewer, and 1-tap copy or save of a full diagnostics report (`Downloads/acc-diagnostico.txt`).

---

## Requirements

- Rooted Android device with **KernelSU Next**, **KernelSU**, **Magisk (v20.4+)**, or **APatch**
- **[VR25's ACC module](https://github.com/VR-25/acc)** installed and active

---

## Installation

1. Download the latest flashable ZIP from the [Releases](https://github.com/levirbl/acc-visual-control/releases) page (`ACC-Visual-Control-WebUI-v2.4.zip`).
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

Na **v2.4**, além de corrigir bugs críticos de integração com o ACC (como `cooldownRatio`, descrições de `reboot_resume`/`off_mid`, carga única `1x` e detecção multilíngue do daemon), ele traz:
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
