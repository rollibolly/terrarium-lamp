# Terrarium E27 grow lamp: arm from the back rim, Voron style

An E27 lamp for the **SANSI 10 W full-spectrum grow bulb** (measured: 65 mm wide, reaches 55 mm below the head when screwed in) on a 60 x 30 x 30 cm ex-aquarium with the printed top rim (`stl/rim/`). A **saddle** hooks over the outer ridge of the **back** rim, on the wall side, and is taped to the back glass. An **upright with an arm** drops into the saddle and reaches over the lid. The **white [a] head**, which holds the ceramic socket, sits at the end of the arm. A white low-poly **[a] shade** screws onto the head's threaded neck.

![assembly](img/e27/assembly.png)

## How it stays put (cat-proof)
- **The ridge carries the weight.** A 4 mm bar on the saddle sits on top of the rim's outer ridge (Z 310). The saddle face rests against the outside of the rim.
- **A tall taped plate stops the lean.** A one-sided arm makes the bottom of the saddle want to swing away from the glass. The saddle's plate therefore goes **150 mm down the back glass** on VHB. That spreads the pull over a large area.
  - Rough estimate: even with a 4 kg cat landing on the head, the tape is loaded to only about 1 % of VHB 5952's tensile strength.
  - The lamp alone loads it to about 0.05 %.
- **The upright sits 35 mm deep** in the saddle and is held with 2 screws.
- **The lid stays free.** Nothing goes inside the ridge (Y ≥ 148.5), so the lid panels can still be lifted out.
- **No wire is exposed.** The cable enters the upright low on its back face, on the wall side. It runs up inside the upright and along the arm, then drops straight into the socket chamber in the head.

![section](img/e27/section.png)

## Parts (`e27_lamp.scad`, STLs in `stl/e27/`)
| File | Qty | Colour | Print orientation | Size |
|---|---|---|---|---|
| `saddle.stl` | 1 | primary | on its side, as exported | 42 x 209 x 64 mm (two truss windows save ~20 % plastic) |
| `arm.stl` | 1 | primary | on its side, as exported | 222 x 180 x 44 mm |
| `[a]_head.stl` | 1 | **accent (white)** | upside down, flat top on the bed (threaded neck up) | 88 mm across the crease, 65 mm tall |
| `[a]_shade.stl` | 1 | **accent (white)** | as exported, wide rim on the bed | 88 mm across corners, 72 mm tall, about 46 cm³ |
| `socket_spacer.stl` | 1 | any | flat, as exported | 41.4 mm across, 3 mm thick |

- **Everything fits a 350 mm Voron in one piece.** The shade is 88 mm across.
- **Bed size:** the arm needs a bed of at least **225 x 210 mm**. A Prusa MK4 (250 x 210), a 235 mm Ender, or a Voron all fit. On a smaller bed, set `head_y` to a positive value. That moves the head towards the back and shortens the arm.
- **Colours:** black (primary) for the saddle and arm, white (accent) for the head and shade. White reflects more light down onto the plants, and the low-poly facets show up well in it.
- **Material:** PETG or ASA, **not PLA**, because the bulb's heat sink sits inside the head. Use an **opaque** white, not a translucent one, so the bulb doesn't glow through the shade. No supports are needed on any part.
- **Print settings (saving material and time):**

  | Parts | Layer | Walls | Top/bottom | Infill |
  |---|---|---|---|---|
  | saddle, arm (black) | 0.28–0.3 mm (or a 0.6 mm nozzle) | 4 | 5 | 15 % gyroid |
  | head (white) | 0.2 mm | 4 | 5 | 15 % gyroid |
  | shade (white) | 0.2 mm | 6 (the 2.4 mm wall prints solid) | 5 | — |

  The strength comes from the walls; the loads are small, so more infill only adds weight and time. Print the shade's outer wall slowly for a clean finish. If the bulb still shows through, add 1–2 walls on the shade.

## Shade
![head and shade](img/e27/head_shade.png)

- **Head and shade match:** the head uses the same low-poly language. Its bottom ring is the same octagon as the shade's top ring, so the two mirror each other across the fluted collar. It swells to a crease turned 22.5°, then narrows to a flat top sized for the arm. It has triangular vents in its four diagonal lower facets, and "LED ONLY" is debossed in the front (room side) and back upper facets. Tune it with `head_rm` (crease size) and `head_zm` (crease height). It prints upside down, flat top on the bed, without supports.
- **Slim low-poly shade, sized to the real bulb:** under the fluted collar, a short flare (octagon turned 22.5°) leads into a straight faceted skirt, so the sides break into triangular facets with no bulge. Inside it is 77 mm across the flats and 83 mm across the corners, which leaves **about 6 mm around the 65 mm bulb**. The rim is `shade_over` (5 mm) below the bulb face, so you don't look straight at the bulb from the side. Every facet is steeper than 45°, so it prints rim down without supports. Change the shape in `shade_tiers`; the first radius (40.6 mm) must stay, because it matches the printed head. **Vents:** 24 narrow slots (3 mm wide), three in each of the 8 diamonds where the flare meets the skirt, let hot air out at the bulb's heat sink. Each slot's top closes in a steep point (60° from horizontal, `vent_tip`), so there is no flat or shallow edge to droop. That matters for ASA printed with little part cooling, where the old triangular vents sagged. `vent_w` and `vent_slots` set their width, position and length.
- **Collar joint, printable without supports:** the round threaded collar is narrower than the octagonal bowl's corners. Without help, its underside would hang in mid-air over the bowl's corners. A solid 45° cone runs from the bottom of the thread out to the bowl wall all the way round, so every layer sits on the one below. The only remaining overhang is the thread itself, which has 43° flanks and prints like the head's thread.
- **Thread, no screws:** a rounded single-start thread, like a jar lid. It is 6 mm pitch, 1.8 mm deep with 0.4 mm clearance, so it takes 2 turns to screw on. The male thread is on the head's 12 mm neck and the female thread is in the shade's collar.
  - The rounded profile prints cleanly with no supports in both parts.
  - Screw the shade on until its collar meets the head. It is modelled to sit there with its facets lined up with the head's octagon. Real prints may end up a few degrees off.
- **Bulb:** the shade goes on first, and the bulb is put in through the open bottom. The two measured values are `bulb_d` (65 mm, widest part) and `bulb_out` (55 mm, from the neck end of the head to the bulb face). They set the shade length and the lamp height. If you change bulbs, update them and re-export `[a]_shade.stl` (and `arm.stl` for the printed arm).
  - The neck bore is 56 mm. That only has to clear the narrow part of the bulb just below the cap.

![shade section](img/e27/shade_section.png)
![shade and bulb cutaway](img/e27/shade_bulb_fit.png)

## V-slot version (2020 extrusions)
![V-slot version](img/e27/assembly_vslot.png)

Instead of the printed `arm.stl`, two pieces of cut 2020 V-slot form the upright and the beam. Three small printed blocks hold them: a saddle with a 20 x 20 pocket, a corner block, and a plain end block that clamps the beam end onto the head. Preview it with `arm_style = "vslot"`.

**The saddle and the corner block are split in two halves** down their middle (left `_l` and right `_r`). Each half prints **outer face down, as exported**, so its extrusion socket is a channel open to the top: no bridged ceilings, no supports. The extrusion holds each pair together: each half has its own M5 screws into the extrusion's side slot, so no extra joining screws are needed.

**Tongue and groove:** each pair locks together on long ribs, not pins.
- The `_r` half has raised ribs on its cut face, 5 mm wide at the base, 2 mm tall, with 45° sides. The `_l` half has matching grooves with 0.15 mm clearance per side.
- **Saddle:** a rib on each side of the upright's sleeve, and one down the glass plate.
- **Corner block:** an L-shaped pair under the beam and down the gusset.
- The ribs centre the halves along their whole length and take the side load, so the halves can't slide on each other.
- Both halves print cut face up, so the ribs stand up and the grooves are open at the top: no supports.
- If a joint is tight, sand the rib flanks lightly, or raise `rib_clr` and re-export the `_l` halves.

![ribs and grooves](img/e27/vslot_pins.png)

![section through the joined saddle halves](img/e27/vslot_joint.png)

**The end block is one piece.** It prints **upside down, flat top on the bed**, so its beam channel is open to the top too.

**Overhangs:**
- Every counterbore whose screw head ends up on the bed side has two sacrificial bridging layers modelled in. The first layer over the step leaves a slot as wide as the hole; the next leaves a square. Each layer is a short bridge between solid walls, so nothing prints in mid-air.
- They are sized for 0.3 mm layers (`lay`); at 0.28 mm they still work.
- The end block's M5 holes lie sideways, so they are teardrops pointing up.
- What's left is the debossed TERRARIUM lettering on the saddle, a few mm² in all.

| File (`stl/e27/vslot/`) | Qty | Colour | Size of one half |
|---|---|---|---|
| `saddle_vslot_l.stl`, `saddle_vslot_r.stl` | 1 each | primary | 209 x 45 x 32 mm (one half) |
| `corner_vslot_l.stl`, `corner_vslot_r.stl` | 1 each | primary | 71 x 66 x 18 mm (one half) |
| `end_vslot.stl` | 1 | primary | 49 x 39 x 24 mm |
| `[a]_head.stl`, `[a]_shade.stl` | 1 each | accent | same as above |

![V-slot halves on the bed](img/e27/vslot_print_halves.png)

- **End block:** a plain chamfered box, 23 cm³.
  - The beam lies **directly on the head's flat top**. The box is an inverted U over its last 35 mm.
  - It holds the head with 2 M3 x 20 SHCS into the head's two rear inserts, beside the beam. The front two inserts stay empty.
  - Two M5 screws go into the beam's side slots.
  - In front of the beam end, the channel is open over the head's wire hole, so the cable drops out of the top slot straight into the head.

![V-slot close-up](img/e27/vslot_close.png)

- **Adjustable height:** the saddle's socket is a **sleeve open at both ends**. The upright slides through it and can stick out below the saddle, behind the back glass. Loosen the two saddle M5 screws, slide the whole lamp up or down, and tighten them again.
  - The two screws sit one high and one low in the sleeve (54 mm apart), so the upright can't tilt.
  - **Range with the 300 mm upright:** the bulb face goes from **10 to about 147 mm** above the rim; the default is 40.
    - At the bottom, the shade rim is 5 mm above the rim and lid.
    - At the top, the upright still covers the lower T-nut and goes 72 mm into the saddle.
  - The cable comes out of the bottom end of the upright's back slot, behind the tank.
  - In the model, `bulb_gap` is the height setting and `vs_up_len` the upright length. OpenSCAD prints the range in the console; cut a longer upright for more height.
  - The saddle has no truss windows in this version, because the sleeve runs where they were.

![height range](img/e27/vslot_height_range.png)

- **Cut lengths:** upright **300 mm** (sets the height range), beam **169.6 mm**. Cut square and deburr. A different bulb never needs new blocks or cuts: it only changes the height you set.
- **Assembly:** put the T-nuts in the slots, lay both halves round the extrusion, and tighten the M5 screws. Tape both saddle halves to the glass together, as one piece.
- **Plastic:** the blocks are about 330 cm³ solid, against about 640 cm³ for the printed saddle and arm. Their print time is much shorter, because no part is longer than 210 mm.
- **Fixing:** M5 x 10 button heads into drop-in T-nuts in the side slots, one per extrusion in every half: 2 in the saddle, 4 in the corner block, 2 in the end block. The saddle's screw heads sit in deep counterbores, so use a long 3 mm hex key. The sockets have 0.2 mm clearance per side; if your extrusion is tight, change `vs_c`.
- **Cable:** it runs in the upright's **back** slot and the beam's **top** slot. Grooves in the corner block take it round the corner, and the end block drops it straight into the head. Cover the open slot lengths with a 2020 slot cover strip, so the cable is hidden and cats can't hook it. A flat or round cable of up to about 6 mm fits in the slot.

Extra hardware for this version: 8 M5 x 10 button heads (ISO 7380), 8 M5 drop-in T-nuts, a slot cover strip about 300 mm long, and 2 M3 x 20 SHCS from the end block into the head's rear inserts (instead of the printed arm's 4 M3 x 20). The 2 M3 inserts in the upright and the 2 M3 x 8 saddle screws are not needed.

## Socket and bulb sizes
These were measured on your socket, following [img/e27/measure_socket.svg](img/e27/measure_socket.svg):

| Letter | Parameter | Value | What it is |
|---|---|---|---|
| A | `sock_d` | **40.77** | widest diameter of the ceramic body. The pocket is 41.77 (+1 mm clearance) |
| B | `sock_h` | **45.35** | height, from the mouth rim to the top of the raised bar |
| C | `sock_hole_s` | **17.78** | centre distance of the 2 mounting holes |
| D | `ins4_d` | 5.6 | holes measured 4.15 mm, so **M4** screws into M4 heat-set inserts |
| E | — | ~7 | hole depth through the bar. With the 3 mm spacer the screws are **M4 x 14** (M4 x 16 also fits) |

### Socket spacer
The socket's bar would sit flat against the head plate, leaving no room for the leads from the terminals to the wire hole. (The groove under the plate was modelled in the wrong place, so the printed head doesn't have it.) `socket_spacer.stl` is a 3 mm thin wheel that goes between the plate and the socket:
- **Shape:** an outer ring locates it in the pocket. A bar across the middle sits under the socket's raised bar and carries the two M4 screws, so it can't move.
- **Wire room:** everything else is open, so the 2.5 mm leads lie in the full 3 mm thickness. The windows either side of the bar lead straight to the wire hole.
- **Lead crossing:** a 5 mm slot through the middle of the bar lets the second lead cross under the socket's bar to the far terminal.
- **Effect on the lamp:** the socket and bulb sit 3 mm lower in the head. The measured `bulb_out` already includes this. `sock_space` (thickness), `spc_w` (bar width), `spc_ring` and `spc_slot` set it, and the lamp height in the model accounts for it.

![socket spacer](img/e27/socket_spacer.png)
![socket spacer section](img/e27/socket_spacer_section.png)

### Bulb
Measured with the bulb screwed in (socket and spacer fitted): **`bulb_out` = 55 mm** from the end of the head's threaded neck to the bulb face, and **`bulb_d` = 65 mm** at its widest. They set the shade length (72 mm) and the lamp height: the bulb face sits `bulb_gap` above the rim, and the shade rim 5 mm lower.

## Other settings
| Parameter | Value | Meaning |
|---|---|---|
| `lamp_x` | 0 | position along the tank. ±150 to ±200 puts more light on one end |
| `head_y` | 0 | head position front-to-back. 0 is the middle of the tank; positive values are towards the back |
| `bulb_gap` | 40 | bulb face above the rim. That is about 30 cm from the soil, within SANSI's 30–90 cm range |
| `plate_dn` | 150 | how far the taped plate reaches down the back glass |

## Hardware
| Qty | Part | Used for |
|---|---|---|
| 6 | M3 heat-set insert M3 x 5 x 4 | 4 in the top of the head, 2 in the back face of the upright |
| 2 | M4 heat-set insert, short (M4 x 6, hole d 5.6) | socket screws, in the 8 mm head plate |
| 4 | M3 x 20 SHCS | arm to head, from the top |
| 2 | M3 x 8 SHCS | saddle to upright, from the back |
| 2 | M4 x 14 pan or cheese head screw (M4 x 16 also fits) | socket to head through the spacer, driven from inside the socket cup |
| 1 | cable tie | strain relief at the socket |
| — | 2-core round mains cable, up to 9 mm, with plug | goes to the smart plug |
| — | 3M VHB tape (e.g. 5952) | saddle plate to the back glass, and saddle to the rim face |
| 1 | SANSI 10 W grow bulb, E27 | **LED only** |

## Assembly
1. **Inserts:** press 4 into the top of the head, 2 into the head plate inside the socket pocket, and 2 into the back face of the upright.
2. **Cable:** push the mains cable into the hole low on the back of the upright. Feed it up and along the arm until it comes out under the arm end. Leave about 15 cm out.
3. **Socket:** put the cable through the head's wire hole and connect it to the socket terminals. Put a cable tie tightly around the cable just above the terminals. Drop the spacer into the pocket with its holes over the inserts. Lay the leads in its windows, and take the second lead through the slot in the bar to the far terminal. Push the socket in and fix it with 2 M4 x 14 screws through its base holes and the spacer. Use a long screwdriver through the mouth.
4. **Head to arm:** screw the arm to the head with 4 M3 x 20 screws from the top.
5. **Saddle:** clean the back glass and the rim face with isopropyl alcohol. Put VHB on the plate and on the rim side of the saddle. Hang the saddle on the back ridge and press it firmly for 30 s. Wait 24 h before loading it, so the tape reaches full strength.
6. **Lamp:** drop the upright into the saddle and fix it with 2 M3 x 8 screws from the back.
7. **Shade:** screw the shade onto the head's neck by hand until the collar is snug against the head. Don't force it.
8. **Finish:** put the bulb in through the bottom of the shade, plug into the smart plug, and set an 8–12 h timer. The bulb is IP20, so keep the lid on so that condensation doesn't reach it.

> ⚠️ Mains voltage. All live parts are inside the head, and no metal is exposed (double-insulated by design). If you are not comfortable wiring 230 V, have it checked before you plug it in.

## Other versions in this folder
- `standing_lamp.scad` (`stl/standing/`, `img/standing/`): GU10 standing lamp at one end of the tank, with its foot slid under the tank.
- `terrarium_lamp.scad` (`stl/*.stl`): GU10 wall-mounted version, still containing the tilting-hinge experiment that was dropped.
- `stl/rim/`: the printed rim this lamp sits on (reference only).
