
#!/bin/bash

echo "======================================"
echo "       CLOUDOPS SYSTEM REPORT"
echo "======================================"

echo
echo "[1] Hostname"
hostname

echo
echo "[2] Current Date and Time"
date

echo
echo "[3] Operating System"
if [ -f /etc/os-release ]; then
    . /etc/os-release
    echo "$PRETTY_NAME"
else
    uname -s
fi

echo
echo "[4] Kernel Version"
uname -r

echo
echo "[5] Current User"
whoami

echo
echo "[6] System Uptime"
uptime -p 2>/dev/null || uptime

echo
echo "[7] Disk Usage"
df -h

echo
echo "[8] Memory Usage"
free -h

echo
echo "[9] Network IP Addresses"
if command -v ip >/dev/null 2>&1; then
    ip -brief address
else
    echo "The ip command is not installed."
fi

echo
echo "======================================"
echo "          REPORT COMPLETE"
echo "======================================"
