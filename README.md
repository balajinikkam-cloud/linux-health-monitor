# Linux Health Monitor

![Shell](https://img.shields.io/badge/Shell-Scripting-green)
![Platform](https://img.shields.io/badge/Platform-Mac%2FLinux-blue)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen)

## About
A shell script that monitors system health in real time and logs results automatically.  
Simulates real Production Support and L1/L2 Application Support tasks.

**Author:** Balaji Nikkam  
**Tool:** Mac Terminal (Bash/Zsh)

---

## Features
| Check | Threshold | Action |
|-------|-----------|--------|
| CPU Usage | > 80% | ⚠️ Alert printed |
| Memory Usage | > 75% | ⚠️ Alert printed |
| Disk Usage | > 90% | ⚠️ Alert printed |
| Auto Logging | Every run | Saved to health_log.txt |

---

## How to Run
```bash
# Give permission
chmod +x health_monitor.sh

# Run the script
./health_monitor.sh

# View the log
cat health_log.txt
