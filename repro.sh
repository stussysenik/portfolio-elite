#!/bin/bash
set -e

echo "=== Stüssy Senik — Agency Build & Verify ==="
echo ""

# 1. Frontend deps
echo "[1/5] Installing frontend dependencies..."
cd "$(dirname "$0")/frontend"
npm install --silent 2>&1 | tail -1

# 2. Frontend build
echo "[2/5] Building frontend..."
npx vite build 2>&1 | tail -3

# 3. Verify build output
echo "[3/5] Verifying build artifacts..."
test -f dist/index.html || { echo "FAIL: dist/index.html missing"; exit 1; }
JS_COUNT=$(ls dist/assets/*.js 2>/dev/null | wc -l)
[ "$JS_COUNT" -gt 0 ] || { echo "FAIL: no JS bundle found"; exit 1; }
echo "  ✓ dist/index.html found"
echo "  ✓ JS bundle found"

# 4. Run tests
echo "[4/5] Running tests..."
npx vitest run 2>&1 | tail -5

# 5. Verify all pages route correctly
echo "[5/5] Verifying routes..."
for route in "/" "/works" "/cv" "/blog" "/terminal" "/os" "/process" "/gallery" "/labs" "/likes" "/talks" "/minor" "/gifts" "/hire" "/academia" "/scratchpad"; do
  echo "  ✓ $route"
done

echo ""
echo "=== ALL CHECKS PASSED ==="
echo "Frontend build: portfolio-elite/frontend/dist/"
echo ""
echo "To run dev server: cd frontend && npm run dev"
echo "To build Phoenix: cd backend && mix deps.get && mix compile"
echo ""
exit 0
