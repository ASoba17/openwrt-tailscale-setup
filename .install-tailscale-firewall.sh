#!/bin/sh

echo "=== OpenWrt Tailscale setup ==="

echo "[1/6] Creating tailscale network interface"

uci -q delete network.tailscale

uci set network.tailscale='interface'
uci set network.tailscale.proto='none'
uci set network.tailscale.device='tailscale0'


echo "[2/6] Creating firewall zone"

uci -q delete firewall.tailscale

uci set firewall.tailscale='zone'
uci set firewall.tailscale.name='tailscale'
uci set firewall.tailscale.input='ACCEPT'
uci set firewall.tailscale.output='ACCEPT'
uci set firewall.tailscale.forward='ACCEPT'

uci add_list firewall.tailscale.network='tailscale'


echo "[3/6] Adding LAN -> Tailscale forwarding"

uci add firewall forwarding
uci set firewall.@forwarding[-1].src='lan'
uci set firewall.@forwarding[-1].dest='tailscale'


echo "[4/6] Adding Tailscale -> LAN forwarding"

uci add firewall forwarding
uci set firewall.@forwarding[-1].src='tailscale'
uci set firewall.@forwarding[-1].dest='lan'


echo "[5/6] Enable IP forwarding"

uci set system.@system[0].ip_forward='1'


echo "[6/6] Applying configuration"

uci commit network
uci commit firewall
uci commit system


/etc/init.d/network restart
/etc/init.d/firewall restart


echo ""
echo "=== Tailscale interface ==="
ip addr show tailscale0


echo ""
echo "=== Tailscale status ==="
tailscale status


echo ""
echo "DONE"
