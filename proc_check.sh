#!/bin/bash
# Quick /proc diagnostics for DCT3 prep

echo "=== Load Average (/proc/loadavg) ==="
cat /proc/loadavg

echo "=== Memory (/proc/meminfo) ==="
head -n 3 /proc/meminfo

echo "=== Kernel Version (/proc/version) ==="
cat /proc/version

echo "=== Disk Usage ==="
df -h /
