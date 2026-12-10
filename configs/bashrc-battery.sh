battery_status() {
	if [ -f /sys/class/power_supply/BAT0/capacity ]; then
		echo "[BAT $(cat /sys/class/power_supply/BAT0/capacity)% $(cat /sys/class/power_supply/BAT0/status)]"
	fi
--
PS1='$(battery_status) '"$PS1"
