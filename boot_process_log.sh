#!/bin/bash

LOG_FILE="$(dirname "$0")/boot_process_erebus.log"

{
    echo "=========================================================================="
    echo "======================== EREBUS BOOT LOG ================================="
    echo "=========================================================================="

    journalctl -b --no-pager

    echo "=========================="
    echo "IP Address Information"
    echo "=========================="
    for iface in $(ls /sys/class/net); do
        echo "- $iface:"
        ip addr show "$iface" | grep "inet " || echo "  No IP found for $iface"
        echo ""
    done
    echo "================="
    echo " Routing Table"
    echo "================="
    ip route

    echo ""
    echo "======================"
    echo "/etc/hosts Content"
    echo "======================"
    cat /etc/hosts

} > "$LOG_FILE"