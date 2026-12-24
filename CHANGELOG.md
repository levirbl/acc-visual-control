# Changelog

All notable changes to **ACC Visual Control (WebUI)** are documented in this file.

## [v2.5] - 2026-12-24
### Added
- **`current_workaround` toggle in Advanced tab (all 6 languages)**: lets users enable ACC's `current_workaround=true` (`battery/*`-only current control) in 1 tap. When turning it on, the WebUI safely trims `ch-curr-ctrl-files` to `battery/*` and clears stale MediaTek `charger_gl/input_current` AICR caps before `accd --init`, preventing slow 1.5A charging locks and avoiding unsafe charger nodes on MediaTek/Xiaomi/multi-charger devices.
- **Expanded Diagnostics (`acc-diagnostico.txt`)**: now includes `ch-curr-ctrl-files`, `/sys/kernel/debug/pmic-votable/CHARGER_FCC` & `CHARGER_ICL` voter statuses (immediately surfacing kernel overrides like `FG_I2C_VOTER`), `charger_gl/input_current`, `cp_master/cp_vbus` & `cp_ibus`, `bms/i2c_error_count`, and live permissions/values of key charger control nodes.

### Fixed
- **Zero-disconnect PD/PPS Charge Pump exit for Instant Idle / Bypass**: on parallel Charge Pump devices (`cp_master`, `cp_slave`, `mtk-mst-div-chg`, `pd_cp_manager`, `pd_cp_manager_gl`), Instant Idle / Bypass now lowers `battery/constant_charge_current` (`SIC_VOTER`) to `500000` µA first and waits up to 4 s for a clean `PDM_SM_HOLD` exit (`cp_ibus < 50 mA`, `cp_vbus < 6000 mV`) before ever falling back to `usb/input_suspend`, eliminating USB reconnect flashes.
- **Instant Idle / Bypass cooldown restore bug (`ccc_orig`)**: reads the true boot default of `battery/constant_charge_current` from `ch-curr-ctrl-files` before falling back to the live sysfs value, preventing Bypass activation during `cooldownCurrent` from saving a low temporary limit (e.g. `1000 mA`) as the restore value.
- **Safe switch, permission (`0644`), and stale MediaTek AICR recovery (`unlock_stale_limits`)**: `reset_all_switches_on()`, `disableBypassMode()`, and switch handoffs now cleanly unlock `0444` charger nodes, clear stale `input_suspend=1`, `current_cmd=0 1`, and `en_power_path=0`, skip redundant `flip_sw_spec on` writes, and restore stuck positive MediaTek `mtk-master-charger/input_current_limit` / `constant_charge_current_max` caps back to stock unlimited (`-1`) when no `maxChargingCurrent` limit is configured.

## [v2.4.2] - 2026-12-19
### Fixed
- **Zero-stutter Instant Idle / Bypass mode (PD/PPS + gaming stability)**:
  - Direction-aware current leak check (`is_real_charging`, `300 mA` threshold) using real charging polarity — completely ignores momentary gaming discharge peaks (`+mA`) so there are zero charging/discharging popups and zero FPS drops during matches.
  - One-shot `usb/input_suspend` Charge Pump handoff (`drop_pps_cp_once`) restricted exclusively to parallel Charge Pump hardware (`cp_master`, `cp_slave`, `mtk-mst-div-chg`, `pd_cp_manager`) at initial activation — never pulsed during steady-state gameplay.
  - Fast unplug auto-restore (~4s instead of ~12s) and MediaTek `mtk-gauge/online` false-positive exclusion across `fastLiveTick`, `acc -i` parser, and Bypass watchdog.
  - Unlocks `ch-curr-ctrl-files` (`chmod 0644`) before switching to avoid `cooldownCurrent` / `mcc` lock conflicts.
- **Broad multi-OEM compatibility (~95%+ of Idle-capable Android devices)**:
  - Resolves relative `/sys/class/power_supply/` reference values (e.g. `battery/capacity`, `battery/charge_control_limit_max`, `battery/num_system_temp_levels`) used by Google Pixel, ASUS, LG, and Qualcomm ACC switches.
  - Reads ACC's detected `ampFactor_` and `_DPOL` directly from `/dev/.vr25/acc/.batt-interface.sh` for accurate `mA` vs `µA` scaling and `+`/`-` polarity on Samsung Exynos and older kernels even when activating from `0.00A` Idle.
  - Uses configured `chargingSwitch` from `config.txt` (and re-reads switch after `acc -d` in fallback mode) so first-time users who have not run `acc -t` still get full watchdog & fast unplug protection.
  - Displays `⚡ Instant Idle / Bypass` cleanly in the top header subtitle while Bypass is active.

## [v2.4.1] - 2026-12-18
### Added
- **1-Tap Instant Idle / Bypass mode (`Home` tab + top status banner)**: immediately puts the phone into true Battery Idle (`0.00A`, running directly from the charger) at **any** battery percentage by auto-selecting a verified `[i]` Idle switch from `working-switches.log`, running a lightweight zero-fork watchdog against thermal daemons (e.g. `mi_thermald`), and restoring normal charging + `accd` cleanly via the **▶ Return** button or automatically after unplugging.
- **Configurable fast live telemetry refresh (`1s` / `2s` / `5s` / `10s`)**: hybrid zero-fork `/sys/class/power_supply/` reader (~25 ms per tick) updating battery level, charging/Idle status, temperature (`0.1°C` precision), current, voltage, power, and the 45-point SVG sparkline in real time (default `2s`, saved in `localStorage`, automatically paused when hidden) while keeping full ACC config/daemon sync lightweight every `12s`.
- **Offline KernelSU Next / MMRL module card banner (`banner.jpg`)**: added `banner=banner.jpg` in `module.prop` with custom dark neon artwork bundled inside the module ZIP (ignored harmlessly on Magisk/APatch).

### Fixed
- **Clean charging switch handoff**: changing the charging switch now runs `acc -e` before applying the new switch and restarts `accd`, preventing previously locked (`0444`) switches from conflicting with the new one and causing Charge/Discharge oscillation.

## [v2.4] - 2026-12-17
### Fixed
- **Cooldown `cch=0 cp=10` loop / charger flapping at `cooldown_temp`**: presets and continuous cooldown now pass clean empty `cch= cp=` assignments (and disabling Cooldown clears `cc=101 cdc= cch= cp=`), preventing `accd` from looping `disable_charging` (10s) / `enable_charging` (0s) when `cooldownCurrent` is empty or spiking current every 10s when `cdc` is set.
- **Dangerous/incorrect `reboot_resume` and `off_mid` labels (all 6 languages)**: corrected `reboot_resume` with a clear danger warning (it automatically reboots the phone after 60s at `resume_capacity` for broken switches) and fixed `off_mid` to accurately describe keeping charging paused after a reboot/`accd` restart when between `resume_capacity` and `pause_capacity`.
- **One-time charge (`acc -f <cap> -a`) accuracy & unplugged guard**: now reads the real target `pause_capacity` from `/dev/.vr25/acc/.acc-f-config` (accurately displaying `85%`, `90%`, `95%`, or `100% (1x)` on the badge, bar marker, and active button) and warns if tapped while unplugged (where `-a` immediately auto-cancels).
- **Language-independent daemon detection**: checks the actual `acc -D` exit code (`0` = running) instead of matching English `"is running"`, fixing false "daemon stopped" detection when ACC is set to non-English languages.
- **Thermal validation & steppers**: aligned with ACC's internal `mt - rt <= 10` rule, expanded `mt` ceiling to `50°C`, and fixed `stepTemp('st', -1)` jumping upward when `st === mt + 1`.
- **Polling race conditions & background battery savings**: added request sequence tracking (`loadSeq`) + pending refresh queue so `↻` manual refresh and post-save hydrations are never dropped, plus `document.hidden` / `visibilitychange` pausing.
- **Multiple edge cases**: exact active profile matching (including cooldown & temps), `.mcc-read` unplugged guard before applying `mcc`, disabling all inner Cooldown controls when off + `cc < pc` validation, localized `Idle (Bypass)` battery status badge, `Automatic` label when `charging_switch=""`, dynamic temperature colors (`ct`/`mt`), `parseFloat` battery level parsing, avoiding unnecessary `accd` restarts on normal saves, `clearTimeout` cleanup in `ksuExec`, millivolt limit warning, `pbim=no` preservation, and `/data/adb/vr25/acc/acc.sh` fallback in both WebUI and `customize.sh`.

### Added
- **Custom User Profiles**: save, apply, and delete persistent profiles in `/data/adb/vr25/acc-data/webui-profiles.json` (plus 1-tap **Gamer Bypass 60%** template).
- **Real-time Power (W) & Temperature (°C) SVG Sparkline**: zero-dependency live chart inside the Home battery card.
- **Battery Health Card**: kernel `charge_full / charge_full_design` health %, `cycle_count`, and on-demand ACC health estimator (`acc -H <mAh>`).
- **Charging Switch Selector & Tester**: lists verified switches from `working-switches.log` with `[Idle]` / `[Discharge]` badges, supports Automatic or fixed (`--`) mode, and launches background `acc -t` testing with live progress monitoring.
- **Visual `idle_apps` Bypass Manager**: searchable third-party package picker (`pm list packages -3`) with 1-tap chip add/remove to pause charging in Battery Idle while playing games or running heavy apps on power.
- **Timed Pause / Resume Overrides (`30m` / `1h`) & Daemon-Stopped Banner**: detached `setsid` timers that automatically restore `accd` when finished (with active timer banner & 1-tap cancel), plus a prominent warning banner whenever `accd` is stopped.
- **Visual Night Scheduler (`at HH:MM`)**: configure slow night charging start/end times and current using ACC's native scheduler in `config.txt` without touching other custom user scripts.
- **ACC Log Viewer & Full Diagnostics Export**: inspect the latest `accd.log` / `acc.log` lines directly in Advanced and copy or save a complete diagnostics bundle to `Downloads/acc-diagnostico.txt`.

## [v2.3] - 2026-12-14
### Fixed
- **Settings & Advanced auto-refresh overwrite**: separated live telemetry polling (every 10s) from editable form state (`savedState` vs. draft `state`) with dirty-state tracking (`tuningDirty` / `advDirty`), preventing unsaved changes in `Max voltage`, `Max current`, `Auto battery shutdown`, sliders, cooldown, thermal steppers, and Advanced switches from snapping back before tapping Save.
- **`max_charging_voltage` (`mcv`) clamping to `3700 mV` / stalled charging**: replaced `mcv=-`, `mcc=-`, and `cdc=-` with clean empty assignments (`mcv=`, `mcc=`, `cdc=`) and added strict numeric sanitization (`cleanNum()`), preventing ACC from writing literal `(-)` into `config.txt` or clamping `mcv` to `3700 mV` (which caused charging to stall in `idle` around 70–72%).
- **1-Tap Presets (`Daily` / `Slow / Night`)**: now also clear any leftover `mcv=` limit so overnight slow charging reliably reaches the configured `pause_capacity`.

### Improved
- Added localized **Unsaved** (`Não salvo` / `Unsaved` / `Sin guardar` / `Не сохранено` / `未保存` / `Belum disimpan`) indicators and highlighted Save buttons whenever Settings or Advanced options have pending edits.
- Manual `↻` refresh cleanly discards unsaved drafts and re-syncs from ACC; `ksu.exec` command timeout increased to 20s for slower devices.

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
