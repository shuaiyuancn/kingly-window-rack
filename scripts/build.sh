#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

SCULTA="${SCULTA:-/c/Users/me/AppData/Local/sculta/bin/sculta.exe}"
if [ ! -x "$SCULTA" ]; then
  SCULTA="$(command -v sculta || command -v sculta.exe)"
fi

MAX_BED_MM=250.0
MAX_SEG_VOL_MM3=120000.0
rm -rf out/print
mkdir -p out/print

# Helper: emit shared parameters + printable part prototypes (everything above # --- ASSEMBLY ---)
emit_protos() {
  sed '/^# --- ASSEMBLY ---/,$d' model/rack.sculta
}

# Helper: emit the LOW configuration (SEGMENTS = 3 -> 384 mm, lower shelf tier only)
emit_low() {
  sed 's/^SEGMENTS = 5/SEGMENTS = 3/' model/rack.sculta
  cat <<'EOF'
del("holder_upper_l")
del("holder_upper_r")
del("pin_upper")
del("slat_upper")
EOF
}

export_print_part() {
  local name="$1"
  local expr="$2"
  echo "--- Exporting out/print/${name}.{3mf,stl} ---"
  {
    emit_protos
    echo ""
    echo "${name//-/_} = ${expr} | align_z0(0.0)"
  } | "$SCULTA" eval --strict --scene \
    --out "out/print/${name}.3mf" \
    --out "out/print/${name}.stl" \
    -
}

echo "=== 1/5 Exporting print-ready PETG parts to out/print/ ==="
export_print_part "ladder-segment" "_seg_proto | rot(0, 90, 0)"
export_print_part "column-foot"    "_foot_proto | rot(0, 90, 0)"
export_print_part "top-cap-mid"    "_cap_mid_proto | rot(180, 0, 0)"
export_print_part "top-cap-left"   "_cap_left_proto | rot(180, 0, 0)"
export_print_part "top-cap-right"  "_cap_right_proto | rot(180, 0, 0)"
export_print_part "slat-holder"    "_slat_holder_proto | rot(0, -90, 0)"

echo "=== 2/5 Bed-size (<= ${MAX_BED_MM} mm), volume, & manifold inspect check on out/print/*.stl ==="
for stl in out/print/*.stl; do
  info="$("$SCULTA" inspect "$stl")"
  line="$(echo "$info" | grep -m1 'WT=')"
  echo "  $stl -> $line"
  if ! echo "$line" | grep -q "WT=ok NM=0 B=0"; then
    echo "FAIL: $stl is not watertight manifold" >&2
    exit 1
  fi
  dims="$(echo "$line" | sed -n 's/.*size=\[\([0-9.-]*\),\([0-9.-]*\),\([0-9.-]*\)\].*/\1 \2 \3/p')"
  read -r sx sy sz <<< "$dims"
  awk -v f="$stl" -v x="$sx" -v y="$sy" -v z="$sz" -v lim="$MAX_BED_MM" 'BEGIN {
    if (x > lim || y > lim || z > lim) {
      printf "FAIL: %s exceeds %.1f mm bed limit (size=%.2f x %.2f x %.2f mm)\n", f, lim, x, y, z > "/dev/stderr";
      exit 1;
    }
    printf "  OK: %s fits 250 mm bed (%.2f x %.2f x %.2f mm)\n", f, x, y, z;
  }'
  if [ "$stl" = "out/print/ladder-segment.stl" ]; then
    vol="$(echo "$line" | sed -n 's/.*vol=\([0-9.-]*\).*/\1/p')"
    awk -v v="$vol" -v lim="$MAX_SEG_VOL_MM3" 'BEGIN {
      if (v > lim) {
        printf "FAIL: ladder-segment.stl volume %.2f mm^3 exceeds %.1f mm^3 (120 cm^3) limit\n", v, lim > "/dev/stderr";
        exit 1;
      }
      printf "  OK: ladder-segment.stl volume %.2f mm^3 (%.2f cm^3 <= 120 cm^3)\n", v, v / 1000.0;
    }'
  fi
done

echo "=== 3/5 Building rack-low (step, 3mf, glb, png, svg) ==="
emit_low | "$SCULTA" eval --strict --scene \
  --out out/rack-low.step \
  --out out/rack-low.3mf \
  --out out/rack-low.glb \
  --render out/rack-low.png --size 1024 --view quad \
  --draw out/rack-low.svg \
  -

echo "=== 4/5 Building rack-tall (step, 3mf, glb, png, svg) ==="
"$SCULTA" eval --strict --scene \
  --out out/rack-tall.step \
  --out out/rack-tall.3mf \
  --out out/rack-tall.glb \
  --render out/rack-tall.png --size 1024 --view quad \
  --draw out/rack-tall.svg \
  model/rack.sculta

echo "=== 5/5 Rendering rack-tall-context (with sill + 335x135x80 tray, render only) ==="
{ cat model/rack.sculta; echo ""; cat model/context.sculta; } | \
  "$SCULTA" render --strict --scene \
    --out out/rack-tall-context.png --size 1200 --view iso \
    -

echo "=== Lint check (rack-tall) ==="
lint_tall="$("$SCULTA" lint --strict --scene model/rack.sculta)"
echo "$lint_tall" | head -n 10
if echo "$lint_tall" | grep -q "INTERSECTING"; then
  echo "FAIL: INTERSECTING pairs in rack-tall" >&2
  exit 1
fi
echo "  OK: 0 INTERSECTING pairs in rack-tall"

echo "=== Lint check (rack-low) ==="
lint_low="$(emit_low | "$SCULTA" lint --strict --scene -)"
echo "$lint_low" | head -n 10
if echo "$lint_low" | grep -q "INTERSECTING"; then
  echo "FAIL: INTERSECTING pairs in rack-low" >&2
  exit 1
fi
echo "  OK: 0 INTERSECTING pairs in rack-low"

echo "=== 6/6 Building test-fit plate (3mf, stl, top-view png) ==="
{ emit_protos; echo ""; cat model/test-fit.sculta; } | \
  "$SCULTA" eval --strict --scene \
    --out out/print/test-fit-plate.3mf \
    --out out/print/test-fit-plate.stl \
    --render out/test-fit-plate.png --size 1024 --view top \
    -

echo "=== Test-fit plate bed-size (<= 230 mm) & manifold inspect ==="
tf_info="$("$SCULTA" inspect out/print/test-fit-plate.stl)"
tf_line="$(echo "$tf_info" | grep -m1 'WT=')"
echo "  out/print/test-fit-plate.stl -> $tf_line"
if ! echo "$tf_line" | grep -q "WT=ok NM=0 B=0"; then
  echo "FAIL: out/print/test-fit-plate.stl is not watertight manifold" >&2
  exit 1
fi
tf_dims="$(echo "$tf_line" | sed -n 's/.*size=\[\([0-9.-]*\),\([0-9.-]*\),\([0-9.-]*\)\].*/\1 \2 \3/p')"
read -r tfx tfy tfz <<< "$tf_dims"
awk -v x="$tfx" -v y="$tfy" -v z="$tfz" 'BEGIN {
  if (x > 230.0 || y > 230.0 || z > 250.0) {
    printf "FAIL: test-fit-plate exceeds 230x230 mm limit (size=%.2f x %.2f x %.2f mm)\n", x, y, z > "/dev/stderr";
    exit 1;
  }
  printf "  OK: test-fit-plate fits 230x230 mm limit (%.2f x %.2f x %.2f mm)\n", x, y, z;
}'

echo "=== Lint check (test-fit-plate: 0 INTERSECTING, 0 CONTACT) ==="
lint_tf="$({ emit_protos; echo ""; cat model/test-fit.sculta; } | "$SCULTA" lint --strict --scene -)"
echo "$lint_tf"
if echo "$lint_tf" | grep -qE "INTERSECTING|=CONTACT"; then
  echo "FAIL: coupons intersect or touch on test-fit-plate" >&2
  exit 1
fi
echo "  OK: 0 INTERSECTING and 0 CONTACT pairs on test-fit-plate"

echo "=== Build complete ==="
ls -lh out/ out/print/
