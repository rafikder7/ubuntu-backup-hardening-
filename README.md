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

- UFW: deny incoming by default, allow OpenSSH + Nginx.
- Fail2ban: SSH jail with sane `maxretry`/`bantime`.
- SSH: `PermitRootLogin no`, `PasswordAuthentication no` (use keys). Test with a second session.

