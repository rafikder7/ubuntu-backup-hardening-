#!/usr/bin/env bash
set -euo pipefail

# health_check.sh - Quick health report for the lab server.

URL="${URL:-http://localhost}"
DISK_THRESHOLD="${DISK_THRESHOLD:-85}"

echo "=== Health Check: $(date -Is) ==="

check_service() {
  local svc="$1"
  if systemctl is-active --quiet "$svc"; then
    echo "[OK] $svc: active"
  else
    echo "[WARN] $svc: $(systemctl is-active "$svc" || true)"
  fi
}

check_service nginx
check_service mariadb
check_service fail2ban

# HTTP check
HTTP_CODE="$(curl -s -o /dev/null -w "%{http_code}" "$URL" || true)"
if [ "$HTTP_CODE" = "200" ]; then
  echo "[OK] HTTP $URL -> 200"
else
  echo "[WARN] HTTP $URL -> $HTTP_CODE (expected 200)"
fi

# Failed systemd units
FAILED="$(systemctl --failed --no-legend 2>/dev/null || true)"
if [ -z "$FAILED" ]; then
  echo "[OK] No failed systemd units"
else
  echo "[WARN] Failed units:"
  echo "$FAILED"
fi

# RAM
echo "=== RAM ==="
free -h | awk 'NR==1 || NR==2 {print}'

# Disk
echo "=== Disk ==="
df -h / | awk 'NR==1 || NR==2 {print}'
DISK_USE="$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')"
if [ "${DISK_USE:-0}" -ge "$DISK_THRESHOLD" ]; then
  echo "[WARN] Disk usage ${DISK_USE}% >= ${DISK_THRESHOLD}%"
else
  echo "[OK] Disk usage ${DISK_USE}%"
fi
