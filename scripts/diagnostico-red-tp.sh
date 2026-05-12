#!/bin/bash

FECHA=$(date +%F)
REPORTE_DIR="reports"
REPORTE="$REPORTE_DIR/red_$FECHA.txt"

HOSTS="github.com 8.8.8.8"

mkdir -p "$REPORTE_DIR"

echo "===== REPORTE DE RED =====" > "$REPORTE"
echo "Fecha: $FECHA" >> "$REPORTE"
echo "" >> "$REPORTE"

echo ">>> PING" >> "$REPORTE"
for host in $HOSTS; do
    echo "Host: $host" >> "$REPORTE"
    ping -c 2 -W 3 "$host" >> "$REPORTE" 2>&1
    echo "" >> "$REPORTE"
done

echo ">>> DNS" >> "$REPORTE"
for host in $HOSTS; do
    echo "$host ->" >> "$REPORTE"
    dig +short "$host" >> "$REPORTE" 2>&1
    echo "" >> "$REPORTE"
done

echo ">>> HTTP" >> "$REPORTE"
for host in $HOSTS; do
    echo "$host ->" >> "$REPORTE"
    curl -o /dev/null -s -w "%{http_code}\n" "https://$host" >> "$REPORTE"
done

echo ""
echo "Reporte generado en: $REPORTE"

