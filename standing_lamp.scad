// =====================================================================
//  Terrarium GU10 lamp  -  STANDING version, Voron style
//  Tank: 60 x 30 x 30 cm (L x D x H), black plastic top + bottom frames.
//
//  The lamp stands at one END of the tank:
//   - a 3 mm foot plate slides under the tank's bottom frame, so the
//     tank's own weight holds the lamp down
//   - the column is taped to the end of the top and bottom frames
//   - the arm reaches over the lid; the head sits over the plants at
//     that end (head_x from the end of the tank)
//
//  Parts (Voron convention: [a] = accent colour)
//    part = "foot"     -> base block + plate that goes under the tank
//    part = "column"   -> lower column (printed lying down)
//    part = "arm"      -> upper column + arm + wiring hub (printed upside down)
//    part = "head"     -> [a] shade + GU10 socket mount
//    part = "shim"     -> 3 mm strip for under the other end of the tank
//  Preview: part = "assembly"
//
//  Hardware: M3 heat-set inserts (M3 x 5 x 4, hole d=4.0), M3 SHCS,
//  2x M3 button heads for the GU10 socket.
//
//  Coordinates: X = along the tank length (outer face of the end frame at
//  X=0, tank at X>0), Y = across the tank (centre at Y=0), Z = up from
//  the furniture.
// =====================================================================

part = "assembly";

/* ---------- Tank ---------- */
tank_l     = 600;
tank_d     = 300;
tank_h     = 300;    // including both frames
frame_h    = 16;     // height of the top / bottom frame (tape pads)
lid_clear  = 25;     // frame top to the bottom of the lamp head
head_x     = 150;    // head centre, measured in from the end of the tank

/* ---------- Foot ---------- */
plate_t    = 3;      // plate under the tank (lifts that end 3 mm -> use the shim)
plate_l    = 120;    // how far the plate goes under the tank
plate_w    = 200;    // plate width across the tank
foot_h     = 18;     // base block height
foot_pad   = 22;     // block beyond the column on the outside
foot_wy    = 100;    // base block width (Y)

/* ---------- Column / arm ---------- */
cd         = 36;     // column depth (X)
cw         = 40;     // column / arm width (Y)
ah         = 24;     // arm height
gus        = 40;     // gusset under the arm
split_z    = 190;    // where the lower column meets the upper part
lap        = 36;     // lap joint length
sock_in    = 14;     // column depth inside the foot socket
ch         = 1.5;    // Voron-style edge chamfer

/* ---------- Hub / wiring ---------- */
hub_f      = 60;     // hub octagon across flats (= head)
chamber_r  = 17;
chamber_h  = 14;
hs         = 17;     // 4x M3 x 12 SHCS hub -> head at (+-hs, +-hs)
cb_floor   = 6;
ch_r       = 7;      // mains cable channel (round cable up to ~9 mm)

/* ---------- GU10 socket (measured) + head ---------- */
sock_d        = 27.75;
sock_h        = 16;
sock_hole_gap = 14.79;
sock_hole_d   = 3.3;                  // assumed eyelet bore
sock_hole_s   = sock_hole_gap + sock_hole_d;
sock_seat     = 8;
sock_tol      = 0.8;
bulb_d        = 50;
shade_len     = 55;
ring_t        = 7;
ins_d         = 4.0;

/* ---------- Derived ---------- */
shade_ir = bulb_d / 2 + 1.5;
hh       = shade_len + sock_h + ring_t;
z_frame  = plate_t + tank_h;              // top of the tank frame (tank sits on the plate)
za       = z_frame + lid_clear + hh;      // arm underside = head top
zt       = za + ah;                       // top of everything
zm       = za + ah / 2;
xc       = -cd / 2;                       // column centre line
zb       = foot_h - sock_in;              // column bottom
lap_top  = split_z + lap;
lap_x    = [-cd + 5.5, -5.5];             // lap bolts, either side of the cable channel
lap_z    = [split_z + 9, split_z + lap - 9];
screws   = [for (sx = [-1, 1], sy = [-1, 1]) [sx * hs, sy * hs]];

// cable path: enters low on the outside of the column, ends in the hub
cable = [
    [-cd - 4, 0, zb + 40],
    [xc,      0, zb + 40 + cd / 2 + 4],
    [xc,      0, zm - 12],
    [xc + 12, 0, zm],
    [head_x - 8, 0, zm]
];

$fn = 96;

echo(str("Lower column print length: ", lap_top - zb, " mm"));
echo(str("Arm part print height: ", zt - split_z, " mm, footprint ",
         cd + head_x + hub_f / 2, " x ", hub_f, " mm"));
echo(str("Foot footprint: ", foot_pad + cd + plate_l, " x ", plate_w, " mm"));
echo(str("Lamp height: ", zt, " mm; bulb lens ~", za - hh - z_frame + 5,
         " mm above the frame top"));

/* ================= helpers ================= */

module octa(r) {
    polyhedron(
        points = [[r,0,0],[-r,0,0],[0,r,0],[0,-r,0],[0,0,r],[0,0,-r]],
        faces  = [[4,2,0],[4,1,2],[4,3,1],[4,0,3],[5,0,2],[5,2,1],[5,1,3],[5,3,0]]);
}

module chamfer_extrude(h, c = ch) {
    minkowski() {
        linear_extrude(height = h - 2 * c, center = true) offset(delta = -c) children();
        octa(c);
    }
}

module oct_prism(flats, h, c = ch) {
    minkowski() {
        translate([0, 0, c]) linear_extrude(h - 2 * c)
            rotate(22.5) circle(r = (flats / 2 - c) / cos(22.5), $fn = 8);
        octa(c);
    }
}

module path_channel(pts, r) {
    for (i = [0 : len(pts) - 2])
        hull() { translate(pts[i]) octa(r); translate(pts[i + 1]) octa(r); }
}

module corner_cut(p, sx, sz, d) {
    polygon([p + [-sx * 0.01, -sz * 0.01], p + [sx * d, -sz * 0.01], p + [-sx * 0.01, sz * d]]);
}

module chamfer_box(p0, p1, c = ch) {   // axis-aligned box from p0 to p1, chamfered
    translate((p0 + p1) / 2) minkowski() {
        cube(p1 - p0 - [2 * c, 2 * c, 2 * c], center = true);
        octa(c);
    }
}

/* ================= foot ================= */

module foot() {
    x0 = -cd - foot_pad;
    difference() {
        union() {
            // base block beside the tank
            chamfer_box([x0, -foot_wy / 2, 0], [0, foot_wy / 2, foot_h]);
            // plate under the tank, chamfered corners in plan
            translate([0, 0, plate_t / 2]) minkowski() {
                linear_extrude(plate_t - 1, center = true) offset(delta = -0.5) difference() {
                    translate([-10, -plate_w / 2]) square([plate_l + 10, plate_w]);
                    for (sy = [-1, 1]) corner_cut([plate_l, sy * plate_w / 2], -1, -sy, 15);
                }
                octa(0.5);
            }
        }
        // column socket
        translate([-cd - 0.2, -cw / 2 - 0.2, zb]) cube([cd + 0.4, cw + 0.4, foot_h]);
        translate([-cd - 0.2, -cw / 2 - 0.2, foot_h - 1]) hull() {
            cube([cd + 0.4, cw + 0.4, 0.01]);
            translate([-1, -1, 1.01]) cube([cd + 2.4, cw + 2.4, 0.01]);
        }
        // 2x M3 x 10 SHCS from below into the column
        for (x = lap_x) translate([x, 0, 0]) {
            translate([0, 0, -1]) cylinder(d = 3.4, h = foot_h, $fn = 24);
            translate([0, 0, -1]) cylinder(d = 6.2, h = zb - 3 + 1, $fn = 36);
        }
    }
}

/* ================= lower column ================= */

module column() {
    difference() {
        translate([xc, 0, (zb + lap_top) / 2]) chamfer_extrude(lap_top - zb)
            square([cd, cw], center = true);
        // lap: keep only the +Y half above split_z
        translate([-cd - 1, -cw / 2 - 1, split_z]) cube([cd + 2, cw / 2 + 1, lap + 1]);
        path_channel(cable, ch_r);
        // inserts for the lap bolts (from the joint face) and the foot screws
        for (x = lap_x, z = lap_z) translate([x, -0.01, z]) rotate([-90, 0, 0])
            cylinder(d = ins_d, h = 7, $fn = 32);
        for (x = lap_x) translate([x, 0, zb - 0.01]) cylinder(d = ins_d, h = 8, $fn = 32);
    }
}

/* ================= arm (upper column + arm + hub) ================= */

module arm_profile() {
    difference() {
        union() {
            translate([-cd, split_z]) square([cd, zt - split_z]);              // upper column
            translate([-cd, za]) square([cd + head_x, ah]);                    // arm
            polygon([[0, za + 1], [gus, za + 1], [0, za - gus]]);              // gusset
        }
        corner_cut([-cd, zt], 1, -1, 12);                                      // Voron corner
    }
}

module arm() {
    difference() {
        union() {
            rotate([90, 0, 0]) chamfer_extrude(cw) arm_profile();
            translate([head_x, 0, za]) oct_prism(hub_f, ah);
        }
        // lap: keep only the -Y half below the top of the lap
        translate([-cd - 1, 0, split_z - 1]) cube([cd + 2, cw / 2 + 1, lap + 1]);
        // lap bolts: M3 x 12 SHCS from the -Y side, counterbored
        for (x = lap_x, z = lap_z) translate([x, 0, z]) rotate([90, 0, 0]) {
            translate([0, 0, -1]) cylinder(d = 3.4, h = cw, $fn = 24);
            translate([0, 0, 6]) cylinder(d = 6.2, h = cw, $fn = 36);
        }
        // wiring chamber (open towards the head) + cable channel
        translate([head_x, 0, za - 0.01]) cylinder(r = chamber_r, h = chamber_h);
        path_channel(cable, ch_r);
        // 4x M3 x 12 SHCS hub -> head, chamfered counterbores from the top
        for (p = screws) translate([head_x + p[0], p[1], za]) {
            translate([0, 0, -1]) cylinder(d = 3.4, h = ah + 2, $fn = 24);
            translate([0, 0, cb_floor]) cylinder(d = 6.2, h = ah, $fn = 36);
            translate([0, 0, ah - 1]) cylinder(d1 = 6.2, d2 = 8.4, h = 1.11, $fn = 36);
        }
    }
}

/* ================= [a] head ================= */

module head() {
    seat_z = hh - ring_t - sock_seat;
    difference() {
        oct_prism(hub_f, hh);
        translate([0, 0, -1]) cylinder(r = shade_ir, h = seat_z + 1.01);
        translate([0, 0, -0.01]) cylinder(r1 = shade_ir + 3, r2 = shade_ir, h = 3);
        translate([0, 0, seat_z - 0.01]) cylinder(d = sock_d + sock_tol, h = sock_seat + 0.02);
        translate([0, 0, seat_z - 0.01])
            cylinder(d1 = sock_d + sock_tol + 3, d2 = sock_d + sock_tol, h = 1.5);
        for (sx = [-1, 1]) translate([sx * sock_hole_s / 2, 0, hh - ring_t - 0.01])
            cylinder(d = ins_d, h = 5.5, $fn = 32);
        translate([0, 0, hh / 2]) linear_extrude(hh)
            offset(r = 2) square([sock_hole_s - ins_d - 12, 18], center = true);
        for (p = screws) translate([p[0], p[1], hh - 8]) cylinder(d = ins_d, h = 8.01, $fn = 32);
        for (a = [45 : 90 : 315], t = [-6, 0, 6])
            rotate(a) translate([shade_ir - 1, t - 1.2, shade_len - 22]) cube([12, 2.4, 18]);
        // label on the +Y face
        multmatrix([[0, 1, 0, 0], [0, 0, 1, hub_f / 2 - 0.6], [1, 0, 0, shade_len / 2 + 6], [0, 0, 0, 1]])
            linear_extrude(2) text("LED ONLY  7W MAX", size = 4.2, halign = "center",
                                   valign = "center", font = "Liberation Sans:style=Bold");
    }
}

/* ================= shim ================= */

module shim() {   // goes under the far end of the tank so it stays level
    chamfer_box([0, -plate_w / 2, 0], [25, plate_w / 2, plate_t], 0.5);
}

/* ================= preview ================= */

c_primary = [0.17, 0.17, 0.18];
c_accent  = [0.83, 0.18, 0.16];

module tank_ghost() {
    // frames
    color([0.05, 0.05, 0.05]) for (z = [plate_t, z_frame - frame_h])
        translate([0, -tank_d / 2, z]) difference() {
            cube([tank_l, tank_d, frame_h]);
            translate([12, 12, -1]) cube([tank_l - 24, tank_d - 24, frame_h + 2]);
        }
    // glass
    %translate([2, -tank_d / 2 + 2, plate_t + frame_h]) cube([tank_l - 4, tank_d - 4, tank_h - 2 * frame_h]);
    // furniture top
    color([0.72, 0.55, 0.36]) translate([-120, -250, -20]) cube([tank_l + 200, 500, 20]);
}

if (part == "foot") {
    translate([cd + foot_pad, 0, 0]) foot();
} else if (part == "column") {
    rotate([0, 90, 0]) translate([0, 0, -zb]) column();          // inner (tape) face on the bed
} else if (part == "arm") {
    translate([0, 0, zt]) rotate([180, 0, 0]) arm();             // top face on the bed
} else if (part == "head") {
    translate([0, 0, hh]) rotate([180, 0, 0]) head();
} else if (part == "shim") {
    shim();
} else if (part == "assembly") {
    color(c_primary) foot();
    color(c_primary) column();
    color(c_primary) arm();
    color(c_accent) translate([head_x, 0, za - hh]) head();
    %translate([head_x, 0, za - ring_t - sock_h - 50]) cylinder(d = bulb_d, h = 50);
    color(c_primary) translate([tank_l - 25, 0, 0]) shim();
    tank_ghost();
}
