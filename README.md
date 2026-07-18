# Self-Hosted VPN & DNS Sinkhole

A lightweight, automated setup for a personal VPN (Mesh) and network-wide ad-blocking ecosystem using Tailscale and AdGuard Home on Ubuntu (x86_64).

---

## Architecture Overview

This project is designed to bypass the limitations of ISP-provided routers (where DHCP/DNS settings are locked). 

*   **Tailscale (Bare-metal):** Configured as an Exit Node to route all traffic securely and bypass CGNAT without port forwarding. Installed natively on the host for optimal routing performance.
*   **AdGuard Home (Docker):** Runs in `network_mode: "host"` to accurately log client IPs and serve as the global DNS resolver for the Tailscale mesh network and local LAN devices.

---

## Prerequisites

*   Ubuntu Server (x86_64 or ARM64).
*   Docker and Docker Compose installed.
*   A free [Tailscale](https://tailscale.com/) account.
*   Native Tailscale client installed on the host:
    ```bash
    curl -fsSL [https://tailscale.com/install.sh](https://tailscale.com/install.sh) | sh
    ```

---

## Deployment Guide

### 1. Host Preparation

By default, Ubuntu's `systemd-resolved` binds to port 53, which prevents AdGuard Home from starting. Furthermore, acting as a VPN Exit Node requires IP forwarding. 

Run the provided setup script to automate these OS-level changes:

```bash
sudo chmod +x scripts/setup_ubuntu.sh
sudo ./scripts/setup_ubuntu.sh
