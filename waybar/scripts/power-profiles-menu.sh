#!/bin/bash

# المنيو مع الأيقونات
options="⚡ performance\n⚖️ balanced\n🌱 power-saver"

# اختار البروفايل من Fuzzel
choice=$(echo -e "$options" | fuzzel --dmenu --prompt "Choose Power Profile:")

# لو فيه اختيار
if [ -n "$choice" ]; then
    # شيل الأيقونة وخد الكلمة بس
    profile=$(echo "$choice" | awk '{print $2}')
    powerprofilesctl set "$profile"
fi

