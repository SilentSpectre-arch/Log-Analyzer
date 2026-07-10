# Log Analyzer

A Bash script taht analyzes Linux system logs using `journalctl` and provides useful security and system activity statistics

## Features

- Display successful login count
- Display failed login count
- Show sudo usage count
- Display error messages count
- Display critical messages count
- Display alert messages count
- Display emergency messages count
- Display warning messages count
- Show top 5 most frequent IP address
- Generate a complete system log report
- Save the report to a text file

## Usage

````bash
chmod 755 log-analyzer.sh
sudo ./log-analyzer.sh
````

> **Note:** `sudo` is recommended because reading the system journal usually requires elevated privileges.

## Example Output

````text
=======================================
        System log analyzer report 
=======================================
Generated: Fri Jul 10 08:10:17 PM +0330 2026
Successfull Logins: 1031
Failed Logins: 45
Sudo usage: 1031
Error Messages: 19850
Critical Messages: 6340
Alert Messages: 14
Emergency Messages: 1
Warning Messages: 164768
Top 5 IP Address
--------------------
   1838 192.168.1.108
    368 127.0.0.1
    326 192.168.1.1
    235 194.225.150.25
    125 171.0.0.192
========================================
````

## 📋 Menu

```text
1. Successful Logins
2. Failed Logins
3. Sudo Usage
4. Error Messages
5. Critical Messages
6. Alert Messages
7. Emergency Messages
8. Warning Messages
9. Top 5 IP Addresses
10. Full Report
11. Save Report
0. Exit
```

## Tech Stack

- Bash Shell scripting
- systemd
- Linux Command Line Utilities

## Project Structure

````text 
Log-Analyzer/
|--- log-analyzer.bash
|--- README.md
|--- LICENSE
````

# Notes

- Designed for Linux distributions using **systemd**.
- Uses `journalctl` as the primary log source.
- No external dependencies are required.
- Some information may only be accessible when running with `sudo`.

## Author

Made with ❤️ for Linux system administration, and log analysis.