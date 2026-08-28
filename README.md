# Linux Admin Dashboard

A terminal-based Linux administration dashboard developed using Bash scripting.

The project combines Bash scripting concepts with common Linux commands to provide an interactive menu for performing basic system administration tasks.

## Features

### 1. System Information
Displays important system information such as:
- Hostname
- Current user
- Kernel version
- CPU information
- RAM usage
- Disk usage
- System uptime

### 2. File Manager
Provides basic file and directory management:
- List files
- Create directories
- Create files
- Delete directories
- Delete files

### 3. Permission Checker
Checks the permissions of a file or directory and provides a simple security indication when the item is world-writable.

### 4. Log Analyzer
Allows the user to search /var/log/syslog using a keyword and displays matching log entries.

It also shows the number of matching lines.

### 5. Process Monitor
Provides basic process monitoring:
- Show running processes
- Search for a process
- Display top CPU-consuming processes

### 6. Generate Report
Generates a system administration report containing:
- System information
- Current directory contents
- Permissions
- Top processes
- Recent log errors

The report is saved as:

reports/system_report.txt

## Bash Concepts Used

This project demonstrates several Bash and Linux concepts, including:

- Functions
- while loops
- if conditions
- case statements
- read for user input
- Variables
- Command substitution
- File and directory operations
- Permission checking
- Pipes |
- Output redirection > and >>
- Text-processing commands

## Linux Commands Used

hostname
whoami
uname
lscpu
free
df
uptime
ls
mkdir
touch
rmdir
rm
grep
tail
wc
ps
head
awk
sed
cut

## Requirements

- Linux operating system
- Bash shell

## How to Run

Clone the repository:

git clone https://github.com/kamel1knight/terminal_linux_admin_dashboard.git

Enter the project directory:
cd terminal_linux_admin_dashboard

Make the script executable:

chmod +x linux_admin.sh

Run the dashboard:

./linux_admin.sh

## Project Structure

linux-admin-dashboard/
├── linux_admin.sh
├── README.md
├── presentation.pptx
└── reports/
    └── system_report.txt

## Project Goal

The goal of this project is to demonstrate how Bash scripting and Linux commands can be combined to create a practical and interactive terminal-based administration tool.

## Author

Kamel Mahamid

University Project — Summer Semester
