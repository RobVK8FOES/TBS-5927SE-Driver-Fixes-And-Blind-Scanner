#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Usage: $0 {gs|ts}"
    echo "  gs : Switch TBS5927SE driver to Generic Stream mode (stream=1, raw_mode=1)"
    echo "  ts : Switch TBS5927SE driver to Transport Stream mode (stream=0, raw_mode=0)"
    exit 1
}

if [[ $# -ne 1 ]]; then
    usage
fi

case "${1,,}" in
    gs)
        STREAM=1
        RAW_MODE=1
        MODE_NAME="Generic Stream (GS)"
        ;;
    ts)
        STREAM=0
        RAW_MODE=0
        MODE_NAME="Transport Stream (TS)"
        ;;
    *)
        echo "Error: Invalid mode '$1'."
        usage
        ;;
esac

echo "Switching TBS5927SE to ${MODE_NAME} mode..."

sudo modprobe -r dvb_usb_tbs5927se avl62x1
sudo modprobe avl62x1 stream="${STREAM}"
sudo modprobe dvb_usb_tbs5927se raw_mode="${RAW_MODE}"

echo "Done. Active parameters:"
echo "  avl62x1 stream         = $(cat /sys/module/avl62x1/parameters/stream)"
echo "  dvb_usb_tbs5927se raw  = $(cat /sys/module/dvb_usb_tbs5927se/parameters/raw_mode)"
