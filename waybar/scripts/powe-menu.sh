#!/bin/bash

# القائمة مع الأيقونات
options=" Shutdown\n Reboot\n Suspend\n Hibernate\n Lock"

# اختيار من Fuzzel
chosen=$(echo -e "$options" | fuzzel --dmenu --prompt "")

# شيل الأيقونة وخد النص بس
profile=$(echo "$chosen" | awk '{for(i=2;i<=NF;i++) printf $i " "; print ""}' | sed 's/ $//')

# تنفيذ الأمر حسب الاختيار
case "$profile" in
    "Shutdown") systemctl poweroff ;;
    "Reboot") systemctl reboot ;;
    "Suspend") systemctl suspend ;;
    "Hibernate") systemctl hibernate ;;
    "Lock") loginctl lock-session ;;
    *) exit 1 ;;
esac

