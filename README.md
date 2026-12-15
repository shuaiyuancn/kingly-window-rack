# Kingly window plant rack

A freestanding, height-adjustable plant rack sized for a deep windowsill in front of floor-to-ceiling fixed glazing. Three 18 mm birch plywood uprights form two open bays with 8 mm clear cast acrylic shelves so light still reaches plants on the lower tiers. Nothing screws into the sill, the window frame, or the walls.

![Tall rack on the sill with the existing metal water tray](out/rack-tall-context.png)

![Window sill with measured depth (19 cm) and water tray length (33.5 cm)](docs/window-sill.webp)

## Measured and estimated dimensions

Two numbers in this design came from a tape measure on the sill, and one came from the photo.

- Sill depth: 190 mm (measured, 19 cm in the photo).
- Existing metal water tray length: 335 mm (measured, 33.5 cm in the photo).
- Sill length (`SILL_LEN`): 1180 mm (estimated from the photo by scaling the 335 mm tray at ~390 px against the ~1385 px sill span).

Measure the actual wall-to-wall reveal width before cutting any wood or acrylic. Subtract 10 mm from your measured reveal width (5 mm per side so the 4 mm side brackets and 1 mm adhesive strips fit without binding) and put that number into `SILL_LEN` in `model/rack.sculta`.

Every other horizontal length derives from `SILL_LEN`:

- Bay width: `BAY_W = (SILL_LEN - 3 * 18) / 2` (563 mm at `SILL_LEN = 1180`).
- Acrylic shelf length: `SHELF_L = BAY_W - 2` (561 mm, leaving 1 mm clearance at each end).
- Upright depth: 180 mm, placed 5 mm off the glass and 5 mm back from the front lip of the 190 mm sill.
- Overall height: 422 mm for the LOW build (452 mm to the top of the anti-tip tabs), 722 mm for the TALL build (752 mm to the top of the tabs).

## Configurations and CAD files

The build script outputs two layouts from the same parametric model:

- LOW (`out/rack-low.*`): base uprights only (420 mm tall on 2 mm rubber feet), with one shelf tier pinned at 224 mm above the sill.
- TALL (`out/rack-tall.*`): base uprights plus 300 mm extension uprights stacked on top, with shelf tiers pinned at 224 mm and 480 mm.

![Low configuration orthographic and isometric views](out/rack-low.png)

Each configuration exports to `.step` (CAD), `.3mf`, `.glb`, `.png` (4-view render), and `.svg` (3-view drawing). The 3D-printable anti-tip bracket exports on its own as `out/tab-bracket.3mf` and `out/tab-bracket.stl`. The sill slab and 335 x 135 x 80 mm water tray appear only in `out/rack-tall-context.png` and are left out of all CAD exports.

## Parameters to change

All user parameters sit at the top of `model/rack.sculta` (units are millimetres):

| Parameter | Default | Meaning |
| --- | --- | --- |
| `SILL_LEN` | `1180.0` | Outer width of the rack across all three uprights. Measure before cutting. |
| `SILL_DEPTH` | `190.0` | Depth of the windowsill. |
| `UPRIGHT_D` | `180.0` | Depth of the uprights and acrylic shelves. |
| `PLY_T` | `18.0` | Birch plywood thickness. |
| `BASE_H` | `420.0` | Height of the base upright module. |
| `EXT_H` | `300.0` | Height of the optional extension module. |
| `SHELF_Z1` | `224.0` | Lower shelf pin height (`96 + 4 * 32`). |
| `SHELF_Z2` | `480.0` | Upper shelf pin height (`96 + 12 * 32`). |

After changing any value, run `bash scripts/build.sh` to regenerate every CAD file, blueprint, and render.

## Bill of materials

| Item | Material / spec | Qty (LOW) | Qty (TALL) |
| --- | --- | --- | --- |
| Birch plywood sheet | 18 mm Baltic birch ply | 1 (from ~0.4 m^2) | 1 (from ~0.6 m^2) |
| Pine batten | 18 x 40 mm planed pine | 2.5 m | 3.6 m |
| Clear cast acrylic | 8 mm cast acrylic (shelves) | 2 shelves | 4 shelves |
| Rubber foot pads | 2 mm adhesive EPDM or silicone strip | 3 (18 x 176 mm) | 3 (18 x 176 mm) |
| Shelf support pins | 5 mm steel pins, 15 mm long | 8 | 16 |
| Hardwood dowels | 8 x 40 mm fluted beech dowels | 0 | 6 |
| Aluminium splice plates | 3 x 44 x 80 mm flat bar, 4x 4.5 mm holes | 0 | 6 |
| Anti-tip L-brackets | 3D-printed PETG (`out/tab-bracket.3mf`) | 5 | 5 |
| Glass adhesive pads | 3M VHB 4910 clear, 1 mm thick, 40 x 30 mm | 3 | 3 |
| Side wall strips | Removable Command-type strips, 40 x 30 mm | 2 | 2 |
| Wood screws (rails) | 4.0 x 45 mm countersunk wood screws | 8 | 12 |
| Wood screws (brackets) | 4.0 x 25 mm wood screws (into upright tops) | 5 | 5 |
| Wood screws (splice plates) | 4.0 x 14 mm pan-head wood screws | 0 | 24 |

Print `out/tab-bracket.3mf` in PETG (PLA creeps in warm window sun). Lay the bracket flat on its `Z = 0` face with no supports, 4 perimeters, and 30% gyroid or grid infill. Print 2 standard copies (right glass tab, right side tab) and 3 copies mirrored along X in your slicer (left glass tab, middle glass tab, left side tab).

## Cut list

With the default `SILL_LEN = 1180 mm`, `BAY_W` is 563 mm and `SHELF_L` is 561 mm. If you change `SILL_LEN`, recalculate `BAY_W = (SILL_LEN - 54) / 2` and `SHELF_L = BAY_W - 2`.

| Part | Material | Dimensions (mm) | Qty (LOW) | Qty (TALL) |
| --- | --- | --- | --- | --- |
| Base uprights | 18 mm birch ply | 180 x 420 | 3 | 3 |
| Extension uprights | 18 mm birch ply | 180 x 300 | 0 | 3 |
| Back rails | 18 x 40 mm pine | `BAY_W` (563) | 4 | 6 |
| Shelves | 8 mm clear cast acrylic | `SHELF_L` (561) x 180 | 2 | 4 |
| Splice plates | 3 mm aluminium flat bar | 44 x 80 | 0 | 6 |
| Rubber feet | 2 mm rubber strip | 18 x 176 | 3 | 3 |

## Drilling layout

All shelf-pin holes are 5 mm diameter on a 32 mm vertical pitch, in two columns set 37 mm in from the front and back edges of each upright. The first row sits 96 mm above the sill (94 mm up from the bottom edge of the 18 mm base upright, since the rubber foot adds 2 mm).

- Base upright pin rows (10 rows): 96, 128, 160, 192, 224, 256, 288, 320, 352, and 384 mm above the sill.
- Extension upright pin rows (8 rows): 448, 480, 512, 544, 576, 608, 640, and 672 mm above the sill.
- End uprights: drill 10 mm deep blind holes on the inner face only.
- Middle upright: drill 8 mm deep blind holes on both faces, leaving a 2 mm center web so pins at the same height in both bays do not collide.
- Dowel holes: drill two 8 mm holes, 21 mm deep, into the top edge of every base upright and the bottom edge of every extension upright, centered on the 18 mm thickness and 45 mm either side of the depth centerline (90 mm apart).
- Splice plates: drill four 4.5 mm holes in each 44 x 80 mm plate, 15 mm in from the short ends (50 mm apart along Y) and 11 mm from the long edges (22 mm apart along Z).

## Adjusting height

Shelf height changes in 32 mm increments by lifting an acrylic shelf off its four steel pins and moving the pins to another row. Every shelf sits 2.4 mm above the pin centerline, so the 224 mm pin row puts the shelf top at about 234 mm, and the 480 mm pin row puts the upper shelf top at about 490 mm.

To convert a LOW rack into a TALL rack later, unscrew the five anti-tip brackets from the top of the base uprights, drop six 8 x 40 mm dowels into the pre-drilled top holes, set the three 300 mm extension uprights on top, screw on the six aluminium splice plates (one on each face of every joint) and the two upper back rails, then re-mount the anti-tip brackets on the new top edge.

## Fastening without drilling

The rack rests on its rubber feet and stays upright under its own footprint; the top brackets only stop it from tipping forward if knocked.

Glass tabs (3 brackets, one at the back-top of each upright):
1. Wipe the glass contact zones and the 40 x 30 mm PETG bracket faces with isopropyl alcohol and let them dry completely.
2. Apply a 40 x 30 mm piece of 3M VHB 4910 clear tape (1 mm thick) to each bracket face. With the 4 mm bracket wall, this fills the exact 5 mm gap between the uprights and the glass.
3. Slide the rack into position, press each glass tab firmly against the glazing for 30 seconds, and leave the rack unloaded for 24 hours so the VHB reaches full bond strength.
4. To remove VHB later without stressing the glass, saw gently behind the tape with braided fishing line, then roll off the leftover adhesive with your thumb and isopropyl alcohol.

Side reveal tabs (2 brackets, one at the front-top of each end upright):
1. Use removable Command-type adhesive strips (40 x 30 mm) on the painted side reveal walls. Do not use VHB on paint because it bonds strongly enough to pull paint and plaster off drywall.
2. Leave the pull-tab accessible below the bracket so you can stretch-release the strips cleanly when moving the rack.

## Assembly steps

1. Cut the plywood uprights, pine rails, aluminium splice plates, and acrylic shelves to size. Sand all plywood edges and seal the birch ply and pine rails with two coats of matte water-based polyurethane so watering spills do not swell the wood.
2. Drill the 5 mm shelf-pin holes using a 32 mm jig (or clamp all three uprights together to transfer marks accurately) and drill the 8 mm dowel holes in the mating ends.
3. Stick a 2 mm rubber strip to the bottom edge of each base upright.
4. Screw the lower pine back rails (bottom edge 60 mm above the sill) and the base-top back rails (flush with the top of the base uprights) between the uprights at the glass-side edge. Pre-drill through the uprights and countersink the outer faces.
5. If building the TALL configuration, insert the six 8 mm dowels into the base uprights (dry fit so you can still disassemble later), seat the extension uprights on top, fasten the six aluminium splice plates across the seams, and screw in the top extension rails.
6. Screw the three glass anti-tip brackets and two side anti-tip brackets onto the top edges of the uprights.
7. Set the rack on the sill, check that it sits 5 mm off the glass, and bond the VHB glass pads and Command side strips. Wait 24 hours before loading the shelves.
8. Insert the 5 mm shelf pins at your chosen rows and lay in the 8 mm acrylic shelves. Keep plants in drip trays on the shelves. The bottom back rail leaves about 165 mm of clear sill depth in front of it, so the existing water tray (about 135 mm deep) still fits on the sill. Anything deeper goes on an acrylic shelf.

## Regenerating CAD and renders

The build script requires Sculta (`sculta.exe` or `sculta` on `PATH`, or override via `SCULTA=/path/to/sculta.exe`):

```bash
bash scripts/build.sh
```

This evaluates all models in strict manifold mode (`--strict`), runs `sculta lint` on both configurations, inspects `out/tab-bracket.stl`, and writes all outputs under `out/`:

- `out/rack-low.{step,3mf,glb,png,svg}`
- `out/rack-tall.{step,3mf,glb,png,svg}`
- `out/tab-bracket.{3mf,stl}`
- `out/rack-tall-context.png`
