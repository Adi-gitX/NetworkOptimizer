#!/bin/bash
#
# NetworkOptimizer - DNS Configuration
# Sets up Cloudflare DNS with optional filtering
#
# Usage: ./dns-setup.sh [basic|malware|family]
#

MODE="${1:-basic}"

echo "🌐 Configuring DNS..."
echo ""

# Detect primary network interface
INTERFACE=$(networksetup -listallnetworkservices | grep -E "(Wi-Fi|Ethernet)" | head -1)
if [ -z "$INTERFACE" ]; then
    INTERFACE="Wi-Fi"
fi

echo "→ Detected interface: $INTERFACE"
echo ""

case "$MODE" in
    basic)
        echo "→ Setting DNS to Cloudflare 1.1.1.1 (Standard)..."
        sudo networksetup -setdnsservers "$INTERFACE" 1.1.1.1 1.0.0.1 2606:4700:4700::1111 2606:4700:4700::1001
        DNS_DESC="Standard (fastest)"
        ;;
    malware)
        echo "→ Setting DNS to Cloudflare with Malware blocking..."
        sudo networksetup -setdnsservers "$INTERFACE" 1.1.1.2 1.0.0.2
        DNS_DESC="Malware blocking"
        ;;
    family)
        echo "→ Setting DNS to Cloudflare with Family protection..."
        sudo networksetup -setdnsservers "$INTERFACE" 1.1.1.3 1.0.0.3
        DNS_DESC="Malware + Adult content blocking"
        ;;
    *)
        echo "❌ Unknown mode: $MODE"
        echo "   Usage: $0 [basic|malware|family]"
        exit 1
        ;;
esac

echo ""
echo "→ Flushing DNS cache..."
sudo dscacheutil -flushcache
sudo killall -HUP mDNSResponder 2>/dev/null || true

echo ""
echo "✅ DNS configured"
echo "   Mode: $DNS_DESC"
echo "   Interface: $INTERFACE"
echo ""

# Verify
echo "→ Current DNS configuration:"
networksetup -getdnsservers "$INTERFACE"
