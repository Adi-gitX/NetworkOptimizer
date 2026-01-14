#!/bin/bash
#
# NetworkOptimizer - Full Optimization Script
# Applies all network optimizations in one command
#

set -e

echo "╔════════════════════════════════════════════════════════════╗"
echo "║      🚀 NetworkOptimizer - Full Optimization Suite         ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Check for WARP
if ! command -v warp-cli &> /dev/null; then
    echo "⚠️  Cloudflare WARP not found. Please install from https://1.1.1.1/"
    echo "   Continuing with other optimizations..."
    WARP_AVAILABLE=false
else
    WARP_AVAILABLE=true
fi

# Step 1: TCP Optimization
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📡 Step 1/4: Applying TCP/IP optimizations..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
"$SCRIPT_DIR/tcp-optimize.sh"

# Step 2: DNS Setup  
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🌐 Step 2/4: Configuring DNS..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
"$SCRIPT_DIR/dns-setup.sh" basic

# Step 3: WARP Configuration
if [ "$WARP_AVAILABLE" = true ]; then
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "🔒 Step 3/4: Optimizing WARP settings..."
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    "$SCRIPT_DIR/warp-config.sh"
else
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "⏭️  Step 3/4: Skipping WARP (not installed)..."
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
fi

# Step 4: Browser DNS settings
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🌊 Step 4/4: Configuring browser DNS bypass..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
defaults write com.google.Chrome BuiltInDnsClientEnabled -bool false 2>/dev/null || true
defaults write com.google.Chrome DnsOverHttpsMode -string "off" 2>/dev/null || true
echo "✅ Chrome DNS bypass configured"

# Summary
echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║               ✅ Optimization Complete!                    ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo "Applied optimizations:"
echo "  ✓ TCP buffer sizes increased to 4MB"
echo "  ✓ Delayed ACK disabled for lower latency"
echo "  ✓ DNS set to Cloudflare 1.1.1.1"
echo "  ✓ DNS cache flushed"
if [ "$WARP_AVAILABLE" = true ]; then
    echo "  ✓ WARP configured with MASQUE/HTTP/3"
fi
echo "  ✓ Chrome DNS bypass enabled"
echo ""
echo "📊 Run './scripts/health-check.sh' to verify optimization status"
echo "🔍 Run './scripts/speed-test.sh' to benchmark your connection"
echo ""
