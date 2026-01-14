#!/bin/bash
#
# NetworkOptimizer - WARP Configuration
# Optimizes Cloudflare WARP for maximum performance
#

echo "🔒 Configuring WARP for optimal performance..."
echo ""

# Check if WARP is installed
if ! command -v warp-cli &> /dev/null; then
    echo "❌ Cloudflare WARP is not installed"
    echo "   Download from: https://1.1.1.1/"
    exit 1
fi

# Check if registered
REGISTRATION=$(warp-cli status 2>&1)
if echo "$REGISTRATION" | grep -q "Registration Missing"; then
    echo "❌ WARP is not registered"
    echo "   Run: warp-cli register"
    exit 1
fi

# Disconnect first
echo "→ Disconnecting WARP..."
warp-cli disconnect 2>/dev/null || true
sleep 2

# Set tunnel-only mode (best compatibility)
echo "→ Setting tunnel-only mode..."
warp-cli mode tunnel_only

# Set MASQUE protocol (faster than WireGuard)
echo "→ Setting MASQUE protocol..."
warp-cli tunnel protocol set MASQUE 2>/dev/null || echo "  ⚠️ MASQUE not available, using default"

# Enable HTTP/3 only for lowest latency
echo "→ Enabling HTTP/3 mode..."
warp-cli tunnel masque-options set h3-only 2>/dev/null || echo "  ⚠️ H3-only not available"

# Reconnect
echo "→ Reconnecting..."
warp-cli connect
sleep 3

# Verify connection
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📊 WARP Status:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
warp-cli status

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📈 Tunnel Stats:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
warp-cli tunnel stats 2>/dev/null || echo "Stats not available"

echo ""
echo "✅ WARP optimization complete"
echo ""
echo "💡 Tip: Run 'warp-cli debug speed-test' to benchmark"
