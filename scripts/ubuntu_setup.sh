#!/bin/bash

set -e

if [ "$EUID" -ne 0 ]; then
  echo "Run this script as root (sudo)."
  exit 1
fi

echo "Step 1: Enabling IP Forwarding for the Exit Node..."
echo 'net.ipv4.ip_forward = 1' | tee -a /etc/sysctl.d/99-tailscale.conf
echo 'net.ipv6.conf.all.forwarding = 1' | tee -a /etc/sysctl.d/99-tailscale.conf
sysctl -p /etc/sysctl.d/99-tailscale.conf

echo "Step 2: Freeing port 53 (systemd-resolved configuration)..."
mkdir -p /etc/systemd/resolved.conf.d
echo -e "[Resolve]\nDNSStubListener=no" | tee /etc/systemd/resolved.conf.d/adguard.conf
systemctl restart systemd-resolved

echo "Step 3: Updating the resolv.conf file..."
rm -f /etc/resolv.conf
ln -s /run/systemd/resolve/resolv.conf /etc/resolv.conf

echo "Host configuration completed successfully. Port 53 is free."
