# Changelog

All notable changes to **ACC Visual Control (WebUI)** are documented in this file.

## [v2.2] - 2026-12-13
### Added
- **Live Status Viewer (`acc -i`)**: dedicated card in the **Advanced** tab displaying parsed key-value telemetry (including visual `● ON (1)` / `○ OFF (0)` indicators for charger and gauge online paths), timestamped refresh, raw `acc -i` output box, manual refresh button, and 1-tap clipboard copy.
- **Quick Home shortcut**: added a `📊 Full status viewer (acc -i) ▸` button directly on the live battery card for instant access.
- Full translations of all new status viewer strings across all 6 languages (`PT`, `EN`, `ES`, `RU`, `ZH`, `ID`).

## [v2.1] - 2026-12-13
### Added
- **Multi-language support (6 languages)**: instant in-app language switcher in the header with persistent storage (`localStorage`) and automatic initial locale detection:
  - 🇧🇷 Português (`pt`)
  - 🇺🇸 English (`en`)
  - 🇪🇸 Español (`es`)
  - 🇷🇺 Русский (`ru`)
  - 🇨🇳 中文 (`zh`)
  - 🇮🇩 Bahasa Indonesia (`id`)
- Full translation coverage for static UI labels, live battery statuses, profile badges, daemon status, safety warnings, validation messages, and toast notifications.

## [v2.0] - 2026-12-13
### Added
- **3-tab mobile layout** (`Home`, `Settings`, `Advanced`) for clean navigation.
- **Auto Battery Shutdown (`shutdown_capacity`)**: on/off toggle, `1%–30%` slider, quick percentage presets (`Disabled`, `5%`, `10%`, `15%`, `20%`, `25%`), red threshold marker on the live battery bar, and live safety warning if the selected value is greater than or equal to the current discharging level.
- **Thermal emergency shutdown (`shutdown_temp`)** alongside `cooldown_temp`, `max_temp`, and `resume_temp` steppers with automatic validation (`rt < mt < st`).
- **One-time charge shortcuts**: quick buttons for `85%`, `90%`, `95%`, and `100%` (`acc -f <cap> -a`).
- **Voltage limiting (`max_charging_voltage`)** chip selector (`Unlimited`, `4000–4300 mV`).
- **Full Cooldown configuration**: toggle, start capacity (`cc`), cooldown current (`cdc`), charge cycle (`cch`), and pause cycle (`cp`).
- **Advanced ACC toggles**: `allow_idle_above_pcap`, `prioritize_batt_idle_mode`, `off_mid`, `reboot_resume`, `reset_batt_stats_on_pause`, `reset_batt_stats_on_unplug`, `batt_status_workaround`, and `capacity_mask`.
- **Daemon controls & technical diagnostics**: start/restart/stop `accd`, active `charging_switch`, charger type, ACC version, and expandable full `acc -s` viewer.
- **Universal flashable ZIP installer** (`META-INF` + `customize.sh`) compatible with **Magisk**, **KernelSU**, **KernelSU Next**, and **APatch**.

## [v1.0] - 2026-12-13
### Added
- Initial standalone WebUI module for **Advanced Charging Controller (ACC)** with zero system modifications.
- Real-time battery telemetry (`level`, `status`, `temp`, `current_now`, `voltage_now`, `power_now`) with visual pause limit marker.
- 1-tap charging profiles: **Daily (80%)**, **Slow / Night (1500mA)**, **Trip (100% once)**, plus manual **Pause / Resume** buttons.
- Fine-tuning sliders for `pause_capacity`, `resume_capacity`, `max_charging_current`, and thermal limits (`ct`, `mt`, `rt`).
- Dual-compatible `ksu.exec` bridge (callback name & function callback) and offline single-file HTML/CSS/JS architecture.
