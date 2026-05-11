#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PIDS=()

cleanup() {
  echo
  echo "Parando aplicações Spring..."
  for pid in "${PIDS[@]}"; do
    if kill -0 "$pid" 2>/dev/null; then
      kill "$pid" 2>/dev/null || true
    fi
  done
}

start_app() {
  local name="$1"
  local dir="$2"

  echo "Subindo ${name}..."
  (
    cd "${ROOT_DIR}/${dir}"
    ./mvnw spring-boot:run
  ) &
  local pid="$!"
  PIDS+=("${pid}")

  sleep 2
  if ! kill -0 "${pid}" 2>/dev/null; then
    echo "Falha ao subir ${name}. Veja o erro acima."
    exit 1
  fi
}

trap cleanup EXIT INT TERM

echo "Subindo MySQL e RabbitMQ..."
(
  cd "${ROOT_DIR}/docker"
  docker compose up -d
)

start_app "server" "server"
sleep 10

start_app "gateway" "gateway"
sleep 6

start_app "pedidos" "pedidos"
start_app "pagamentos" "pagamentos"

echo
echo "Aplicações iniciando. URLs:"
echo "- Eureka: http://localhost:8081"
echo "- Gateway pedidos: http://localhost:8082/pedidos-ms/pedidos"
echo "- Gateway pagamentos: http://localhost:8082/pagamentos-ms/pagamentos"
echo "- RabbitMQ: http://localhost:15672"
echo
echo "Use Ctrl+C para parar as aplicações Spring. O Docker continua rodando."

wait
