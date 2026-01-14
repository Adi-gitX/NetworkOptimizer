# 🔧 Troubleshooting Guide

Common issues and their solutions.

---

## DNS Issues

### `CF_DNS_PROXY_FAILURE` Error

**Cause**: Port 53 conflict with another DNS service.

**Solution**:
```bash
# Switch to tunnel-only mode
warp-cli mode tunnel_only
warp-cli disconnect && warp-cli connect
```

### Slow DNS Resolution

**Solution**:
1. Flush DNS cache:
```bash
sudo dscacheutil -flushcache
sudo killall -HUP mDNSResponder
```
2. Verify DNS servers:
```bash
scutil --dns | head -20
```

### DNS Leaks

**Solution**:
```bash
# Set manual DNS
sudo networksetup -setdnsservers Wi-Fi 1.1.1.1 1.0.0.1

# Verify no leaks
dig +short txt ch whoami.cloudflare @1.1.1.1
```

---

## WARP Connection Issues

### Cannot Connect

1. **Check WARP status**:
```bash
warp-cli status
```

2. **Try reconnecting**:
```bash
warp-cli disconnect
warp-cli connect
```

3. **Rotate keys**:
```bash
warp-cli tunnel rotate-keys
```

### Frequent Disconnections

**Solution**:
```bash
# Switch protocol
warp-cli tunnel protocol set MASQUE
warp-cli tunnel masque-options set h3-only
```

### Slow Speeds with WARP

**Solution**:
1. Run optimization:
```bash
./scripts/warp-config.sh
```
2. Check stats:
```bash
warp-cli tunnel stats
warp-cli debug speed-test
```

---

## Network Issues

### Can't Apply TCP Optimizations

**Error**: `sysctl: permission denied`

**Solution**: Run with sudo:
```bash
sudo ./scripts/tcp-optimize.sh
```

### Settings Reset After Reboot

**Solution**: Install persistent config:
```bash
sudo cp configs/sysctl.conf /etc/sysctl.conf
```

### High Latency

**Solutions**:
1. Disable delayed ACK:
```bash
sudo sysctl -w net.inet.tcp.delayed_ack=0
```
2. Disable IPv6:
```bash
sudo networksetup -setv6off Wi-Fi
```

---

## Browser Issues

### Chrome Not Using WARP DNS

**Solution**:
```bash
defaults write com.google.Chrome BuiltInDnsClientEnabled -bool false
defaults write com.google.Chrome DnsOverHttpsMode -string "off"
```

Then restart Chrome.

### Slow Loading Despite Optimization

1. Clear browser cache
2. Enable QUIC in `chrome://flags`
3. Check for conflicting extensions

---

## Complete Reset

If all else fails, reset everything:

```bash
./scripts/network-reset.sh
```

Then re-apply optimizations:

```bash
./scripts/full-optimize.sh
```

---

## Getting Help

If your issue isn't listed here:
1. Run health check: `./scripts/health-check.sh`
2. Open an issue with the output
