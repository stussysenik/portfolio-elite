#!/usr/bin/env bash
set -e
ROOT="$(cd "$(dirname "$0")" && pwd)"

GREEN='\033[0;32m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}━━━ Portfolio Elite Dev ━━━${NC}"

# Kill previous on exit
cleanup() { kill 0; }
trap cleanup EXIT INT TERM

# Start Laravel backend
echo -e "${GREEN}[be] Starting Laravel on :8000...${NC}"
cd "$ROOT/backend" && php artisan serve --port=8000 &
BE_PID=$!
sleep 2

# Start Vite HMR frontend
echo -e "${CYAN}[fe] Starting Vite on :5173...${NC}"
cd "$ROOT/frontend" && npx vite --host &
FE_PID=$!

echo ""
echo -e "${GREEN}Backend:  http://localhost:8000${NC}"
echo -e "${CYAN}Frontend: http://localhost:5173${NC}"
echo ""

wait $BE_PID $FE_PID
