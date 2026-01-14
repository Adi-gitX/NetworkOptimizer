# ⚡ Quick Start Guide

Get optimized in 2 minutes!

---

## Step 1: Clone & Setup

```bash
git clone https://github.com/Adi-gitX/NetworkOptimizer.git
cd NetworkOptimizer
chmod +x scripts/*.sh scripts/netopt
```

## Step 2: Install CLI (Recommended)

```bash
sudo cp scripts/netopt /usr/local/bin/netopt
```

## Step 3: Optimize!

```bash
netopt start
```

**That's it!** ✅

---

## Quick Commands

| What you want | Command |
|---------------|---------|
| Start everything | `netopt start` |
| Check status | `netopt status` |
| Speed test | `netopt speed` |
| Stop everything | `netopt stop` |
| Help | `netopt help` |

---

## What got applied?

- ✓ TCP buffers: 4MB (faster downloads)
- ✓ Delayed ACK: Off (lower latency)
- ✓ DNS: Cloudflare 1.1.1.1 (fastest)
- ✓ VPN: WARP with HTTP/3 (if installed)
- ✓ Firewall: Stealth mode

---

## Need More?

- Full docs: [README.md](../README.md)
- Troubleshooting: [TROUBLESHOOTING.md](TROUBLESHOOTING.md)
- Security: [SECURITY.md](SECURITY.md)
