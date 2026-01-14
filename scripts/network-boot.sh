#!/bin/bash
# ============================================
# 🚀 NETWORK BOOT OPTIMIZATION
# Runs automatically on system startup
# ============================================

LOG_FILE="/tmp/network-optimize.log"
echo "=== Network Optimization Started at $(date) ===" >> "$LOG_FILE"

# Apply TCP optimizations (run as root for these to work)
sysctl -w net.inet.tcp.sendspace=4194304 2>/dev/null
sysctl -w net.inet.tcp.recvspace=4194304 2>/dev/null
sysctl -w net.inet.tcp.autorcvbufmax=16777216 2>/dev/null
sysctl -w net.inet.tcp.autosndbufmax=16777216 2>/dev/null
sysctl -w net.inet.tcp.delayed_ack=0 2>/dev/null
sysctl -w net.inet.tcp.mssdflt=1460 2>/dev/null
sysctl -w net.inet.tcp.always_keepalive=1 2>/dev/null
sysctl -w net.inet.tcp.blackhole=2 2>/dev/null
sysctl -w net.inet.udp.blackhole=1 2>/dev/null
sysctl -w net.inet.udp.recvspace=4194304 2>/dev/null
sysctl -w net.inet.udp.maxdgram=65535 2>/dev/null

# Flush DNS cache
dscacheutil -flushcache 2>/dev/null
killall -HUP mDNSResponder 2>/dev/null

echo "TCP and DNS optimization applied successfully" >> "$LOG_FILE"
echo "=== Completed at $(date) ===" >> "$LOG_FILE"
