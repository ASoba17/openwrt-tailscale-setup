# openwrt-tailscale-setup
One-shot Tailscale firewall setup for OpenWrt 25.12.x
# OpenWrt Tailscale Firewall Setup

Automatic setup script for OpenWrt 25.12.x.

## Features

- Creates tailscale0 network interface
- Creates OpenWrt firewall zone
- Enables LAN ↔ Tailscale forwarding
- Enables IP forwarding
- Restarts network and firewall
- Shows Tailscale status


## Installation

SSH into your OpenWrt router:

```sh
wget https://raw.githubusercontent.com/YOURNAME/openwrt-tailscale-setup/main/install-tailscale-firewall.sh

chmod +x install-tailscale-firewall.sh

./install-tailscale-firewall.sh
