#!/bin/bash

#=================================
# Log Analyzer(Journalctl)
# ================================

if ! journalctl --no-pager >/dev/null 2>&1;then
	echo "Cannot access system journal."
	echo "Try running with sudo."

	exit 1
fi

login_success() {
	journalctl --no-pager | grep -Ei "Accepted password|session opened" | wc -l
}

login_failed() {
	journalctl --no-pager | grep -Ei "Failed password|authentication failure" | wc -l
}

sudo_count() {
	journalctl _COMM=sudo --no-pager | wc -l
}

error_count() {
	journalctl -p err --no-pager | wc -l
}

crit_count() {
	journalctl -p crit --no-pager | wc -l
}

alert_count() {
	journalctl -p alert --no-pager | wc -l
}

emerg_count() {
	journalctl -p emerg --no-pager | wc -l
}

warning_count() {
	journalctl -p warning --no-pager | wc -l
}

top_ips() {
	journalctl --no-pager | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' | sort | uniq -c | sort -nr | head -5
}

full_report(){
	clear

	echo "======================================="
	echo "	System log analyzer report "
	echo "======================================="

	echo "Generated: $(date)"

	echo "Successfull Logins: $(login_success)"

	echo "Failed Logins: $(login_failed)"

	echo "Sudo usage: $(sudo_count)"

	echo "Error Messages: $(error_count)"

	echo "Critical Messages: $(crit_count)"

	echo "Alert Messages: $(alert_count)"

	echo "Emergency Messages: $(emerg_count)"

	echo "Warning Messages: $(warning_count)"

	echo "Top 5 IP Address"
	echo "--------------------"

	if [ -z "$(top_ips)" ];then
		echo "No IP address found."

	else
		top_ips
	fi

	echo "========================================"
}

full_report




