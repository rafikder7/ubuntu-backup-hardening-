# Sample Output

## backup.sh
```text
Backup OK: 2026-12-19_02-00-01
DB:  /home/rafik77/linux-admin-lab/backups/db_company_db_2026-12-19_02-00-01.sql
WEB: /home/rafik77/linux-admin-lab/backups/web_2026-12-19_02-00-01.tar.gz
```

## health_check.sh
```text
=== Health Check: 2026-12-19T02:10:00+00:00 ===
[OK] nginx: active
[OK] mariadb: active
[OK] fail2ban: active
[OK] HTTP http://localhost -> 200
[OK] No failed systemd units
=== RAM ===
               total        used        free      shared  buff/cache   available
Mem:           7.7Gi       1.2Gi       5.8Gi        20Mi       900Mi       6.3Gi
=== Disk ===
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G   12G  944G   2% /
[OK] Disk usage 2%
```

> Replace with real outputs/screenshots from your WSL2 run for best portfolio impact.
