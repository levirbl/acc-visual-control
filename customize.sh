#!/system/bin/sh
SKIPUNZIP=0

ui_print "========================================"
ui_print "  ACC Visual Control (WebUI) v2.4.1"
ui_print "  PT / EN / ES / RU / ZH / ID"
ui_print "========================================"

if [ "${KSU:-false}" = "true" ]; then
  ui_print "- Manager: KernelSU / KernelSU Next"
elif [ "${APATCH:-false}" = "true" ]; then
  ui_print "- Manager: APatch"
else
  ui_print "- Manager: Magisk"
  ui_print "  Tip: on Magisk, open the WebUI using"
  ui_print "  KsuWebUI Standalone or MMRL."
fi

if [ -d "/data/adb/modules/acc" ] || [ -x "/dev/.vr25/acc/acc" ] || [ -x "/data/adb/vr25/acc/acc.sh" ]; then
  ui_print "- ACC (VR25) detected!"
else
  ui_print "! Notice: ACC (VR25) module not detected."
  ui_print "  Install ACC so the WebUI can control charging."
fi

set_perm_recursive "$MODPATH" 0 0 0755 0644

ui_print "- Done (WebUI-only, zero system changes)."
