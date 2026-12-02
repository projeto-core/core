FROM nodered/node-red:latest

# Instala os nós usados pelo projeto (uma vez só, na construção da imagem)
WORKDIR /data
COPY --chown=node-red:node-red package.json /data/package.json
RUN npm install --omit=dev --no-fund --no-update-notifier

# Fluxos do projeto (substitua pelo seu export do Node-RED)
COPY --chown=node-red:node-red flows.json /data/flows.json

WORKDIR /usr/src/node-red
