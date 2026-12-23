#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if [ ! -f .env ]; then
  echo "Missing .env file." >&2
  exit 1
fi

sed -i 's/\r$//' .env
set -a
# shellcheck disable=SC1091
source .env
set +a

: "${POSTGRES_DB:?POSTGRES_DB missing in .env}"
: "${POSTGRES_USER:?POSTGRES_USER missing in .env}"
: "${POSTGRES_PASSWORD:?POSTGRES_PASSWORD missing in .env}"

export SPRING_DATASOURCE_URL="jdbc:postgresql://localhost:5433/${POSTGRES_DB}"
export SPRING_DATASOURCE_USERNAME="${POSTGRES_USER}"
export SPRING_DATASOURCE_PASSWORD="${POSTGRES_PASSWORD}"

echo "Loaded DB=${POSTGRES_DB} USER=${POSTGRES_USER} PASS_LEN=${#POSTGRES_PASSWORD}"
exec ./mvnw -Dspring-boot.devtools.restart.enabled=false spring-boot:run
