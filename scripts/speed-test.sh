#!/bin/bash
#
# NetworkOptimizer - Speed Test Script
# Comprehensive network speed and latency testing
#

echo "🚀 NetworkOptimizer Speed Test"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# DNS Resolution Test
echo "📡 DNS Resolution Test"
echo "───────────────────────────────────────────────────────────────"
echo "Testing DNS lookup time for google.com..."
for i in 1 2 3; do
    START=$(gdate +%s%N 2>/dev/null || date +%s)
    dig google.com @1.1.1.1 +short > /dev/null
    END=$(gdate +%s%N 2>/dev/null || date +%s)
    if command -v gdate &> /dev/null; then
        ELAPSED=$(( (END - START) / 1000000 ))
        echo "  Query $i: ${ELAPSED}ms"
    else
        echo "  Query $i: completed"
    fi
done
echo ""

# Latency Test
echo "🏓 Latency Test (Cloudflare 1.1.1.1)"
echo "───────────────────────────────────────────────────────────────"
ping -c 5 1.1.1.1 | tail -1
echo ""

# Additional endpoints
echo "🏓 Latency Test (Google 8.8.8.8)"
echo "───────────────────────────────────────────────────────────────"
ping -c 5 8.8.8.8 | tail -1
echo ""

# WARP Speed Test
if command -v warp-cli &> /dev/null; then
    WARP_STATUS=$(warp-cli status 2>&1)
    if echo "$WARP_STATUS" | grep -q "Connected"; then
        echo "🔒 WARP Speed Test"
        echo "───────────────────────────────────────────────────────────────"
        warp-cli debug speed-test 2>/dev/null || echo "Speed test not available"
        echo ""
    fi
fi

# Speedtest CLI if available
if command -v speedtest-cli &> /dev/null; then
    echo "📶 Speedtest.net Results"
    echo "───────────────────────────────────────────────────────────────"
    speedtest-cli --simple
    echo ""
elif command -v speedtest &> /dev/null; then
    echo "📶 Speedtest.net Results"
    echo "───────────────────────────────────────────────────────────────"
    speedtest --simple
    echo ""
else
    echo "💡 Install speedtest-cli for throughput testing:"
    echo "   brew install speedtest-cli"
    echo ""
fi

# Fast.com if available
if command -v fast &> /dev/null; then
    echo "📶 Fast.com (Netflix) Results"
    echo "───────────────────────────────────────────────────────────────"
    fast
    echo ""
fi

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Speed test complete!"
echo ""
