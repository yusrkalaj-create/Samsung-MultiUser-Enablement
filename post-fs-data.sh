#!/system/bin/sh
# Reapply Samsung multi-user framework properties early during boot.
/data/adb/ksu/bin/resetprop fw.max_users 4
/data/adb/ksu/bin/resetprop fw.show_multiuserui true
