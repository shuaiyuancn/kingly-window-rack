#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

SCULTA="${SCULTA:-/c/Users/me/AppData/Local/sculta/bin/sculta.exe}"
if [ ! -x "$SCULTA" ]; then
  SCULTA="$(command -v sculta || command -v sculta.exe)"
fi

mkdir -p out

# Helper: emit the LOW configuration (base modules only, lower shelf tier at ~220 mm)
emit_low() {
  sed 's/^USE_EXT = 1/USE_EXT = 0/' model/rack.sculta
  cat <<'EOF'
del("upright_ext_l")
del("upright_ext_m")
del("upright_ext_r")
del("dowel")
del("splice_plate")
del("rail_ext")
del("shelf_upper")
del("pin_upper")
EOF
}

echo "=== 1/4 Building tab-bracket (3mf, stl) ==="
"$SCULTA" eval --strict --scene \
  --out out/tab-bracket.3mf \
  --out out/tab-bracket.stl \
  model/tab-bracket.sculta

echo "=== 2/4 Building rack-low (step, 3mf, glb, png, svg) ==="
emit_low | "$SCULTA" eval --strict --scene \
  --out out/rack-low.step \
  --out out/rack-low.3mf \
  --out out/rack-low.glb \
  --render out/rack-low.png --size 1024 --view quad \
  --draw out/rack-low.svg \
  -

echo "=== 3/4 Building rack-tall (step, 3mf, glb, png, svg) ==="
"$SCULTA" eval --strict --scene \
  --out out/rack-tall.step \
  --out out/rack-tall.3mf \
  --out out/rack-tall.glb \
  --render out/rack-tall.png --size 1024 --view quad \
  --draw out/rack-tall.svg \
  model/rack.sculta

echo "=== 4/4 Rendering rack-tall-context (with sill + tray, render only) ==="
{ cat model/rack.sculta; echo ""; cat model/context.sculta; } | \
  "$SCULTA" render --strict --scene \
    --out out/rack-tall-context.png --size 1200 --view iso \
    -

echo "=== Lint check (rack-tall) ==="
"$SCULTA" lint --strict --scene model/rack.sculta

echo "=== Lint check (rack-low) ==="
emit_low | "$SCULTA" lint --strict --scene -

echo "=== Inspect exported tab-bracket.stl ==="
"$SCULTA" inspect out/tab-bracket.stl

echo "=== Build complete ==="
ls -lh out/
