# Automated, Hardened & Monitored Ubuntu Server Lab

A portfolio-ready Ubuntu (WSL2 lab + production notes) project demonstrating Linux system administration: service setup, hardening, backups, monitoring, and automation.

## Problem It Solves
- **Unpatched/inconsistent servers**: documented package baseline and repeatable setup reduce drift and exposure.
- **Unauthorized access/brute force**: UFW + Fail2ban + SSH hardening reduce attack surface.
- **Data loss**: automated MariaDB + web backups with 7-day retention protect against mistakes and failures.
- **Silent outages**: health checks surface service/HTTP/disk/RAM issues before users notice.

## Environment
- Tested on **Ubuntu 24.04 LTS** inside **WSL2** (Windows).
- WSL2-safe: no Windows files touched; project lives in `~/linux-admin-lab/`.
- SSH/UFW production commands are documented; apply network-hardening on cloud/VM targets.

## Structure
```
~/linux-admin-lab/
├── scripts/
│   ├── backup.sh
│   └── health_check.sh
├── docs/
│   └── setup-and-hardening.md
├── backups/          # generated backup artifacts (gitignored)
└── README.md
```

## Quick Start (WSL2)
```bash
# Phase 0
ps -p 1 -o comm=                      # expect: systemd
mkdir -p ~/linux-admin-lab/{scripts,docs,backups}

# Phase 1 (requires sudo)
sudo apt update
sudo apt install -y nginx mariadb-server ufw fail2ban rsync curl

# Phase 3-5
# See docs/setup-and-hardening.md for commands
~/linux-admin-lab/scripts/backup.sh
~/linux-admin-lab/scripts/health_check.sh
```

## Scripts
- `scripts/backup.sh`: dumps MariaDB (`company_db`), archives `/var/www/html/`, deletes backups older than 7 days. Supports env vars: `DB_NAME`, `BACKUP_DIR`, `WEB_SRC`, `RETENTION_DAYS`.
- `scripts/health_check.sh`: checks `nginx`/`mariadb`/`fail2ban`, HTTP 200, failed systemd units, RAM, disk usage.

## Security & Hardening (Production Notes)
- UFW: deny incoming by default, allow OpenSSH + Nginx.
- Fail2ban: SSH jail with sane `maxretry`/`bantime`.
- SSH: `PermitRootLogin no`, `PasswordAuthentication no` (use keys). Test with a second session.

## HCIA-openEuler / Linux Admin Skills Demonstrated
- Linux service management (`systemctl`), package management, and troubleshooting.
- Web/DB stack deployment (Nginx + MariaDB).
- Security hardening (UFW, Fail2ban, SSH best practices).
- Bash automation, cron scheduling, backup/retention, health monitoring.

## LinkedIn Post (copy/paste)
Built an "Automated, Hardened & Monitored Ubuntu Server Lab" on Ubuntu (WSL2) to practice real Linux admin workflows. ✅ Nginx + MariaDB stack ✅ UFW/Fail2ban/SSH hardening (production-documented) ✅ Bash backup automation with 7-day retention + cron ✅ Health-check script for services, HTTP 200, RAM/disk/systemd failures. Ties directly to my HCIA-openEuler learning path. #Linux #SysAdmin #Ubuntu #OpenEuler #DevOps #Bash

## CV Bullets
- Built an Ubuntu Linux server lab (Nginx + MariaDB) with documented hardening (UFW, Fail2ban, SSH key-only auth) and WSL2-safe testing practices.
- Automated MariaDB/web backups via Bash (`set -euo pipefail`), tar/mariadb-dump, 7-day retention, and cron scheduling.
- Developed a health-check script to monitor service states, HTTP availability, failed systemd units, RAM, and disk thresholds.
