#!/usr/bin/env bash
# Instalador do C.O.R.E. (Raspberry Pi OS Bookworm ou outro Linux com NetworkManager)
set -e
cd "$(dirname "$0")"

echo "=== Instalação C.O.R.E. ==="

# 1. Docker
if ! command -v docker >/dev/null 2>&1; then
  echo "Instalando Docker (precisa de internet)..."
  curl -fsSL https://get.docker.com | sh
  sudo usermod -aG docker "$USER"
fi
if docker info >/dev/null 2>&1; then DC="docker compose"; else DC="sudo docker compose"; fi

# 2. Configuração
[ -f .env ] || cp .env.example .env

# 3. Rede
echo
echo "Como os ESP32 vão se conectar ao Raspberry?"
echo "  1) Hotspot do próprio Raspberry (rede CORE-NET, sem roteador)"
echo "  2) Roteador existente (Raspberry já conectado a ele, por cabo ou Wi-Fi)"
read -rp "Opção [1/2]: " MODO
if [ "$MODO" = "1" ]; then
  bash scripts/setup-hotspot.sh
else
  echo "Ok. Confira que o Raspberry está na mesma rede do roteador e que os"
  echo "ESP32 usam MODO_ROTEADOR no firmware/clp/config.h."
fi

# 4. Sobe o Node-RED
$DC up -d --build

# 5. Comando global de atualização
chmod +x atualizar.sh
sudo ln -sf "$(pwd)/atualizar.sh" /usr/local/bin/atualizar-core
echo "Comando instalado: atualizar-core"

IP=$(hostname -I | awk '{print $1}')
echo
echo "Pronto! Abra no navegador: http://$IP:1880"
