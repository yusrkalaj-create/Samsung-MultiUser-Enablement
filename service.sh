#!/system/bin/sh
# Reapply properties during late boot as a fallback.
/data/adb/ksu/bin/resetprop fw.max_users 4
/data/adb/ksu/bin/resetprop fw.show_multiuserui true
