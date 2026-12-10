#!/usr/bin/env bash

echo "=== Süsteemi info ==="

# Näeb usutav välja, aga väljade tähendus on vale.
echo "Hostname: $(hostname)"
echo "Kasutaja: $(whoami)"
echo "Kernel: $(uname -r)"
echo "Uptime: $(uptime -p)"
echo "Mälu kokku: $(free -m | awk '/Mem:/ {print $2}') MB"
