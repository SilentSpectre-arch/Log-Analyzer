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


while true
do
	echo "1. Successfull Logins"
	echo
	
	echo "2. Failed Logins"
	echo

	echo "3. Sudo usage"
	echo

	echo "4. Error Messages"
	echo

	echo "5. Critical Messages"
	echo

	echo "6. Alert Messages"
	echo

	echo "7. Emergency Messages"
	echo

	echo "8. Warning Messages"
	echo

	echo "9. Top 5 IP Address"
	echo

	echo "10. Full report"
	echo

	echo "11. Save report"
	echo

	echo "0. Exit"
	echo 

	read -p "Select an option:" choice

	case $choice in
		1)
			echo
			echo "Successfull logins: $(login_success)"
			exit 0
			;;
		
		2)
			echo
			echo "Failed logins: $(login_failed)"
			exit 0
			;;
		
		3)
			echo
			echo "Sudo usage: $(sudo_count)"
			exit 0
			;;
		
		4)
			echo
			echo "Error Messages: $(error_count)"
			exit 0
			;;
		5)
			echo
			echo "Critical Messages: $(crit_count)"
			exit 0
			;;
		
		6)
			echo
			echo "Alert Messages: $(alert_count)"
			exit 0
			;;
		
		7)
			echo
			echo "Emergency Messages: $(emerg_count)"
			exit 0
			;;
		
		8) 
			echo
			echo "Warning Messages: $(warning_count)"
			exit 0
			;;
		
		9)
			echo
			top_ips
			exit 0
			;;
		
		10)
			echo
			full_report
			exit 0
			;;

		11)
			echo
			full_report > report.txt
			echo
			echo "Report saved to report.txt"
			exit 0
			;;

		0)
			echo "Goodbye"
			exit 0
			;;
		
		*)
			echo "Invalid option!!"
			echo "Try again!!"
			;;
		
	esac

done
