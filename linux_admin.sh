#!/bin/bash
sys_info() {
	echo -e ""
	echo -e "${GREEN}"
	echo -e "          SYSTEM INFORNATION          "
	echo -e "--------------------------------------"
	echo -e "Hostname  : $(hostname)"
	echo -e "User      : $(whoami)"
	echo -e "Kernel    : $(uname -r | cut -d "-" -f1)"
	echo -e "CPU       : $(lscpu -e=modelname | tail -n1)"
	echo -e "RAM       : $(free -h | awk 'NR==2 {print $2" / "$3}')"
	echo -e "Disk      : $(df -h / | awk 'NR==2 {print $5}')"
	echo -e "Uptime    : $(uptime -p | sed 's/up //')${NC}"

	echo ""
	read -n 1 -r -p "Press any key to return..."
}
file_mang() {

	while true; do

		echo -e ""
		echo -e "${YELLOW}"
		echo -e "┌────────────────────────────────────────────┐"
		echo -e "│                FILE MANAGER                │"
		echo -e "├────────────────────────────────────────────┤"
		echo -e "│  1. List files                             │"
		echo -e "│  2. Create directory                       │"
		echo -e "│  3. Create file                            │"
		echo -e "│  4. Delete directory                       │"
		echo -e "│  5. Delete file                            │"
		echo -e "│  0. Back                                   │"
		echo -e "└────────────────────────────────────────────┘${NC}"

		read -r -p "choose from 0 to 5  :  " choice

		case $choice in
		0)
			break
			;;
		1)
			read -p "Enter path (for this directory press enter) : " path

			#first character
			if [ "${path:0:1}" = "~" ]; then
				path="$HOME${path:1}"
			fi

			if [ -z "$path" ]; then
				ls -l

			elif [ -d "$path" ]; then
				ls -l "$path"

			else
				echo -e "${RED}Directory does not exist${NC}"

			fi
			echo ""
			read -n 1 -r -p "Press any key to return..."
			;;

		2)
			read -p "Enter path (for this directory press enter) : " path

			if [ "${path:0:1}" = "~" ]; then
				path="$HOME${path:1}"
			fi

			if [ -z "$path" ]; then
				path="."
			fi

			if [ ! -d "$path" ]; then
				echo -e "${RED}Directory does not exist${NC}"
			else
				read -p "Enter directory name : " dir

				if [ -d "$path/$dir" ]; then
					echo -e "${RED}File already exist${NC}"
				else
					mkdir "$path/$dir"

					if [ $? -eq 0 ]; then
						echo -e "${GREEN}Directory created successfully${NC}"
					else
						echo -e "${RED}Permission denied or invalid directory name${NC}"
					fi
				fi
			fi

			echo ""
			read -n 1 -r -p "Press any key to return..."
			;;

		3)
			read -p "Enter path (for this directory press enter) : " path

			if [ "${path:0:1}" = "~" ]; then
				path="$HOME${path:1}"
			fi

			if [ -z "$path" ]; then
				path="."
			fi

			if [ ! -d "$path" ]; then
				echo -e "${RED}Directory does not exist${NC}"
			else
				read -p "Enter file name : " filename

				if [ -e "$path/$filename" ]; then
					echo -e "${RED}File already exist${NC}"
				else
					touch "$path/$filename"

					if [ $? -eq 0 ]; then
						echo -e "${GREEN}File created successfully${NC}"
					else
						echo -e "${RED}Permission denied or invalid file name${NC}"
					fi
				fi
			fi

			echo ""
			read -n 1 -r -p "Press any key to return..."
			;;
		4)
			read -p "Enter path (for this directory press enter) : " path

			if [ "${path:0:1}" = "~" ]; then
				path="$HOME${path:1}"
			fi

			if [ -z "$path" ]; then
				path="."
			fi

			if [ ! -d "$path" ]; then
				echo -e "${RED}Directory does not exist${NC}"
			else
				read -p "Enter directory name : " dir

				if [ -d "$path/$dir" ]; then
					rmdir "$path/$dir"
					if [ $? -eq 0 ]; then
						echo -e "${GREEN}Directory delted successfully${NC}"
					else
						echo -e "${RED}Permission denied or directory is not empty${NC}"
					fi

				else
					echo -e "${RED}Directory does not exist${NC}"
				fi
			fi

			echo ""
			read -n 1 -r -p "Press any key to return..."
			;;
		5)
			read -p "Enter path (for this directory press enter) : " path

			if [ "${path:0:1}" = "~" ]; then
				path="$HOME${path:1}"
			fi

			if [ -z "$path" ]; then
				path="."
			fi

			if [ ! -d "$path" ]; then
				echo -e "${RED}Directory does not exist${NC}"
			else
				read -p "Enter file name : " filename

				if [ -f "$path/$filename" ]; then
					rm "$path/$filename"
					if [ $? -eq 0 ]; then
						echo -e "${GREEN}File delted successfully${NC}"
					else
						echo -e "${RED}Permission denied${NC}"
					fi

				else
					echo -e "${RED}File does not exist${NC}"
				fi
			fi

			echo ""
			read -n 1 -r -p "Press any key to return..."
			;;
		*)
			echo "Invalid option"
			;;
		esac

	done
}
permi_ch() {

	echo -e ""
	read -p "Enter file/directory path (for this directory press enter): " path

	if [ "${path:0:1}" = "~" ]; then
		path="$HOME${path:1}"
	fi

	if [ -z "$path" ]; then
		path="."
	fi
	if [ ! -e "$path" ]; then
		echo -e "${RED}Error: Path does not exist${NC}"
		echo ""
		read -n 1 -r -p "Press any key to return..."
		exit 1
	fi
	permission=$(ls -ld "$path")

	owner="${permission:1:3}"
	group="${permission:4:3}"
	other="${permission:7:3}"

	if [ "${other:1:1}" = "w" ]; then
		security="${RED}POOR (World Writabel)${NC}"
	else
		security="${GREEN}GOOD${NC}"
	fi

	echo -e "${CYAN}"
	echo -e "          Permission Checker          "
	echo -e "--------------------------------------"
	echo -e "Owner     : $owner"
	echo -e "Group     : $group"
	echo -e "Other     : $other"
	echo -e ""
	echo -e "Security: $security"
	echo -e ""
	echo ""

	read -n 1 -r -p "Press any key to return..."

}
log() {
	echo -e ""
	read -r -p "Enter keyword to search: " word
	read -r -p "Enter how many lines: " line

	echo -e "${BLUE}"
	echo -e "             LOG ANALYZER             "
	echo -e "--------------------------------------"
	echo -e "Keyword            : $word"
	echo -e ""
	echo -e "Matching lines (Last $line) :${NC} "

	grep -i --color=always "$word" /var/log/syslog | tail -n "$line"

	echo -e "${BLUE}"
	echo -e "Total line matches: $(grep -i "$word" /var/log/syslog | tail -n "$line" | wc -l)"
	echo -e "${NC}"

	read -n 1 -r -p "Press any key to return..."
}
process_mon() {

	while true; do
		echo -e ""
		echo -e "${ORANGE}"
		echo -e "┌────────────────────────────────────────────┐"
		echo -e "│               PROCESS MONITOR              │"
		echo -e "├────────────────────────────────────────────┤"
		echo -e "│  1. Show running processes                 │"
		echo -e "│  2. Search for a process                   │"
		echo -e "│  3. Show top processes                     │"
		echo -e "│  0. Back                                   │"
		echo -e "└────────────────────────────────────────────┘${NC}"

		read -r -p "choose from 0 to 6   :  " choice

		case $choice in

		1)
			ps -eo user,pid,%cpu,%mem,comm | cat
			echo ""
			read -n 1 -r -p "Press any key to return..."
			;;

		2)
			read -p "Enter process name: " process
			ps -eo user,pid,%cpu,%mem,comm | grep -i "$process"
			echo ""
			read -n 1 -r -p "Press any key to return..."
			;;

		3)
			ps -eo user,pid,%cpu,%mem,comm --sort=-%cpu | head -10
			echo ""
			read -n 1 -r -p "Press any key to return..."
			;;

		0)
			break
			;;

		*)
			echo "Invalid choice."
			echo ""
			read -n 1 -r -p "Press any key to return..."
			;;
		esac
	done
}

genrate_report() {

	mkdir -p reports

	report="reports/system_report.txt"

	echo "========================================" >"$report"
	echo "          LINUX ADMIN REPORT            " >>"$report"
	echo "========================================" >>"$report"

	echo "" >>"$report"
	echo "SYSTEM INFORMATION" >>"$report"
	echo "----------------------------------------" >>"$report"
	echo "Hostname  : $(hostname)" >>"$report"
	echo "User      : $(whoami)" >>"$report"
	echo "Kernel    : $(uname -r | cut -d "-" -f1)" >>"$report"
	echo "CPU       : $(lscpu -e=modelname | tail -n1)" >>"$report"
	echo "RAM       : $(free -h | awk 'NR==2 {print $2" / "$3}')" >>"$report"
	echo "Disk      : $(df -h / | awk 'NR==2 {print $5}')" >>"$report"
	echo "Uptime    : $(uptime -p | sed 's/up //')" >>"$report"

	echo "" >>"$report"
	echo "CURRENT DIRECTORY" >>"$report"
	echo "----------------------------------------" >>"$report"
	ls -l >>"$report"

	echo "" >>"$report"
	echo "PERMISSIONS" >>"$report"
	echo "----------------------------------------" >>"$report"
	permission=$(ls -ld ".")
	echo "$permission" >>"$report"

	echo "" >>"$report"
	echo "TOP PROCESSES" >>"$report"
	echo "----------------------------------------" >>"$report"
	ps -eo user,pid,%cpu,%mem,comm --sort=-%cpu | head -6 >>"$report"

	echo "" >>"$report"
	echo "LOG ANALYSIS" >>"$report"
	echo "----------------------------------------" >>"$report"
	echo "Recent errors:" >>"$report"
	grep -i "error" /var/log/syslog | tail -5 >>"$report"

	echo "" >>"$report"
	echo "========================================" >>"$report"
	echo "Report generated successfully." >>"$report"

	echo ""
	echo -e "${GREEN}Report generated successfully!${NC}"
	echo "Location: $report"
	echo ""

	read -n 1 -r -p "Press any key to return..."
}

RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
CYAN='\033[1;36m'
ORANGE='\033[1;38;5;208m'
CRIMSON='\033[1;38;5;124m'
NC='\033[0m'

while true; do

	echo ""
	echo "┌─────────────────────────────────────────────┐"
	echo -e "│            ${RED}LINUX ADMIN DASHBOARD${NC}            │"
	echo "├─────────────────────────────────────────────┤"
	echo -e "│  ${GREEN}1. System Information${NC}                      │"
	echo -e "│  ${YELLOW}2. File Manager  ${NC}                          │"
	echo -e "│  ${CYAN}3. Permission Checker${NC}                      │"
	echo -e "│  ${BLUE}4. Log Analyzer${NC}                            │"
	echo -e "│  ${ORANGE}5. Process Monitor${NC}                         │"
	echo -e "│  ${CRIMSON}6. Generate Report${NC}                         │"
	echo "│  0. Exit                                    │"
	echo "└─────────────────────────────────────────────┘"

	read -r -p "choose from 0 to 6   :  " choice

	case $choice in
	0)
		break
		;;
	1)
		sys_info
		;;

	2)
		file_mang
		;;
	3)
		permi_ch
		;;
	4)
		log
		;;
	5)
		process_mon
		;;
	6)
		genrate_report
		;;
	*)
		echo "Invalid option"
		;;
	esac

done
