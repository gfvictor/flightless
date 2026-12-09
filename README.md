# Flightless
## Homelab Ubuntu Server

An old Intel i7 MacBook Air (2015) that stopped flying and became a dedicated Ubuntu Server, running CodifyLab test servers 24/7.

### Why

I spent the last few years studying and working as a web developer (JS/TS, Node, React), but by 2026 that market has gotten brutal - a lot of the entry-to-mid level work AI already covers well, and the openings that are left skew senior. I'm finishing my CS degree and decided to pivot toward SRE/infrastructure instead, starting with the AWS Solutions Architect Associate certification and working through a roadmap toward Terraform, Kubernetes, and a DevOps Professional cert after that.

Studiyng for a cert from slides only gets you so far. I wanted a real machine to break, fix and operate (not a disposable VM I can nuke and recreate without consequence). This old MacBook Air was sitting unused, so instead of buying a Raspberry Pi or a mini PC, I installed Ubuntu Server directly on it and started treating it like a real box: static IP, SSH hardening, a firewall, the works...

### Known Limitations

This is laptop hardware pretending to be a server, and I'm not pretending otherwise:
- Consumer-grade SSD, not built for constant write workloads;
- A single battery/PSU path (no redundant power);
- No out-of-band management (IPMI/iDRAC equivalent). if it hangs, I need to be physically in front of it;
- Wi-fi/home network only, no real uplink redundancy.

None of that matters for a learning lab, but it's the honest reason this isn't "production", and I'd explain it that way to anyone who asks.

### What's Running on It

- Ubuntu Server v26.04.x LTS (Intel x86_64);
- Hardened SSH (key-only, no root login);
- `ufw` firewall, default-deny inbound except SSH;
- Dokku, Graphana, CI/CD and everything else that runs on CodifyLab's DO Droplet (`todo` later).

### History

Every real decision, mistake, and fix along the way is logged in [docs/journal.md](docs/journal.md) - including the ones that didn't go as planned the first time.
