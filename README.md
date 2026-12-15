# Kingly window plant rack

A freestanding, height-adjustable plant rack for a deep windowsill in front of floor-to-ceiling fixed glazing. Three 3D-printed PETG truss columns form two open bays with slatted pine shelves so light and air pass through to lower plants. Every structural piece prints support-free on a 256 x 256 x 256 mm bed, and nothing screws into the sill, the window frame, or the walls.

![Tall rack on the sill with the existing metal water tray](out/rack-tall-context.png)

![Window sill with measured depth (19 cm) and water tray length (33.5 cm)](docs/window-sill.webp)

## Test-fit print first

Before committing ~1.75 kg of PETG to a full build, print `out/print/test-fit-plate.3mf` (or `.stl`). It puts six small coupons cut straight from the real part geometry onto one 206 x 180 mm plate with no supports, using about 145 g of PETG. Bambu Studio puts it at about 5 h 25 min with the full-strength settings (0.20 mm layers, 4 walls, 30% gyroid infill). The coupons only check dimensions, so 2 walls and 10% infill print them much faster without changing the fit.

![Top view of the six test-fit coupons arranged on one plate](out/test-fit-plate.png)

Have these parts on hand when the plate finishes: two M4 x 20 mm bolts with M4 hex nuts, two to four 5 x 20 mm steel dowel pins, a ~60 mm offcut of the 25 x 10.5 mm pine stripwood, and one 3.0 x 10 mm countersunk wood screw.

What each coupon checks, what a good fit feels like, and what to tune in `model/rack.sculta` if it is off:

- `coupon_seg_top` and `coupon_seg_bot` (30 x 180 mm each): slide the tenons into the mortises and bolt through with M4 x 20 mm bolts and hex nuts. The joint should seat home by firm hand pressure with no wobble, the M4 hex nut should press into the trap without spinning, and the bolt should slip cleanly through the bore. Adjust `JOINT_CLEAR` (default `0.3` mm), `M4_CLEAR_R` (default `2.2` mm), or `M4_NUT_R` (default `4.15` mm).
- `coupon_seg_pins` (48 x 180 mm) and `coupon_slat_holder` (18 x 180 mm): push two 5 x 20 mm steel pins into one row of holes on `coupon_seg_pins`, slide `coupon_slat_holder` onto the pins, then move both pins to the second row 32 mm away. Pins should push in firmly by thumb (no hammer, no rattling). Adjust `PIN_DIA` (default `5.0` mm).
- `coupon_slat_holder` stripwood pockets: drop the 60 mm pine offcut into all three pockets and check a 3.0 x 10 mm wood screw through the 3 mm floor. The wood should seat down to the floor with slight side play (no forcing or splitting the divider walls) and the screw tip should stop 3.5 mm short of the slat top. Adjust `HOLDER_SLAT_GAP` (default `0.3` mm) or `SLAT_W` (default `25.0` mm).
- `coupon_top_cap` (40 x 54 mm): test the cap mortise on `coupon_seg_top` and check that the back M4 bolt head sits recessed inside the 4 mm glass tab counterbore so a VHB pad lies flat over it. Adjust `JOINT_CLEAR` if the mortise is tight.
- `coupon_foot` (32 x 50 mm): test the foot tenon in `coupon_seg_bot` with an M4 bolt and check that your stick-on rubber or felt pad sits cleanly in the 1.5 mm underside recess.

After changing any tolerance parameter, re-run `bash scripts/build.sh` to update both the test plate and all full parts together.

## Measured and estimated dimensions

Two measurements came from a tape measure on the sill, and one came from scaling the photo.

- Sill depth: 190 mm (measured, 19 cm in the photo).
- Existing metal water tray length: 335 mm (measured, 33.5 cm in the photo; modelled at 335 x 135 x 80 mm in the context render).
- Sill length (`SILL_LEN`): 1180 mm (estimated from the photo by scaling the 335 mm tray against the sill span).

Measure the actual wall-to-wall reveal width before cutting any pine battens. Subtract 10 mm from your measured reveal width (5 mm per side so the 4 mm side tabs and 1 mm adhesive strips fit without binding) and set `SILL_LEN` in `model/rack.sculta`.

Derived dimensions at `SILL_LEN = 1180 mm`:

- Bay width: `BAY_W = (SILL_LEN - 3 * 20) / 2 = 560 mm`.
- Slat length: `SLAT_L = BAY_W - 2 = 558 mm` (1 mm clearance at each end).
- Slat spacing across 180 mm depth: three 25 x 10.5 mm pine stripwood slats laid flat (one at the front edge, one centred, one at the back edge) with two 52.5 mm gaps (`(180 - 3 * 25) / 2 = 52.5 mm`).
- Column depth: 180 mm, placed 5 mm off the glass and 5 mm back from the front lip of the 190 mm sill.
- Overall height: 431 mm for LOW (3 ladder segments, 384 mm of column plus 17 mm foot/pad and 30 mm top cap), 687 mm for TALL (5 ladder segments, 640 mm of column plus foot/pad and top cap).

## Configurations and exports

The build script generates two layouts from `model/rack.sculta`:

- LOW (`out/rack-low.*`): 3 ladder segments per column (`SEGMENTS = 3`), with one slatted shelf per bay pinned at 233 mm above the sill.
- TALL (`out/rack-tall.*`): 5 ladder segments per column (`SEGMENTS = 5`), with two slatted shelves per bay pinned at 233 mm and 489 mm.

![Low configuration orthographic and isometric views](out/rack-low.png)

Each layout exports to `.step`, `.3mf`, `.glb`, `.png` (4-view render), and `.svg` (3-view drawing). Every unique printed part also exports in print orientation on `Z = 0` to `out/print/*.3mf` and `out/print/*.stl`. The grey sill slab and 335 x 135 x 80 mm water tray appear only in `out/rack-tall-context.png` and are omitted from all CAD exports.

## Parameters to change

User parameters sit at the top of `model/rack.sculta` (all units in millimetres):

| Parameter | Default | Meaning |
| --- | --- | --- |
| `SILL_LEN` | `1180.0` | Outer width across all three columns. Measure before cutting slats. |
| `SILL_DEPTH` | `190.0` | Depth of the windowsill. |
| `COL_D` | `180.0` | Depth of the columns and shelves. |
| `COL_T` | `20.0` | Column thickness along the sill (20 x 20 mm front and back posts). |
| `SEG_H` | `128.0` | Height of one ladder segment (4 rows of the 32 mm pitch). |
| `SEGMENTS` | `5` | Stacked segments per column (`3` for LOW, `5` for TALL). |
| `SLAT_W` | `25.0` | Planed pine stripwood width (laid flat). |
| `SLAT_T` | `10.5` | Planed pine stripwood thickness. |
| `SHELF_Z1` | `233.0` | Lower shelf pin height (segment 1, row 2). |
| `SHELF_Z2` | `489.0` | Upper shelf pin height (segment 3, row 2). |

After editing any parameter, run `bash scripts/build.sh` to regenerate all CAD exports, print files, blueprints, and renders.

## Printed parts and PETG settings

All printed parts are laid flat on `Z = 0` in `out/print/` and verified to fit inside 250 x 250 x 250 mm (leaving margin on a 256 x 256 x 256 mm bed) with no supports needed. Each light-weighted `ladder-segment` uses 117.7 cm^3 of solid volume (under 120 cm^3) with 20 x 20 mm slotted posts, two 8 x 8 mm rungs, and a diagonal brace.

| File (`out/print/`) | Print size (mm) | Print orientation (on `Z = 0`) | Solid vol (cm^3) | Qty (LOW) | Qty (TALL) | Approx PETG (~55% fill) |
| --- | --- | --- | --- | --- | --- | --- |
| `ladder-segment.3mf` | 144.0 x 180.0 x 20.0 | Flat on side face (`X = -10`), pin holes vertical | 117.7 | 9 | 15 | ~82 g each |
| `column-foot.3mf` | 32.0 x 180.0 x 20.0 | Flat on side face (`X = -10`), tenons flat on bed | 58.4 | 3 | 3 | ~41 g each |
| `top-cap-mid.3mf` | 40.0 x 184.0 x 30.0 | Upside down on flat top face, glass tab pointing up | 105.9 | 1 | 1 | ~74 g |
| `top-cap-left.3mf` | 44.0 x 184.0 x 30.0 | Upside down on flat top face, both tabs pointing up | 110.4 | 1 | 1 | ~77 g |
| `top-cap-right.3mf` | 44.0 x 184.0 x 30.0 | Upside down on flat top face, both tabs pointing up | 110.4 | 1 | 1 | ~77 g |
| `slat-holder.3mf` | 18.0 x 180.0 x 24.0 | Flat on post-mating face (`X = 0`), pin bores vertical | 28.8 | 4 | 8 | ~20 g each |

Total printed parts, filament, and approximate print time (PETG 1.27 g/cm^3 at ~55% effective fill on a 256 x 256 printer):

- LOW: 19 printed parts, ~1.2 to 1.4 kg PETG.
- TALL: 29 printed parts, ~1.75 to 2.0 kg PETG.

These weights come from part volumes. Times are not listed because the volume-based guess came out about 3 times too short on the test-fit plate. For a real figure, slice one `ladder-segment.3mf` and multiply by the segment count (9 for LOW, 15 for TALL), then add the feet, caps and holders. Expect the TALL build to take a few days of printing.

Recommended PETG slicer settings (0.4 mm nozzle):

- Material: PETG (PLA softens and creeps in direct window sunlight).
- Layer height: 0.20 mm.
- Perimeters (walls): 4 perimeters (1.6 mm wall thickness) for stiff posts and strong mortise cheeks.
- Top and bottom layers: 5 layers.
- Infill: 30% gyroid on ladder segments, feet, and top caps; 40% gyroid on `slat-holder`.
- Supports: none (all parts are oriented support-free on `Z = 0`).

## Bought parts

| Item | Spec | Qty (LOW) | Qty (TALL) | Why not printed |
| --- | --- | --- | --- | --- |
| [Smooth planed pine stripwood](https://www.diy.com/departments/smooth-planed-pine-stripwood-l-2-4m-w-25mm-t-10-5mm/1793516_BQ.prd) | 2.4 m x 25 mm x 10.5 mm (B&Q `1793516_BQ`) | 2 lengths (4.8 m) | 3 lengths (7.2 m) | A printed shelf cannot span ~558 mm on a 256 mm bed. |
| Water-based varnish | Matte clear interior water-based varnish | 1 small tin | 1 small tin | Seals the pine slats against watering spills and pot condensation. |
| M4 joint bolts | M4 x 20 mm button-head or pan-head stainless | 24 | 36 | Metal bolts clamp the mortise-and-tenon joints tightly without creeping under load. |
| M4 hex nuts | M4 stainless hex nuts (7 mm across flats) | 24 | 36 | Pairs with the M4 joint bolts in the printed hex nut traps. |
| Wood screws (slats) | 3.0 x 10 mm countersunk wood screws | 12 | 24 | Screws up through the 3 mm pocket floor (7 mm into the 10.5 mm slat, never through it) so the slats brace the rack laterally. |
| Steel shelf pins | 5 x 20 mm stainless dowel pins | 8 | 16 | Steel carries shear load from wet ceramic pots without plastic creep. |
| Stick-on foot pads | 2.5 mm thick rubber or felt strip, 18 x 164 mm | 3 | 3 | Soft rubber or felt grips the sill and cushions weight better than rigid PETG. |
| Glass adhesive pads | 3M VHB 4910 clear, 1 mm thick, 40 x 30 mm | 3 | 3 | Pressure-sensitive tape bonds reliably to clean glazing. |
| Side wall strips | Removable Command-type strips, 40 x 30 mm | 2 | 2 | Stretch-release adhesive removes cleanly without peeling paint off side reveal walls. |

## Pine slat cut list and load check

At the default `SILL_LEN = 1180 mm`, `BAY_W = (SILL_LEN - 60) / 2 = 560 mm` and `SLAT_L = BAY_W - 2 = 558 mm`. Each 2.4 m length of [B&Q 25 x 10.5 mm pine stripwood](https://www.diy.com/departments/smooth-planed-pine-stripwood-l-2-4m-w-25mm-t-10-5mm/1793516_BQ.prd) yields 4 slats of 558 mm (`4 x 558 = 2232 mm`, leaving 168 mm for saw kerf and trim).

| Part | Material | Dimensions (mm) | Qty (LOW) | Qty (TALL) | 2.4 m lengths to buy |
| --- | --- | --- | --- | --- | --- |
| Shelf slats | 25 x 10.5 mm planed pine stripwood | `(SILL_LEN - 60) / 2 - 2` (558) x 25 x 10.5 | 6 (2 shelves) | 12 (4 shelves) | 2 (LOW) / 3 (TALL) |

Load check for a 558 mm span (pine elastic modulus ~9 GPa): 5 kg spread across a shelf of three slats produces about 1.7 mm of initial sag, or roughly 3 to 4 mm after long-term creep, with bending stress around 2.5 MPa against ~40 MPa for pine. A single 1 kg pot at midspan resting on two slats sags under 1 mm. Keep each shelf to about 5 kg.

Sand the cut ends and seal all four faces of every slat with two coats of matte water-based varnish before assembly.

## Adjusting height

Each ladder segment has 4 rows of 5 mm pin holes on a 32 mm pitch (`Z = 24, 56, 88, 120 mm` within each 128 mm segment), continuing smoothly across stacked segments. To move a slatted shelf up or down in 32 mm steps, lift the assembled shelf and its two slat holders off the four 5 mm steel pins (or back out the wood screws if you prefer to move one end at a time), relocate the four pins to another row, and re-seat the holders.

To grow a LOW rack (3 segments, 384 mm column) into a TALL rack (5 segments, 640 mm column) or any other height, unbolt the three top caps (2 M4 bolts per cap), stack extra printed ladder segments onto the tenons, lock each new seam with two M4 x 20 mm bolts and hex nuts, and bolt the top caps back onto the top segment.

## Fastening without drilling

The rack stands on its three padded feet; the top caps keep it from tipping forward if bumped.

Glass tabs (integrated 40 x 30 mm back face on all three top caps):
1. Wipe the glass contact zones and the 40 x 30 mm PETG faces with isopropyl alcohol and let them dry completely.
2. Stick a 40 x 30 mm piece of 3M VHB 4910 clear tape (1 mm thick) onto each glass tab face, covering the recessed M4 bolt head. With the 4 mm PETG tab wall, this fills the exact 5 mm gap to the glazing.
3. Slide the rack into position, press each glass tab firmly against the glass for 30 seconds, and leave the shelves unloaded for 24 hours so the VHB reaches full bond strength.
4. To remove VHB later without stressing the glass, saw behind the tape with braided fishing line, then roll off the leftover adhesive with your thumb and isopropyl alcohol.

Side reveal tabs (integrated 40 x 30 mm side face on `top-cap-left` and `top-cap-right`):
1. Use removable Command-type adhesive strips (40 x 30 mm) on the painted side reveal walls. Do not use VHB on paint because it bonds strongly enough to tear paint and plaster off drywall.
2. Leave the pull-tab accessible below the side tab so you can stretch-release the strips cleanly when moving the rack.

## Assembly steps

1. Print all parts in PETG from `out/print/` with no supports.
2. Cut the 25 x 10.5 mm pine stripwood slats to `SLAT_L` (558 mm at default `SILL_LEN`), sand the cut ends, and apply two coats of matte water-based varnish. Let the varnish cure fully.
3. Press an M4 hex nut into the two recessed hex nut traps on the inner post faces of every ladder segment and every top cap.
4. Stick a 2.5 mm rubber or felt pad into the underside recess of each `column-foot`.
5. Stack `SEGMENTS` ladder segments (3 for LOW, 5 for TALL) onto each foot's tenons and lock every joint with two M4 x 20 mm bolts (one front, one back). Tighten until snug without crushing the PETG cheeks.
6. Seat `top-cap-left`, `top-cap-mid`, and `top-cap-right` onto the top tenons of the three columns and lock each cap with two M4 x 20 mm bolts. The back bolt head recesses inside the 4 mm glass tab counterbore so the VHB pad sits flat.
7. Plug two 5 x 20 mm steel pins into the front and back posts at each shelf end (4 pins per shelf) and slide a `slat-holder` onto each pair of pins.
8. Lay three varnished pine slats into the pockets of each pair of holders and drive a 3.0 x 10 mm countersunk wood screw up through each 3 mm pocket floor hole into the slat (3 screws per holder, 6 per shelf). Pre-drill 1.5 mm pilot holes 6 mm deep so the thin pine ends do not split.
9. Set the assembled rack on the sill 5 mm off the glass, bond the VHB glass pads and Command side strips, and wait 24 hours before placing potted plants in drip trays on the slatted shelves.

## Regenerating CAD, print files, and renders

The build script requires Sculta (`sculta.exe` or `sculta` on `PATH`, or override via `SCULTA=/path/to/sculta.exe`):

```bash
bash scripts/build.sh
```

This evaluates all models in strict manifold mode (`--strict`), checks that every file in `out/print/*.stl` is watertight and fits inside 250 x 250 x 250 mm, verifies that `ladder-segment.stl` stays at or below 120 cm^3, runs `sculta lint` on both LOW and TALL with zero intersecting pairs, and writes:

- `out/rack-low.{step,3mf,glb,png,svg}`
- `out/rack-tall.{step,3mf,glb,png,svg}`
- `out/rack-tall-context.png`
- `out/test-fit-plate.png`
- `out/print/{ladder-segment,column-foot,top-cap-mid,top-cap-left,top-cap-right,slat-holder,test-fit-plate}.{3mf,stl}`
