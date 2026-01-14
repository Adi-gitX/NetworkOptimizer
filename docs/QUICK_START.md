# ⚡ Quick Start Guide

Get NetworkOptimizer running in under 5 minutes.

---

## Prerequisites

1. **macOS Sonoma 14.x or later**
2. **Cloudflare WARP installed**: [Download](https://1.1.1.1/)
3. **Admin/sudo access**

---

## Step 1: Clone & Setup

```bash
git clone https://github.com/Adi-gitX/NetworkOptimizer.git
cd NetworkOptimizer
chmod +x scripts/*.sh
```

---

## Step 2: One-Command Optimization

```bash
./scripts/full-optimize.sh
```

This applies:
- ✅ TCP buffer optimizations
- ✅ DNS configuration
- ✅ WARP optimal settings
- ✅ Chrome DNS bypass

---

## Step 3: Verify

```bash
./scripts/health-check.sh
```

---

## What's Next?

- Read the [Advanced Guide](../ADVANCED_NETWORK_OPTIMIZATION.md) for deep customization
- Check [Troubleshooting](TROUBLESHOOTING.md) if you encounter issues
- Run `./scripts/speed-test.sh` to benchmark your connection

---

## Quick Commands Reference

| Task | Command |
|------|---------|
| Full optimization | `./scripts/full-optimize.sh` |
| Reset network | `./scripts/network-reset.sh` |
| Speed test | `./scripts/speed-test.sh` |
| Health check | `./scripts/health-check.sh` |
| DNS setup | `./scripts/dns-setup.sh` |
| WARP config | `./scripts/warp-config.sh` |

---

**You're all set! 🎉**
