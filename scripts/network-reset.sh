#!/bin/bash
#
# NetworkOptimizer - Network Reset Script
# Resets network configuration and reconnects
#

echo "🔄 Resetting network configuration..."
echo ""

# Disconnect WARP if running
if command -v warp-cli &> /dev/null; then
    echo "→ Disconnecting WARP..."
    warp-cli disconnect 2>/dev/null || true
fi

# Flush DNS cache
echo "→ Flushing DNS cache..."
sudo dscacheutil -flushcache
sudo killall -HUP mDNSResponder 2>/dev/null || true

# Detect network interface
INTERFACE=$(networksetup -listallnetworkservices | grep -E "(Wi-Fi|Ethernet)" | head -1)
if [ -z "$INTERFACE" ]; then
    INTERFACE="Wi-Fi"
fi

# Get the BSD interface name
if [ "$INTERFACE" = "Wi-Fi" ]; then
    BSD_INTERFACE="en0"
else
    BSD_INTERFACE="en0"
fi

# Reset network interface
echo "→ Resetting $INTERFACE ($BSD_INTERFACE)..."
sudo ifconfig "$BSD_INTERFACE" down
sleep 2
sudo ifconfig "$BSD_INTERFACE" up

# Wait for network to come back
echo "→ Waiting for network..."
sleep 5

# Reconnect WARP if available
if command -v warp-cli &> /dev/null; then
    echo "→ Reconnecting WARP..."
    warp-cli connect
    sleep 3
fi

echo ""
echo "✅ Network reset complete!"
echo ""

# Show status
if command -v warp-cli &> /dev/null; then
    echo "📊 WARP Status:"
    warp-cli status
fi

echo ""
echo "🌐 Network Status:"
echo "   Interface: $INTERFACE"
echo "   IP Address: $(ipconfig getifaddr "$BSD_INTERFACE" 2>/dev/null || echo "Obtaining...")"
