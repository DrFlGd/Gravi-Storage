# Gravi-Storage

3D-printable storage for GraviTrax marble runs, written in OpenSCAD. There are two designs, one per toy size:

| Design | For | File |
|---|---|---|
| **MICRO** | GraviTrax MICRO | [`micro/micro_workshop.scad`](micro/micro_workshop.scad) |
| **Full-size** | Regular GraviTrax | [`fullsize/fullsize_workshop.scad`](fullsize/fullsize_workshop.scad) |

Each file is self-contained and is adjusted through OpenSCAD's Customizer. The two kits have different footprints, so they don't stack on each other.

![MICRO kit: rectangular and hexagonal trays](images/micro_kit.png)

![Full-size kit in standard and large sizes](images/fullsize_kit.png)

## Test status

| Part | Status |
|---|---|
| MICRO baseplate fit | Test printed, fits well |
| MICRO track lanes and latch | The first test print was loose. Both have been tightened but not reprinted yet |
| Everything else in the MICRO file, including the bins and rugged case | Checked in CAD only |
| Everything in the full-size file | Checked in CAD only. Several part sizes are estimates |

Print the small test pieces listed below before committing to a full kit.

## Making the parts

You need [OpenSCAD](https://openscad.org/) 2021.01 or newer and M3 × 25 mm screws.

1. Open a `.scad` file and show the Customizer (in 2021.01, untick **Window > Hide Customizer**).
2. Choose your settings, then press F5 to preview. The console lists sizes and, for the kits and cases, how many screws you need.
3. Pick one part under **Output > model**, press F6 to render it, then use **File > Export > Export as STL**.
4. Repeat for each part. Keep the other settings the same, or the parts may not fit together.

## MICRO

### One-kit stack

Trays that stack in any order and latch together to hold whole sets. The default settings are sized for the 63-piece and 128-piece sets together, with four baseplates.

| | Hexagonal | Rectangular |
|---|---|---|
| `kit_shape` | `hex` (default) | `rect` |
| Track tiles per tray | 62 | 96 |
| Blocks per tray | 24 | 31 |
| Tracks trays for both sets | 3 | 2 (set `kit_lane_trays` to 2) |
| Closed size | 171 × 164 × 174 mm | 169 × 164 × 152 mm |
| Latches / screws | 12 / 24 | 10 / 20 |

Both shapes fit a 180 mm bed. Use one shape for the whole stack.

Print one each of `kit_base`, `kit_blocks`, `kit_parts` and `kit_lid`, plus `kit_lanes` and `kit_latch` in the numbers above. `kit_lid_top` gives the lid either a recess that holds a baseplate for building, or a plain flat top.

**Small plates:** there are two trays of the same size, so use either or both.

- `kit_parts` has a pocket for the 7-hex plates, a marble well, a small-parts well and a large open well.
- `kit_sorted` keeps the 7-hex pocket and both small wells, and adds rows for the bent 3-hex plates and the 2-hex plates, which stand on edge. It holds about five 7-hex, 13 bent 3-hex and 12 2-hex plates (hexagonal), or 5, 16 and 18 (rectangular). Those counts assume each plate adds 6 mm to a stack (`small_plate_pitch`).

`kit_parts_tray` and `kit_sorted_tray` choose which ones appear in the preview and the latch count.

![Small plates trays](images/micro_small_plates.png)

![Closed hexagonal and rectangular kits with the flat lid](images/micro_flat_lid.png)

![Latch and joint detail](images/micro_latches.png)

**Test pieces:**

- `kit_test`: print two, plus one `kit_latch`, and add two screws. This checks the lanes, the stacking joint and the latch.
- `kit_plate_test`: checks the baseplate outline.
- `tile_gauge`: a quick check of one tile.

### Gridfinity bins

Set `model` to `gridfinity`, then choose a `layout`. The bins use the same interiors and fit settings as the kit trays.

| `layout` | Smallest bin (`grid_x` × `grid_y` × height units) | Holds |
|---|---|---|
| `tiles` | 2 × 2 × 4 | 21 track tiles |
| `plates` | 4 × 4 × 6 | Four baseplates, with four corner wells |
| `blocks` | 3 × 3 × 5 | 30 tall blocks, or 20 with cells left empty for fingers |
| `parts` | 3 × 3 × 6 | Small 7-hex plates, marbles, small parts and an open well |
| `sorted` | 3 × 3 × 6 | About five 7-hex, 12 bent 3-hex and 18 2-hex plates in their own places |
| `loose` | 2 × 2 × 5 | Two plain compartments |

`grid_x` and `grid_y` are 0 by default, which picks a size automatically. Set them for a bigger bin and it fills with as many lanes or cells as fit. A tile bin holds 55 at 3 × 3, 80 at 4 × 3 and 96 at 4 × 4. A blocks bin can also be as small as 2 × 2, with 9 cells.

For the 63-piece and 128-piece sets together, print one `plates`, two 4 × 3 `tiles`, one `blocks` and one `parts` or `sorted`. That estimate uses part counts read from the box photos.

![Gridfinity bins with example contents](images/micro_gridfinity.png)

### Rugged case

A hinged carry case for one type of piece. Choose a `layout`, then print `case_body`, `case_lid`, the number of `case_latch` shown in the console and, on wider cases, `case_handle`. The interiors and fit settings are the same as in the Gridfinity bins.

| `layout` | Holds by default | Set the size with | Outside, closed | Handle | Screws |
|---|---|---|---|---|---|
| `tiles` | 21 track tiles | `lanes`, `tiles_per_lane` | 81 × 96 × 32 mm | No | 6 |
| `plates` | Four baseplates, with four corner wells | `plates` | 152 × 179 × 36 mm | Yes | 8 |
| `blocks` | 30 tall blocks, or 20 with cells left empty for fingers | `block_columns`, `block_rows` | 152 × 126 × 32 mm | Yes | 8 |
| `parts` | Small 7-hex plates, marbles, small parts and an open well | `parts_depth` | 115 × 129 × 42 mm | No | 6 |
| `sorted` | About five 7-hex, 12 bent 3-hex and 18 2-hex plates | `parts_depth` | 130 × 146 × 42 mm | No | 6 |
| `loose` | Two plain compartments | `pocket_*`, `pockets` | 75 × 92 × 32 mm | No | 6 |

- **Handle:** it needs a case at least 133 mm wide inside, and is left out of narrower ones. A tiles case gets one from `tiles_per_lane = 14`. The opening is about 38 mm wide, enough for two or three fingers. Its strength hasn't been tested, so support a loaded case from underneath.
- **Lid:** it closes just above tiles, plates and blocks so they stay in place when the case is carried.
- **Options:** `include_insert` makes the holder a separate lift-out piece, turning off `built_in_holders` gives an empty shell, and `use_gasket` adds a groove for a TPU `case_seal`.

![Rugged case layouts](images/micro_case.png)

### Open bins

Set `model` to `bin` for a plain tray without Gridfinity feet. It takes the same layouts and size settings as the rugged case. Tiles and blocks stand above the walls so they are easy to grip.

![Open bin layouts](images/micro_open_bins.png)

## Full-size

### Stacking kit

Set `printer` to match your bed, and use one size for the whole stack.

| `printer` | Bed | Tray footprint | Rails (long / medium / short) | Track tiles | Large height tiles | Action tiles |
|---|---|---|---|---|---|---|
| `standard` (default) | 256 mm | 248 × 209 mm | 4 / 8 / 17 | 51 | 90 | 9 |
| `large` | 300 mm | 280 × 273 mm | 7 / 14 / 25 | 80 | 130 | 14 |
| `compact` | 220 mm | 200 × 209 mm | 3 / 6 / 12 | 42 | 72 | 8 |

Capacities are per tray. The trays come close to the edge of the bed, so avoid wide brims.

Enter what you own in `starter_sets`, `trax_sets` and the `extra_*` counts. The console then lists how many trays, lids, latches, baseplate docks and screws to make. For two Starter Sets, that is:

- **Standard:** 7 trays, 28 latches and 56 screws. One stack is 359 mm tall, so consider `stacks = 2`.
- **Large:** 4 trays, 16 latches and 32 screws, 208 mm tall.

Baseplates and clear levels go in a separate upright dock, `dock_left` plus `dock_right`. The large printer can make it in one piece with `dock_whole`.

### Standalone cases

Each tray type can also be a hinged case with a carry handle. Set `case_for` to the contents, then print `case_body`, `case_lid`, two `case_latch` and `case_handle`. Each case takes eight screws. The handle's strength hasn't been tested, so support a loaded case from underneath.

![Standalone full-size cases](images/fullsize_cases.png)

**Test pieces:**

- `fit_test`: checks a track tile, a height tile and rails.
- `joint_test`: print two, plus one `latch`, and add two screws.

## Adjusting the fit

| If this is wrong | Change | Direction |
|---|---|---|
| Kit latch too loose | `latch_fit` (both files) | Lower is firmer |
| MICRO tiles rattle in the kit, bins or case | `kit_gap`, and `lane_slack` for end play | Lower is tighter |
| Full-size parts too loose or tight | `gap`, and `row_slack` for end play | Lower is tighter |
| MICRO tall blocks too loose or tight | `block_gap` | Lower is tighter |

Before printing full-size trays, measure your own pieces and update the settings marked "Estimate" in the file: `stone_across`, `tile_pitch`, `rail_width`, `rail_height`, `plate_thickness`, `level_thickness` and `socket_across`. Also check `action_height` against your tallest action tile.

## Credits and license

The rugged case shell, hinges and latches embedded in both files come from `RuggedBoxV1.scad`. They have been modified: the workshop files set the sizes, and options that no part here uses (feet, dividers, box inserts and the print layout) have been removed. The original appears to be [Super Customizable Rugged Box in OpenSCAD](https://www.printables.com/model/1073708-super-customizable-rugged-box-in-openscad) by Iceman. It is listed under Creative Commons Attribution-NonCommercial-ShareAlike on Printables and Attribution-NonCommercial on [MakerWorld](https://makerworld.com/en/models/788747-super-customizable-rugged-box-in-openscad). Keep the credit and don't use these files commercially.

This is an unofficial fan project. GraviTrax is a trademark of Ravensburger, which isn't involved in it.
