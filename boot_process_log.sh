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
    echo "- Ethernet (enp45s0):"
    ip addr show enp45s0 | grep "inet " || echo "No IP found for enp45s0"

    echo ""
    echo "- Wireless (wlp44s0):"
    ip addr show wlp44s0 | grep "inet " || echo "No IP found for wlp44s0"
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