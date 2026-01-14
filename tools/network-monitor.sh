#!/bin/bash
#
# NetworkOptimizer - Real-time Network Monitor
# Displays live network statistics and connection info
#

echo "🖥️  NetworkOptimizer - Real-time Monitor"
echo "───────────────────────────────────────────────────────────────"
echo "Press Ctrl+C to exit"
echo ""

# Check dependencies
if ! command -v netstat &> /dev/null; then
    echo "❌ netstat not found"
    exit 1
fi

# Function to get network interface
get_interface() {
    INTERFACE=$(networksetup -listallnetworkservices | grep -E "(Wi-Fi|Ethernet)" | head -1)
    if [ "$INTERFACE" = "Wi-Fi" ]; then
        echo "en0"
    else
        echo "en0"
    fi
}

BSD_INTERFACE=$(get_interface)

# Monitor loop
while true; do
    clear
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║          🖥️  NetworkOptimizer - Live Monitor              ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo ""
    
    # Timestamp
    echo "⏰ $(date '+%Y-%m-%d %H:%M:%S')"
    echo ""
    
    # Interface stats
    echo "📡 Interface: $BSD_INTERFACE"
    echo "───────────────────────────────────────────────────────────────"
    IP_ADDR=$(ipconfig getifaddr "$BSD_INTERFACE" 2>/dev/null || echo "N/A")
    echo "   IP Address: $IP_ADDR"
    
    # Connection counts
    ESTABLISHED=$(netstat -an | grep ESTABLISHED | wc -l | tr -d ' ')
    LISTENING=$(netstat -an | grep LISTEN | wc -l | tr -d ' ')
    TIME_WAIT=$(netstat -an | grep TIME_WAIT | wc -l | tr -d ' ')
    
    echo ""
    echo "📊 Connection Stats"
    echo "───────────────────────────────────────────────────────────────"
    echo "   Established: $ESTABLISHED"
    echo "   Listening:   $LISTENING"
    echo "   Time Wait:   $TIME_WAIT"
    
    # WARP status
    if command -v warp-cli &> /dev/null; then
        echo ""
        echo "🔒 WARP Status"
        echo "───────────────────────────────────────────────────────────────"
        WARP_STATUS=$(warp-cli status 2>&1 | head -3)
        echo "$WARP_STATUS"
    fi
    
    # Quick latency check
    echo ""
    echo "🏓 Latency (1.1.1.1)"
    echo "───────────────────────────────────────────────────────────────"
    PING_RESULT=$(ping -c 1 1.1.1.1 2>/dev/null | grep "time=" | awk -F'time=' '{print $2}')
    if [ -n "$PING_RESULT" ]; then
        echo "   RTT: $PING_RESULT"
    else
        echo "   RTT: Timeout"
    fi
    
    echo ""
    echo "───────────────────────────────────────────────────────────────"
    echo "Refreshing in 5 seconds... (Ctrl+C to exit)"
    
    sleep 5
done
