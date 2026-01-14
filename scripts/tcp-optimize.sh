#!/bin/bash
#
# NetworkOptimizer - TCP/IP Stack Optimization
# Increases buffer sizes and reduces latency
#

echo "📡 Applying TCP/IP optimizations..."
echo ""

# Check if running with sudo for persistent changes
if [ "$EUID" -ne 0 ]; then
    echo "⚠️  Running without sudo - changes will be temporary"
    echo "   Run with sudo for persistent settings"
    echo ""
fi

# TCP Buffer Sizes (4MB)
echo "→ Setting TCP send buffer to 4MB..."
sudo sysctl -w net.inet.tcp.sendspace=4194304 2>/dev/null || echo "  ⚠️ Requires sudo"

echo "→ Setting TCP receive buffer to 4MB..."
sudo sysctl -w net.inet.tcp.recvspace=4194304 2>/dev/null || echo "  ⚠️ Requires sudo"

# Auto-tuning max buffers (16MB)
echo "→ Setting auto-tuning max receive buffer..."
sudo sysctl -w net.inet.tcp.autorcvbufmax=16777216 2>/dev/null || echo "  ⚠️ Requires sudo"

echo "→ Setting auto-tuning max send buffer..."
sudo sysctl -w net.inet.tcp.autosndbufmax=16777216 2>/dev/null || echo "  ⚠️ Requires sudo"

# Delayed ACK (disable for lower latency)
echo "→ Disabling delayed ACK for lower latency..."
sudo sysctl -w net.inet.tcp.delayed_ack=0 2>/dev/null || echo "  ⚠️ Requires sudo"

# MSS optimization
echo "→ Setting optimal MSS..."
sudo sysctl -w net.inet.tcp.mssdflt=1460 2>/dev/null || echo "  ⚠️ Requires sudo"

# Window scaling
echo "→ Enabling window scaling..."
sudo sysctl -w net.inet.tcp.win_scale_factor=8 2>/dev/null || echo "  ⚠️ Requires sudo"

# UDP optimizations
echo "→ Setting UDP receive buffer..."
sudo sysctl -w net.inet.udp.recvspace=4194304 2>/dev/null || echo "  ⚠️ Requires sudo"

echo "→ Setting UDP max datagram size..."
sudo sysctl -w net.inet.udp.maxdgram=65535 2>/dev/null || echo "  ⚠️ Requires sudo"

# Keep-alive settings
echo "→ Enabling TCP keep-alive..."
sudo sysctl -w net.inet.tcp.always_keepalive=1 2>/dev/null || echo "  ⚠️ Requires sudo"

# Blackhole protection
echo "→ Enabling blackhole protection..."
sudo sysctl -w net.inet.tcp.blackhole=2 2>/dev/null || echo "  ⚠️ Requires sudo"
sudo sysctl -w net.inet.udp.blackhole=1 2>/dev/null || echo "  ⚠️ Requires sudo"

echo ""
echo "✅ TCP/IP optimizations applied"
echo ""
echo "💡 To make persistent, run: sudo cp configs/sysctl.conf /etc/sysctl.conf"
