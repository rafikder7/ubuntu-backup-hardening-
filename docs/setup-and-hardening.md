# Setup & Hardening Notes (WSL2-safe)

## Phase 0 - WSL2 check
```bash
ps -p 1 -o comm=          # expect: systemd
systemctl is-system-running
mkdir -p ~/linux-admin-lab/{scripts,docs,backups}
```

## Phase 1 - Install packages
```bash
sudo apt update
sudo apt install -y nginx mariadb-server ufw fail2ban rsync curl
```
Verify: `nginx -v`, `mariadb --version`, `ufw version`, `fail2ban-client --version`.

## Phase 2 - Hardening (WSL2-safe)
### UFW (documented; test carefully in WSL2)
Production/cloud commands:
```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow OpenSSH
sudo ufw allow 'Nginx Full'
sudo ufw enable
sudo ufw status verbose
```
WSL2 note: WSL networking is managed by Windows; avoid locking yourself out. Prefer testing rules logic on a cloud VM.

### Fail2ban (basic)
```bash
sudo cp /etc/fail2ban/jail.conf /etc/fail2ban/jail.local
# Edit jail.local: enable [sshd], set maxretry=5, bantime=1h, findtime=10m
sudo systemctl enable --now fail2ban
sudo fail2ban-client status
sudo fail2ban-client status sshd
```

### SSH hardening (production/cloud)
Edit `/etc/ssh/sshd_config`:
```
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
```
Then: `sudo sshd -t && sudo systemctl reload ssh`
WSL2 note: SSH server is usually not exposed; apply on real servers. Test with a second session before closing current one.

## Phase 3 - Web & DB
```bash
# Nginx test page
echo '<h1>Company Lab</h1><p>Ubuntu Server Lab - healthy.</p>' | sudo tee /var/www/html/index.html
sudo systemctl enable --now nginx
curl -i http://localhost

# MariaDB
sudo systemctl enable --now mariadb
sudo mariadb -e "CREATE DATABASE IF NOT EXISTS company_db;"
sudo mariadb -e "CREATE USER IF NOT EXISTS 'labuser'@'localhost' IDENTIFIED BY 'ChangeMe123!';"
sudo mariadb -e "GRANT ALL ON company_db.* TO 'labuser'@'localhost'; FLUSH PRIVILEGES;"
sudo mariadb company_db -e "CREATE TABLE IF NOT EXISTS employees(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(100),role VARCHAR(100));"
sudo mariadb company_db -e "INSERT INTO employees(name,role) VALUES ('Ali','SysAdmin'),('Mona','DevOps');"
sudo mariadb company_db -e "SELECT * FROM employees;"
```

## Phase 4 - Backup + cron
```bash
chmod +x ~/linux-admin-lab/scripts/backup.sh
~/linux-admin-lab/scripts/backup.sh
# Cron (daily 2:00 AM):
(crontab -l 2>/dev/null; echo "0 2 * * * $HOME/linux-admin-lab/scripts/backup.sh >> $HOME/linux-admin-lab/backups/backup.log 2>&1") | crontab -
crontab -l
```

## Phase 5 - Health check
```bash
chmod +x ~/linux-admin-lab/scripts/health_check.sh
~/linux-admin-lab/scripts/health_check.sh
```
