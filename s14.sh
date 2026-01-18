#!/bin/bash

# Detect default interface automatically
INTERFACE=$(ip route | grep '^default' | awk '{print $5}')

echo "Monitoring bandwidth on $INTERFACE (using /proc/net/dev)..."

while true; do
    # Read RX/TX from /proc/net/dev
    RX1=$(grep "$INTERFACE" /proc/net/dev | awk '{print $2}')
    TX1=$(grep "$INTERFACE" /proc/net/dev | awk '{print $10}')

    sleep 1

    RX2=$(grep "$INTERFACE" /proc/net/dev | awk '{print $2}')
    TX2=$(grep "$INTERFACE" /proc/net/dev | awk '{print $10}')

    # Calculate KB/s
    RX_RATE=$(( (RX2 - RX1) / 1024 ))
    TX_RATE=$(( (TX2 - TX1) / 1024 ))

    echo "Download: ${RX_RATE} KB/s | Upload: ${TX_RATE} KB/s"
done
