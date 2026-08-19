#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT}"

if [[ ! -f .env ]]; then
  cp .env.example .env
fi

if [[ ! -f frontend/.env.local ]]; then
  printf 'NEXT_PUBLIC_API_BASE=http://localhost:8000\n' > frontend/.env.local
fi
