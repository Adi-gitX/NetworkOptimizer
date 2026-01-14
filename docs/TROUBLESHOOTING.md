# 🔧 Troubleshooting

Quick fixes for common issues.

---

## VPN Issues

### Won't connect
```bash
warp-cli disconnect
warp-cli mode tunnel_only
warp-cli connect
```

### Connection drops
```bash
warp-cli tunnel rotate-keys
warp-cli connect
```

---

## DNS Issues

### Slow resolution
```bash
sudo dscacheutil -flushcache
sudo killall -HUP mDNSResponder
```

### DNS leaks
```bash
# Set manual DNS
netopt dns cloudflare

# Disable IPv6
sudo networksetup -setv6off Wi-Fi
```

---

## Speed Issues

### Slow after optimization
1. Check VPN stats: `netopt speed`
2. Try different protocol: `warp-cli tunnel protocol set WireGuard`
3. Reset and retry: `netopt reset && netopt start`

### Settings don't persist
```bash
# Make permanent
sudo cp configs/sysctl.conf /etc/sysctl.conf

# Or use auto-start
launchctl load ~/Library/LaunchAgents/com.networkoptimizer.boot.plist
```

---

## Complete Reset

```bash
netopt reset
```

This resets:
- VPN (disconnected)
- DNS (automatic)
- TCP (default buffers)

---

## Still stuck?

1. Run diagnostics: `netopt status`
2. Check logs: `cat /tmp/network-optimize.log`
3. Open an issue with the output
