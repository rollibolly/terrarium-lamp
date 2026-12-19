// =====================================================================
//  Terrarium GU10 lamp  -  wall-mounted, Voron style, tilting head
//  Tank: 60 x 30 x 30 cm, black plastic top frame, glass lid panels.
//
//  Parts (Voron convention: [a] = accent colour, everything else primary)
//    part = "wall_plate"  -> screws to the wall
//    part = "wall_arm"    -> slides into the plate; wiring hub + hinge ear
//    part = "hub_cap"     -> [a] closes the wiring hub
//    part = "knuckle"     -> hinge tongue, screws onto the head
//    part = "head"        -> [a] shade + GU10 socket mount
//  Preview: part = "wall_assembly" (set `tilt` to see the head tilted)
//
//  The head tilts along the tank length (+-30 deg) on a toothed (Hirth)
//  joint: 48 teeth = 7.5 deg steps, clamped by one M5 bolt. A cat cannot
//  knock it out of position - the teeth have to be lifted apart.
//
//  Hardware: M3 heat-set inserts (M3 x 5 x 4, hole d=4.0), M3 SHCS,
//  M3 button heads for the GU10 socket, 1x M5 x 20 SHCS + M5 nyloc nut.
//
//  Coordinates (assembly): X = along the tank length,
//  Y = into the tank (outer face of the back frame at Y=0),
//  Z = up (top of the frame at Z=0).
// =====================================================================

part = "wall_assembly";
tilt = 0;            // preview only: head tilt in degrees (-30..30, 7.5 steps)

/* ---------- Tank ---------- */
tank_d     = 300;    // outer front-to-back depth (head sits over the middle)
rim_w      = 12;     // top width of the black frame (preview only)
rim_h      = 16;     // height of the frame (preview only)
lid_clear  = 25;     // gap between the frame top and the bottom of the lamp head

/* ---------- Wall mount ---------- */
wall_gap   = 50;     // wall to the OUTER face of the back frame (measured)
post_h     = 80;     // how far the arm's post goes into the wall plate
plate_w    = 100;    // wall plate width
plate_t    = 14;     // wall plate thickness
dt         = 8;      // dovetail depth
dt_a       = 18;     // dovetail half-width at the plate face
dt_tol     = 0.3;    // sliding clearance per side
wall_screw = 4.5;    // wall screw shank hole (4 mm wood screws + plugs)

/* ---------- GU10 ceramic socket (measured) ---------- */
sock_d        = 27.75;               // body diameter
sock_h        = 16;                  // body height, face to back
sock_hole_gap = 14.79;               // inner edge to inner edge of the 2 brass holes
sock_hole_d   = 3.3;                 // bore of the brass eyelets (assumed)
sock_hole_s   = sock_hole_gap + sock_hole_d;   // centre distance (~18.1)
sock_seat     = 8;                   // locating recess depth
sock_tol      = 0.8;
bulb_d        = 50;                  // GU10 bulb diameter
shade_len     = 55;                  // shade depth below the socket face
ring_t        = 7;                   // ring above the socket (2 inserts)

/* ---------- Arm / body ---------- */
bw         = 60;     // width across flats of arm, hub, knuckle flange and head
rd         = 24;     // post thickness (Y)
ah         = 24;     // arm height
gus        = 35;     // gusset under the arm/post corner
reach      = tank_d / 2;
ch         = 1.5;    // Voron-style edge chamfer on everything

/* ---------- Wiring hub ---------- */
hub_h      = 30;     // hub height (hangs 6 mm below the arm)
chamber_r  = 15;     // wiring chamber (2x Wago 221-412)
floor_t    = 3;      // hub floor under the chamber
cap_t      = 4;      // [a] hub cap thickness
ch_r       = 7;      // mains cable channel (round cable up to ~9 mm)
lead_r     = 3.2;    // socket lead channel through the knuckle
hs         = 17;     // M3 screw pattern (+-hs, +-hs) for cap and knuckle

/* ---------- Hinge ---------- */
re         = 16;     // radius of the ear / tongue disc
et         = 10;     // ear thickness (Y)
tt         = 12;     // tongue thickness (Y)
th         = 1.2;    // tooth height at the outer radius
tooth_n    = 48;     // 48 teeth -> 7.5 degree steps
tooth_ri   = 5;      // inner radius of the toothed ring
play       = 0.15;   // axial play between the toothed faces
flange_t   = 5;      // knuckle flange on top of the head
neck_l     = 24;     // flange top to hinge axis: clearance for +-30 deg tilt

/* ---------- Inserts ---------- */
ins_d      = 4.0;    // heat-set insert hole (M3 x 5 x 4)

/* ---------- Derived ---------- */
shade_ir = bulb_d / 2 + 1.5;
hh       = shade_len + sock_h + ring_t;   // head height
z_ht     = lid_clear + hh;                // head top
zp       = z_ht + flange_t + neck_l;      // hinge axis
zhb      = zp + re + 1.5;                 // hub bottom
zt       = zhb + hub_h;                   // top of arm / hub / plate
za       = zt - ah;                       // arm underside
zm       = za + ah / 2;
ky       = th + play;                     // tongue back face (relative to reach)
yl       = ky + tt / 2;                   // lead channel Y (relative to reach)
pitch    = 360 / tooth_n;

yw  = -wall_gap;
yp  = yw + plate_t;
pb  = zt - post_h;
lock_z = pb + post_h / 2;

screws = [for (sx = [-1, 1], sy = [-1, 1]) [sx * hs, sy * hs]];

$fn = 96;

echo(str("Wall plate: top edge ", zt, " mm above the top of the tank frame"));
echo(str("Wall arm print footprint: ", reach + bw / 2 - (yp - dt), " x ", bw, " mm"));
echo(str("GU10 socket screws: 2x M3 x ", ceil((sock_h + 3) / 5) * 5, " button head"));
echo(str("Hinge bolt: M5 x ", ceil((tt - 5 + ky + et) / 5) * 5, " SHCS + M5 nyloc nut"));

/* ================= Voron-style helpers ================= */

module octa(r) {
    polyhedron(
        points = [[r,0,0],[-r,0,0],[0,r,0],[0,-r,0],[0,0,r],[0,0,-r]],
        faces  = [[4,2,0],[4,1,2],[4,3,1],[4,0,3],[5,0,2],[5,2,1],[5,1,3],[5,3,0]]);
}

module chamfer_extrude(h, c = ch) {   // 2D -> centred extrusion, all edges chamfered
    minkowski() {
        linear_extrude(height = h - 2 * c, center = true) offset(delta = -c) children();
        octa(c);
    }
}

module oct_prism(flats, h, c = ch) {  // octagon, flats on +-X/+-Y, chamfered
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

module corner_cut(p, sy, sz, d) {
    polygon([p + [-sy * 0.01, -sz * 0.01], p + [sy * d, -sz * 0.01], p + [-sy * 0.01, sz * d]]);
}

module teardrop2d(r, dir = 1) {       // tip towards +Y (dir=1) or -Y (dir=-1)
    hull() {
        circle(r, $fn = 32);
        polygon([[-r / sqrt(2), dir * r / sqrt(2)], [0, dir * r * sqrt(2)],
                 [r / sqrt(2), dir * r / sqrt(2)]]);
    }
}

// a 2D shape in the X-Z plane, extruded along Y from y0 to y1
module along_y(y0, y1) {
    translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0) children();
}

module dovetail2d(tol = 0) {
    offset(delta = tol) polygon([[-dt_a, 0], [dt_a, 0], [dt_a + dt, -dt], [-dt_a - dt, -dt]]);
}

// Hirth ring: face at z=0, teeth up to z=h at the outer radius
module hirth(R, ri, n, h, phase) {
    p = 360 / n;
    for (i = [0 : n - 1]) {
        a = i * p + phase;
        hull() for (pt = [
                [ri * cos(a), ri * sin(a), h * ri / R], [R * cos(a), R * sin(a), h],
                [ri * cos(a - p / 2), ri * sin(a - p / 2), 0], [R * cos(a - p / 2), R * sin(a - p / 2), 0],
                [ri * cos(a + p / 2), ri * sin(a + p / 2), 0], [R * cos(a + p / 2), R * sin(a + p / 2), 0]])
            translate(pt) cube(0.01, center = true);
    }
}

module shcs_m3(cb_z, l = 60) {        // M3 clearance + counterbore from cb_z upward
    translate([0, 0, -l]) cylinder(d = 3.4, h = 2 * l, $fn = 24);
    translate([0, 0, cb_z]) cylinder(d = 6.2, h = l, $fn = 36);
}

/* ================= wall arm ================= */

module arm_profile() {
    yf = yp + rd;
    difference() {
        union() {
            translate([yp, pb]) square([rd, zt - pb]);                         // post
            translate([yp, za]) square([reach - yp, ah]);                      // arm
            polygon([[yf, za + 1], [yf + gus, za + 1], [yf, za - gus]]);       // gusset
        }
        corner_cut([yf, pb], -1, 1, 6);
    }
}

module ear() {   // hinge ear under the hub, back side of the joint plane
    translate([0, reach - et / 2, 0]) rotate([90, 0, 0]) chamfer_extrude(et)
        hull() {
            translate([0, zp]) circle(re);
            translate([-re, zhb - 1]) square([2 * re, 4]);
        }
    translate([0, reach, zp]) rotate([-90, 0, 0]) hirth(re - 1, tooth_ri, tooth_n, th, 0);
}

module wall_arm() {
    difference() {
        union() {
            rotate([90, 0, 90]) chamfer_extrude(bw) arm_profile();
            translate([0, reach, zhb]) oct_prism(bw, hub_h);                    // wiring hub
            ear();
            translate([0, yp, pb]) linear_extrude(post_h - 2) dovetail2d();     // dovetail tenon
        }
        // wiring chamber, open at the top (closed by the hub cap)
        translate([0, reach, zhb + floor_t]) cylinder(r = chamber_r, h = hub_h);
        // socket leads come up from the knuckle
        translate([0, reach + yl, zhb - 1]) cylinder(r = 3.6, h = floor_t + 2, $fn = 32);
        translate([0, reach + yl, zhb - 0.01]) cylinder(r1 = 5, r2 = 3.6, h = 1.4, $fn = 32);
        // mains cable channel: front of the post, low -> into the chamber
        yc = yp + rd / 2;
        path_channel([
            [0, yc + rd / 2 + 4, pb + 16],
            [0, yc,              pb + 16 + rd / 2 + 4],
            [0, yc,              zm - 12],
            [0, yc + 12,         zm],
            [0, reach - 6,       zm]
        ], ch_r);
        // heat-set inserts for the hub cap
        for (p = screws) translate([p[0], reach + p[1], zt - 6]) cylinder(d = ins_d, h = 7, $fn = 32);
        // hinge bolt (teardrop tip = up when printed upside down) + nut trap at the back
        along_y(reach - et - 1, reach + th + 1) translate([0, zp]) teardrop2d(2.7, -1);
        along_y(reach - et - 0.01, reach - et + 5)
            translate([0, zp]) rotate(90) circle(d = 8.3 / cos(30), $fn = 6);
        // lock screw pilot (M3 x 25 from the +X side of the plate)
        translate([10, yp - dt / 2, lock_z]) rotate([0, 90, 0]) cylinder(d = 2.6, h = 30, $fn = 24);
    }
}

/* ================= [a] hub cap ================= */

module hub_cap() {
    difference() {
        oct_prism(bw, cap_t);
        for (p = screws) translate([p[0], p[1], 0]) {
            shcs_m3(cap_t - 2.6);
            translate([0, 0, cap_t - 0.6]) cylinder(d1 = 6.2, d2 = 7.4, h = 0.61, $fn = 36);
        }
    }
}

/* ================= knuckle (screws onto the head top) ================= */
// local coords: origin = head top centre, Y relative to the head axis

module knuckle() {
    ka = flange_t + neck_l;            // hinge axis height
    difference() {
        union() {
            oct_prism(bw, flange_t);
            translate([0, ky + tt / 2, 0]) rotate([90, 0, 0]) chamfer_extrude(tt)
                hull() {
                    translate([0, ka]) circle(re);
                    translate([-re, flange_t - 2]) square([2 * re, 2]);
                }
            translate([0, ky, ka]) rotate([90, 0, 0]) hirth(re - 1, tooth_ri, tooth_n, th, pitch / 2);
        }
        // M5 bolt (teardrop: printed standing) + counterbore for the head at the front
        along_y(-1, ky + tt + 1) translate([0, ka]) teardrop2d(2.7, 1);
        along_y(ky + tt - 5, ky + tt + 1) translate([0, ka]) teardrop2d(4.75, 1);
        // socket leads: from the head's wire slot, around the bolt, out at the top
        path_channel([
            [0,  yl, -1],
            [0,  yl, ka - 14],
            [10, yl, ka - 6],
            [10, yl, ka + 6],
            [0,  yl, ka + re + 2]
        ], lead_r);
        // wire slot matching the head
        translate([0, 0, -1]) linear_extrude(flange_t + 0.01)
            offset(r = 2) square([sock_hole_s - ins_d - 12, 18], center = true);
        // 4x M3 x 8 SHCS into the head's inserts
        for (p = screws) translate([p[0], p[1], 0]) shcs_m3(2.5);
    }
}

/* ================= [a] head ================= */

module head() {
    seat_z = hh - ring_t - sock_seat;
    difference() {
        oct_prism(bw, hh);
        // shade + chamfered mouth
        translate([0, 0, -1]) cylinder(r = shade_ir, h = seat_z + 1.01);
        translate([0, 0, -0.01]) cylinder(r1 = shade_ir + 3, r2 = shade_ir, h = 3);
        // locating recess for the top of the socket
        translate([0, 0, seat_z - 0.01]) cylinder(d = sock_d + sock_tol, h = sock_seat + 0.02);
        translate([0, 0, seat_z - 0.01])
            cylinder(d1 = sock_d + sock_tol + 3, d2 = sock_d + sock_tol, h = 1.5);
        // 2x inserts for the socket's own screw holes
        for (sx = [-1, 1]) translate([sx * sock_hole_s / 2, 0, hh - ring_t - 0.01])
            cylinder(d = ins_d, h = 5.5, $fn = 32);
        // wire slot up into the knuckle
        translate([0, 0, hh / 2]) linear_extrude(hh)
            offset(r = 2) square([sock_hole_s - ins_d - 12, 18], center = true);
        // 4x inserts for the knuckle
        for (p = screws) translate([p[0], p[1], hh - 8]) cylinder(d = ins_d, h = 8.01, $fn = 32);
        // vent slots on the 4 diagonal faces, next to the bulb heat sink
        for (a = [45 : 90 : 315], t = [-6, 0, 6])
            rotate(a) translate([shade_ir - 1, t - 1.2, shade_len - 22]) cube([12, 2.4, 18]);
        // debossed safety label on the front face
        multmatrix([[0, 1, 0, 0], [0, 0, 1, bw / 2 - 0.6], [1, 0, 0, shade_len / 2 + 6], [0, 0, 0, 1]])
            linear_extrude(2) text("LED ONLY  7W MAX", size = 4.2, halign = "center",
                                   valign = "center", font = "Liberation Sans:style=Bold");
    }
}

/* ================= wall plate ================= */

module wall_plate() {
    z0 = pb - 8;
    z1 = zt;
    difference() {
        translate([0, yw + plate_t / 2, 0]) rotate([-90, 0, 0])
            chamfer_extrude(plate_t) mirror([0, 1]) difference() {
                translate([-plate_w / 2, z0]) square([plate_w, z1 - z0]);
                for (sx = [-1, 1]) {
                    corner_cut([sx * plate_w / 2, z0], -sx, 1, 8);
                    corner_cut([sx * plate_w / 2, z1], -sx, -1, 8);
                }
            }
        // dovetail slot, open at the top
        translate([0, yp, pb]) linear_extrude(post_h + 10) union() {
            dovetail2d(dt_tol);
            translate([-dt_a - dt_tol, -0.01]) square([2 * dt_a + 2 * dt_tol, 1]);
        }
        // lead-in chamfer at the slot mouth
        translate([0, yp, z1]) hull() {
            translate([0, 0, -2]) linear_extrude(0.01) dovetail2d(dt_tol);
            translate([0, 0, 0.01]) linear_extrude(0.01) dovetail2d(dt_tol + 2);
        }
        // 4x countersunk wall screws
        for (sx = [-1, 1], z = [z0 + 14, z1 - 14])
            translate([sx * (plate_w / 2 - 11), 0, z]) {
                translate([0, yw - 1, 0]) rotate([-90, 0, 0])
                    cylinder(d = wall_screw, h = plate_t + 2, $fn = 24);
                translate([0, yp - wall_screw * 0.6, 0]) rotate([-90, 0, 0])
                    cylinder(d1 = wall_screw, d2 = wall_screw * 2.2 + 0.4,
                             h = wall_screw * 0.6 + 0.01, $fn = 36);
            }
        // M3 x 25 lock screw from the +X side, counterbored
        translate([0, yp - dt / 2, lock_z]) rotate([0, 90, 0]) {
            cylinder(d = 3.4, h = plate_w, $fn = 24);
            translate([0, 0, dt_a + dt + 10]) cylinder(d = 6.2, h = plate_w, $fn = 36);
        }
    }
}

/* ================= preview ================= */

c_primary = [0.17, 0.17, 0.18];
c_accent  = [0.83, 0.18, 0.16];

module lamp_placed() {   // knuckle + head, rotated about the hinge axis
    translate([0, reach, zp]) rotate([0, tilt, 0]) translate([0, 0, -zp]) {
        color(c_primary) translate([0, 0, z_ht]) knuckle();
        color(c_accent) translate([0, 0, z_ht - hh]) head();
        %translate([0, 0, z_ht - ring_t - sock_h]) cylinder(d = sock_d, h = sock_h);
        %translate([0, 0, z_ht - ring_t - sock_h - 50]) cylinder(d = bulb_d, h = 50);
    }
}

module ghosts() {
    %translate([-300, 0, -rim_h]) cube([600, rim_w, rim_h]);                 // back frame
    %translate([-300, rim_w, -6]) cube([600, tank_d - 2 * rim_w, 4]);        // lid panels
    %translate([-300, yw - 10, -150]) cube([600, 10, 400]);                  // wall
}

/* ================= output ================= */

if (part == "wall_arm") {
    translate([0, 0, zt]) rotate([180, 0, 0]) wall_arm();     // top face on the bed
} else if (part == "wall_plate") {
    translate([0, 0, -yw]) rotate([90, 0, 0]) wall_plate();   // wall side on the bed
} else if (part == "hub_cap") {
    hub_cap();
} else if (part == "knuckle") {
    knuckle();                                                // flange on the bed
} else if (part == "head") {
    translate([0, 0, hh]) rotate([180, 0, 0]) head();         // upside down
} else if (part == "wall_assembly") {
    color(c_primary) wall_arm();
    color(c_primary) wall_plate();
    color(c_accent) translate([0, reach, zt]) hub_cap();
    lamp_placed();
    ghosts();
}
