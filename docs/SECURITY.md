# 🛡️ Security Guide

Best practices for secure network configuration.

---

## Encryption

### Current Security Level

With WARP + MASQUE protocol:
- **Cipher**: TLS_AES_256_GCM_SHA384
- **TLS**: Version 1.3
- **Key Exchange**: P256Kyber768Draft00 (Post-Quantum)

This provides protection against current and future quantum computing attacks.

---

## Firewall Configuration

### Enable macOS Stealth Mode

```bash
# Enable firewall
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setglobalstate on

# Stealth mode (don't respond to pings)
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setstealthmode on

# Block unsolicited incoming connections
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setblockall on
```

### Verify Firewall Status

```bash
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --getglobalstate
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --getstealthmode
```

---

## DNS Privacy

### Using Encrypted DNS

WARP automatically encrypts all DNS queries. For additional privacy:

```bash
# Use Cloudflare's malware-blocking DNS
warp-cli dns families malware
```

### Prevent DNS Leaks

```bash
# Disable IPv6 (common leak source)
sudo networksetup -setv6off Wi-Fi

# Verify DNS is going through WARP
dig +short txt ch whoami.cloudflare @1.1.1.1
```

---

## Key Rotation

Regularly rotate encryption keys for enhanced security:

```bash
# Rotate keys
warp-cli tunnel rotate-keys
```

Recommended: Weekly rotation.

---

## VPN Conflict Prevention

Running multiple VPNs can create security gaps:

```bash
# Check for conflicting VPN services
sudo launchctl list | grep -iE "(vpn|openvpn)"

# Disable unnecessary VPN services
networksetup -listallnetworkservices
```

---

## Browser Security

### Prevent Browser DNS Bypass

```bash
# Chrome
defaults write com.google.Chrome BuiltInDnsClientEnabled -bool false

# Firefox: Set network.trr.mode to 5 in about:config
```

### Recommended Browser Flags

In `chrome://flags`:
- Enable `#block-insecure-private-network-requests`
- Enable `#strict-origin-isolation`

---

## Audit & Monitoring

### Check Active Connections

```bash
# View active connections
netstat -an | grep ESTABLISHED

# Monitor with network tool
./tools/network-monitor.sh
```

### Log WARP Activity

```bash
warp-cli debug qlog start
# ... use network ...
warp-cli debug qlog stop
```

---

## Security Checklist

- [ ] WARP connected with MASQUE protocol
- [ ] Firewall enabled with stealth mode
- [ ] IPv6 disabled to prevent leaks
- [ ] Browser DNS bypass disabled
- [ ] Keys rotated recently
- [ ] No conflicting VPNs active

---

## Reporting Security Issues

Found a vulnerability? Please report responsibly:
1. Do NOT create a public issue
2. Contact maintainers directly
3. Allow time for patches before disclosure
