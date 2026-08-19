#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT}"

if ! python3 -m venv --help >/dev/null 2>&1; then
  sudo apt-get update -qq
  sudo apt-get install -y -qq python3.12-venv python3-pip
fi

if [[ ! -d .venv ]]; then
  python3 -m venv .venv
fi

.venv/bin/pip install -r requirements.txt

cd frontend
npm ci
cd "${ROOT}"

if [[ ! -f .env ]]; then
  cp .env.example .env
fi

if [[ ! -f frontend/.env.local ]]; then
  printf 'NEXT_PUBLIC_API_BASE=http://localhost:8000\n' > frontend/.env.local
fi
