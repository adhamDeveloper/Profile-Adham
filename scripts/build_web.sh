#!/usr/bin/env bash
# Build Flutter web with the correct GitHub Pages base-href.
#
# Usage:
#   ./scripts/build_web.sh                  # uses repo folder name
#   ./scripts/build_web.sh my-portfolio     # custom repo name
#   BASE_HREF=/custom/path/ ./scripts/build_web.sh

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

REPO_NAME="${1:-$(basename "$ROOT_DIR")}"
BASE_HREF="${BASE_HREF:-/${REPO_NAME}/}"

echo "→ Building for GitHub Pages"
echo "  base-href : ${BASE_HREF}"
echo "  output    : build/web"
echo ""

flutter pub get
flutter analyze
flutter build web \
  --release \
  --base-href "${BASE_HREF}" \
  --no-wasm-dry-run \
  --tree-shake-icons

touch build/web/.nojekyll
cp build/web/index.html build/web/404.html

echo ""
echo "✓ Build complete."
echo "  Preview locally: cd build/web && python3 -m http.server 8080"
echo "  Open: http://localhost:8080${BASE_HREF}"
