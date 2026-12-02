#!/bin/bash
set -e
cd "$(dirname "$(readlink -f "$0")")"

if [ ! -d .git ]; then
  echo "Esta pasta não é um clone do Git. Use: git clone https://github.com/projeto-core/core.git"
  exit 1
fi

echo ">> Baixando atualizações do GitHub..."
git pull

echo ">> Reconstruindo e subindo os containers..."
docker compose up -d --build

echo ">> Aplicando o fluxo do Node-RED..."
docker cp flows.json nodered:/data/flows.json
docker restart nodered

echo ">> C.O.R.E. atualizado."
