#!/bin/bash
#
# NetworkOptimizer - Health Check Script
# Diagnoses network issues and verifies optimization status
#

echo "🔍 NetworkOptimizer Health Check"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

ISSUES=0

# Check network connectivity
echo "📡 Network Connectivity"
echo "───────────────────────────────────────────────────────────────"
if ping -c 1 1.1.1.1 &> /dev/null; then
    echo "  ✅ Internet connection: OK"
else
    echo "  ❌ Internet connection: FAILED"
    ISSUES=$((ISSUES + 1))
fi

if ping -c 1 google.com &> /dev/null; then
    echo "  ✅ DNS resolution: OK"
else
    echo "  ❌ DNS resolution: FAILED"
    ISSUES=$((ISSUES + 1))
fi
echo ""

# Check DNS configuration
echo "🌐 DNS Configuration"
echo "───────────────────────────────────────────────────────────────"
INTERFACE=$(networksetup -listallnetworkservices | grep -E "(Wi-Fi|Ethernet)" | head -1)
DNS_SERVERS=$(networksetup -getdnsservers "$INTERFACE" 2>/dev/null)
echo "  Interface: $INTERFACE"
echo "  DNS Servers: $DNS_SERVERS"

if echo "$DNS_SERVERS" | grep -q "1.1.1.1\|1.0.0.1"; then
    echo "  ✅ Cloudflare DNS: Configured"
else
    echo "  ⚠️  Cloudflare DNS: Not configured"
fi
echo ""

# Check WARP status
echo "🔒 WARP Status"
echo "───────────────────────────────────────────────────────────────"
if command -v warp-cli &> /dev/null; then
    WARP_STATUS=$(warp-cli status 2>&1)
    echo "$WARP_STATUS" | head -10
    
    if echo "$WARP_STATUS" | grep -q "Connected"; then
        echo "  ✅ WARP: Connected"
    else
        echo "  ⚠️  WARP: Not connected"
    fi
else
    echo "  ℹ️  WARP: Not installed"
fi
echo ""

# Check TCP settings
echo "⚡ TCP Optimization Status"
echo "───────────────────────────────────────────────────────────────"
TCP_SEND=$(sysctl -n net.inet.tcp.sendspace 2>/dev/null)
TCP_RECV=$(sysctl -n net.inet.tcp.recvspace 2>/dev/null)
DELAYED_ACK=$(sysctl -n net.inet.tcp.delayed_ack 2>/dev/null)

echo "  TCP Send Buffer: $TCP_SEND"
if [ "$TCP_SEND" -ge 4194304 ] 2>/dev/null; then
    echo "  ✅ Send buffer: Optimized"
else
    echo "  ⚠️  Send buffer: Not optimized (should be 4194304)"
fi

echo "  TCP Receive Buffer: $TCP_RECV"
if [ "$TCP_RECV" -ge 4194304 ] 2>/dev/null; then
    echo "  ✅ Receive buffer: Optimized"
else
    echo "  ⚠️  Receive buffer: Not optimized (should be 4194304)"
fi

echo "  Delayed ACK: $DELAYED_ACK"
if [ "$DELAYED_ACK" -eq 0 ] 2>/dev/null; then
    echo "  ✅ Delayed ACK: Disabled (optimal)"
else
    echo "  ⚠️  Delayed ACK: Enabled (should be 0)"
fi
echo ""

# Check firewall
echo "🛡️ Firewall Status"
echo "───────────────────────────────────────────────────────────────"
FW_STATE=$(sudo /usr/libexec/ApplicationFirewall/socketfilterfw --getglobalstate 2>/dev/null || echo "unknown")
STEALTH=$(sudo /usr/libexec/ApplicationFirewall/socketfilterfw --getstealthmode 2>/dev/null || echo "unknown")
echo "  $FW_STATE"
echo "  $STEALTH"
echo ""

# Summary
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if [ $ISSUES -eq 0 ]; then
    echo "✅ Health check complete - No critical issues found"
else
    echo "⚠️  Health check complete - $ISSUES issue(s) found"
fi
echo ""
echo "💡 Run './scripts/full-optimize.sh' to apply all optimizations"
