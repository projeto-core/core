# C.O.R.E.

Mini câmara fria Peltier com controle em ESP32 e supervisão em Node-RED.

## Requisitos
- Raspberry Pi 3/4/5 com Raspberry Pi OS **Bookworm** (ou Linux com NetworkManager)
- Internet **durante a instalação** (cabo ou Wi-Fi)
- 2 ESP32 gravados com o firmware de `firmware/`

## Instalação
```bash
git clone https://github.com/SEU_USUARIO/core.git
cd core
bash install.sh
```
O script instala o Docker, pergunta o modo de rede e sobe o Node-RED.
Depois abra `http://IP_DO_RASPBERRY:1880`.

## Modos de rede
| Modo | Quando usar | O que acontece |
|---|---|---|
| 1 – Hotspot | Não há roteador | O Raspberry cria a rede `CORE-NET`; ESP32 usam IPs `10.42.0.x` |
| 2 – Roteador | Há um roteador (pode ser velho) | Raspberry e ESP32 entram na rede dele; defina IPs fixos livres |

Em qualquer modo, o ESP32 precisa de Wi-Fi de **2,4 GHz**.

## Firmware
1. Copie `firmware/clp/config.h.example` para `config.h`
2. Escolha `MODO_HOTSPOT` ou `MODO_ROTEADOR` e ajuste SSID, senha e IP
3. Grave no ESP32

## Node-RED
No nó Modbus, use como servidor o IP do CLP (padrão no hotspot: `10.42.0.2`) e a porta `502`.

## Observações
- Depois de instalado, o sistema roda offline no modo hotspot.
- Sem internet o Raspberry não ajusta a hora sozinho; considere um módulo RTC.
- Para atualizar os fluxos: exporte do Node-RED para `nodered/flows.json` e rode `docker compose up -d --build` (se o volume já existir, importe pela interface ou recrie com `docker compose down -v`).
