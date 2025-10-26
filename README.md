# flowAssistantRealty Stack

- `flowAssistantRealty-db`: Postgres 16 + Adminer (http://localhost:8080)
- `flowAssistantRealty-n8n`: n8n (http://localhost:5678)

## Redes
Ambos stacks comparten la red externa `flowassistant_net`.

## Arranque rápido
cd flowAssistantRealty-db && docker compose up -d
cd ../flowAssistantRealty-n8n && docker compose up -d

## Parar
docker compose -f flowAssistantRealty-n8n/compose.yml down
docker compose -f flowAssistantRealty-db/compose.yml down
# flowAssistantRealty
