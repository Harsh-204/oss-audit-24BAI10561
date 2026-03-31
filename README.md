# Open Source Software Audit — Git
### CSA2001 | Shell Scripting Lab Assignment

---

| | |
|:--|:--|
| **Student Name** | Harsh Sahu |
| **Registration Number** | 24BAI10561 |
| **Course** | Open Source Software (CSA2001) |
| **Institution** | VIT Bhopal University |
| **Software Audited** | Git |
| **License** | GNU General Public License v2 (GPL v2) |

---

## About This Project

This lab project is part of the **Open Source Software** course at VIT Bhopal. The task was to pick one significant open-source tool and study it in depth — its history, its license, how it behaves on a Linux system, and what it means for software freedom.

I chose **Git** because it is a great example of how open-source projects are born out of necessity. Linus Torvalds created it in 2005 in roughly ten days when the Linux kernel team lost access to their version control system. Today, Git is the most widely used version control tool in the world and is licensed under GPL v2 — which means anyone can read it, modify it, and distribute their changes as long as they keep it open.

This repository contains **five Bash shell scripts** that audit Git on a Linux system, demonstrate various shell scripting techniques, and reflect on the philosophy of open-source software.

---

## Repository Structure

```
oss-audit-24BAI10561/
│
├── README.md                        ← You are here
├── script1_system_identity.sh       ← System info report
├── script2_package_inspector.sh     ← Package check & FOSS background
├── script3_disk_auditor.sh          ← Directory permissions auditor
├── script4_log_analyzer.sh          ← Log file keyword searcher
└── script5_manifesto_generator.sh   ← Interactive manifesto creator
```

---

## Script Details

### Script 1 — System Identity Report
**File:** `script1_system_identity.sh`

This script collects basic information about the running Linux system — the distribution, kernel version, current user, home directory, uptime, and current date. It also checks whether Git is installed and prints a note about the Linux kernel's GPL v2 license.

**Concepts used:** Command substitution, environment variables, `if-else` conditions, `lsb_release`, `uname`, `whoami`, `uptime`

---

### Script 2 — FOSS Package Inspector
**File:** `script2_package_inspector.sh`

This script checks whether a given package (`git` by default) is installed on the system using `dpkg`. If found, it prints the version, maintainer, and binary path. If not found, it suggests the install command. It also uses a `case` statement to print a historical background of the chosen package.

**Concepts used:** `dpkg`, `grep`, `which`, `case` statement, `if-else` conditions

---

### Script 3 — Disk and Permission Auditor
**File:** `script3_disk_auditor.sh`

This script loops over a list of important Linux directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`) and prints their permissions, owner, group, and disk usage. It also checks whether the user has a `.gitconfig` file set up and displays its contents if found.

**Concepts used:** `for` loop, arrays, `ls -ld`, `awk`, `du -sh`, `if-else` with file checks (`-d`, `-f`)

---

### Script 4 — Log File Analyzer
**File:** `script4_log_analyzer.sh`

This script accepts a log file path and a search keyword as command-line arguments. It reads the file line by line using a `while` loop, counts how many lines match the keyword, and prints each matching line with a counter. Basic input validation is also included.

**Concepts used:** Command-line arguments (`$1`, `$2`), `while read` loop, `grep`, `tail`, input validation, `exit` codes

**Usage:**
```bash
./script4_log_analyzer.sh /var/log/syslog error
./script4_log_analyzer.sh /var/log/syslog kernel
```

---

### Script 5 — Open Source Manifesto Generator
**File:** `script5_manifesto_generator.sh`

This is an interactive script that asks the user three questions using `read`. Based on their answers, it assembles a short personal "open source manifesto" and saves it to a `.txt` file. The file is then printed back to the terminal for confirmation.

**Concepts used:** `read -p`, string interpolation, file redirection (`>`), command block `{ }`, `cat`, `whoami`, `date`

---

## Getting Started

### Requirements
- Ubuntu 22.04 LTS or any Debian-based Linux system
- Git installed (or it will just report "not found")

To install Git if it's missing:
```bash
sudo apt update && sudo apt install git -y
```

### Step 1 — Clone or Download the Repository
```bash
git clone https://github.com/HarshSahu-git/oss-audit-24BAI10561.git
cd oss-audit-24BAI10561
```

### Step 2 — Make the Scripts Executable
```bash
chmod +x *.sh
```

### Step 3 — Run Each Script

```bash
# Script 1: System info
./script1_system_identity.sh

# Script 2: Package inspection
./script2_package_inspector.sh

# Script 3: Disk and permissions audit
./script3_disk_auditor.sh

# Script 4: Log file analysis (pass the log file and keyword)
./script4_log_analyzer.sh /var/log/syslog error

# Script 5: Manifesto generator (interactive)
./script5_manifesto_generator.sh
```

---

## Environment Tested On

| Property | Value |
|:--|:--|
| OS | Ubuntu 22.04.3 LTS |
| Shell | Bash 5.1.16 |
| Git Version | git version 2.34.1 |
| Kernel | 5.15.0-91-generic |

---

## Key Learning Outcomes

Through this project I explored:

- How Git's development model and GPL v2 license differ from commercial software
- How to inspect and audit a Linux system using only built-in shell commands
- How to write clean, readable Bash scripts using loops, conditionals, and user input
- How open-source licensing works in practice, and why it matters

---

## Notes

- Script 4 may require `sudo` to read restricted log files like `/var/log/auth.log`
- Script 5 will create a `manifesto_[username].txt` file in the current directory
- All scripts contain inline comments explaining each step for easy understanding

---

*Submitted by **Harsh Sahu** (24BAI10561) | VIT Bhopal University*
