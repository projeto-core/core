#!/usr/bin/env bash
set -e
cd "$(dirname "$(readlink -f "$0")")"

if [ ! -d .git ]; then
  echo "Esta pasta não é um clone do Git. Use: git clone https://github.com/projeto-core/core.git"
  exit 1
fi

if docker info >/dev/null 2>&1; then D="docker"; else D="sudo docker"; fi

echo ">> Baixando atualizações do GitHub..."
git pull

echo ">> Reconstruindo e subindo os containers..."
$D compose up -d --build

echo ">> Aplicando o fluxo do Node-RED..."
#$D cp flows.json nodered:/data/flows.json
$D cp nodered/flows.json nodered:/data/flows.json
$D restart nodered

echo ">> C.O.R.E. atualizado."
