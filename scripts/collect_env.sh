#!/usr/bin/env bash
set -u
cd "$(dirname "$0")/.."
mkdir -p outputs
{
  echo '=== Date ==='; date -Iseconds
  echo '=== OS ==='; cat /etc/os-release; uname -m
  echo '=== VM resources ==='; nproc; free -h; lsblk -o NAME,SIZE,TYPE
  echo '=== Network ==='; ip -br addr; ip route
  echo '=== Lab account ==='; id labartem
  echo '=== Updates (simulation only) ==='; apt -s full-upgrade | tail -n 8
  echo '=== UFW ==='; sudo ufw status verbose
  echo '=== Services ==='; systemctl is-active auditd fail2ban; systemctl --failed --no-pager
  echo '=== Audit rules ==='; sudo auditctl -l
  echo '=== Fail2Ban ==='; sudo fail2ban-client status
  echo '=== Tools ==='; python3 --version; dot -V; git --version
} 2>&1 | tee outputs/env_report.txt
