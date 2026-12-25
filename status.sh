#!/bin/sh

interval=1

cpu_usage() {
    read -r _ user nice system idle iowait irq softirq steal _ < /proc/stat

    prev_idle=$((idle + iowait))
    prev_total=$((user + nice + system + idle + iowait + irq + softirq + steal))

    sleep 0.5

    read -r _ user nice system idle iowait irq softirq steal _ < /proc/stat

    idle_now=$((idle + iowait))
    total_now=$((user + nice + system + idle + iowait + irq + softirq + steal))

    idle_delta=$((idle_now - prev_idle))
    total_delta=$((total_now - prev_total))

    if [ "$total_delta" -eq 0 ]; then
        echo "0"
    else
        awk "BEGIN {printf \"%.0f\", (1 - $idle_delta / $total_delta) * 100}"
    fi
}

ram_used() {
    awk '
        /MemTotal:/ { total = $2 }
        /MemAvailable:/ { available = $2 }
        END {
            if (total > 0 && available >= 0)
                printf "%.1fG", (total - available) / 1048576
            else
                print "n/a"
        }
    ' /proc/meminfo
}

uptime_fmt() {
    awk '{
        seconds = int($1)
        days = int(seconds / 86400)
        hours = int((seconds % 86400) / 3600)
        minutes = int((seconds % 3600) / 60)

        if (days > 0)
            printf "%dd %dh", days, hours
        else if (hours > 0)
            printf "%dh %dm", hours, minutes
        else
            printf "%dm", minutes
    }' /proc/uptime
}

temperature() {
    for f in /sys/class/hwmon/hwmon*/temp1_input; do
        if [ -r "$f" ]; then
            temp=$(cat "$f")
            echo "$((temp / 1000))°C"
            return
        fi
    done
    echo "n/a"
}

printf '{"version":1}\n[\n[]'

while true; do
    TIME=$(date '+%H:%M')
    RAM=$(ram_used)
    CPU=$(cpu_usage)
    UPTIME=$(uptime_fmt)
    TEMP=$(temperature)

    printf ',['
    printf '{"full_text":"[   %s ]","color":"#f38ba8","background":"#11111b"},' "$TIME"
    printf '{"full_text":"[   %s ]","color":"#f38ba8","background":"#11111b"},' "$RAM"
    printf '{"full_text":"[   %s%% ]","color":"#f38ba8","background":"#11111b"},' "$CPU"
    printf '{"full_text":"[   %s ]","color":"#f38ba8","background":"#11111b"},' "$UPTIME"
    printf '{"full_text":"[   %s ]","color":"#f38ba8","background":"#11111b"}' "$TEMP"
    printf ']'

    sleep "$interval"
done
