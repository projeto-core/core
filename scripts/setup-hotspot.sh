#!/usr/bin/env bash
# Cria a rede Wi-Fi do sistema no Raspberry (precisa de NetworkManager / Bookworm)
set -e
cd "$(dirname "$0")/.."
source .env

SSID="${HOTSPOT_SSID:-CORE-NET}"
SENHA="${HOTSPOT_SENHA:-}"

if [ -z "$SENHA" ] || [ "$SENHA" = "troque-esta-senha" ]; then
  read -rsp "Defina a senha da rede $SSID (mínimo 8 caracteres): " SENHA; echo
fi
if [ ${#SENHA} -lt 8 ]; then echo "Senha muito curta."; exit 1; fi

sudo nmcli con delete core-ap >/dev/null 2>&1 || true
sudo nmcli con add type wifi ifname wlan0 con-name core-ap autoconnect yes \
  ssid "$SSID" \
  802-11-wireless.mode ap 802-11-wireless.band bg \
  ipv4.method shared ipv4.addresses 10.42.0.1/24 \
  wifi-sec.key-mgmt wpa-psk wifi-sec.psk "$SENHA"
sudo nmcli con up core-ap

echo "Rede '$SSID' criada. O Raspberry fica em 10.42.0.1."
echo "Use a MESMA senha no firmware/clp/config.h."
