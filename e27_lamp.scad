// =====================================================================
//  Terrarium E27 grow lamp - arm from the back rim, Voron style
//
//  Tank  : 60 x 30 x 30 cm, 5 mm glass, printed top rim (stl/rim/*).
//  Bulb  : SANSI 10 W full-spectrum grow bulb, E27, 60 mm dia, 150 g, 60 deg.
//  Socket: ceramic E27 (F519 type), 2 screws through its base bar.
//
//  A saddle hooks over the outer ridge of the BACK rim (wall side): the ridge
//  carries the weight, a tall plate VHB-taped to the back glass resists the
//  arm's leverage (the bottom of the saddle wants to swing away from the glass,
//  so the plate is made long: low tape stress even with a cat on the head).
//  The upright + arm drops into the saddle; the [a] head hangs at the arm end.
//
//  Parts (Voron convention: [a] = accent colour)
//    "saddle"    print 1x          on its side
//    "arm"       print 1x          on its side, has the cable channel
//    "head"      print 1x [a]      top plate on the bed (threaded neck up)
//    "shade"     print 1x [a]      wide rim on the bed; screws onto the head
//  V-slot version (arm_style = "vslot"): two cut 2020 extrusions replace the arm
//  Each block is split in two at X = 0 (_l / _r), printed cut face down:
//    "saddle_vslot_l/_r"  1x each   20x20 pocket
//    "corner_vslot_l/_r"  1x each   joins upright + beam
//    "end_vslot"          1x        plain block over the beam end, onto the head
//  Preview: part = "assembly"
//
//  Coordinates = the coordinates of the rim STLs: tank centre at X=Y=0,
//  long-side glass at |Y| = 145.5..150.5, glass top at Z = 300.
// =====================================================================

part = "assembly";
arm_style = "printed";   // "printed" = one-piece arm, "vslot" = 2020 extrusions + printed blocks

/* ---------- Rim profile (read from stl/rim/sTRAIGHT.stl) ---------- */
ridge_in   = 148;    // inner face of the outer ridge (lid edge stops here)
rim_out    = 153;    // outer face of the rim
glass_out  = 150.5;  // outer face of the glass
z_ledge    = 305;    // lid ledge
z_top      = 310;    // top of the ridge
z_rimbot   = 290.2;  // bottom edge of the rim
flange_y   = 158;    // thin flange at the rim bottom (Z 290..290.2) reaches this far out

/* ---------- Placement / light ---------- */
lamp_x     = 0;      // position along the tank (0 = centre, -/+200 = towards an end)
head_y     = 0;      // head centre front-to-back (0 = middle of the tank, + = towards the back)
bulb_gap   = 40;     // bulb face above the top of the rim
tape       = 1.0;    // VHB thickness

/* ---------- E27 socket (MEASURE - typical F519 values) ---------- */
sock_d     = 40.77;  // A: max body diameter (measured)
sock_h     = 45.35;  // B: mouth rim to the top of the raised bar (measured)
sock_hole_s= 17.78;  // C: centre distance of the 2 holes in the bar (measured)
sock_tol   = 1.0;
ins4_d     = 5.6;    // M4 heat-set insert hole (D = 4.15 measured -> M4 screws)
ins4_l     = 6.5;    // insert hole depth (M4 x 6 short insert)
// Spacer between the head plate and the socket's bar: leaves a gap for the
// leads from the terminals to the wire hole (the head is already printed).
sock_space = 3;      // spacer thickness = wire gap (leads are 2.5 mm); the socket and bulb sit this much lower
spc_w      = 10;     // width of the spacer bar (under the socket's raised bar)

/* ---------- Bulb (SANSI 10 W) ---------- */
bulb_d     = 65;     // measured: widest part
bulb_out   = 55;     // measured: how far the screwed-in bulb reaches below the head's lowest point (the neck end)

/* ---------- Body ---------- */
cw         = 44;     // upright / beam width (X)
rd         = 24;     // upright depth (Y)
ah         = 24;     // beam height
gus        = 40;     // gusset under the beam
sw         = 64;     // saddle width (X)
plate_t    = 6;      // saddle plate on the glass
plate_dn   = 150;    // how far the taped plate reaches down the back glass
hook_t     = 4;      // bar resting on top of the ridge
ped_h      = 35;     // depth of the upright pocket in the saddle
wall_b     = 7;      // saddle wall behind the upright (holds the counterbores)
head_f     = 70;     // head top across flats (the arm end is flush with it)
head_rm    = 44;     // head crease (middle tier) corner radius - low-poly like the shade
head_zm    = 20;     // crease height above the head's bottom face
skirt      = 12;     // threaded neck below the socket mouth (= thread length)
neck_bore  = 56;     // bore of the neck - the bulb's narrow part near the cap sits here

/* ---------- Thread (rounded single-start, jar style) ---------- */
thr_r      = 32;     // mean radius of the male thread
thr_e      = 0.9;    // eccentricity -> thread depth 2*e = 1.8 mm
thr_p      = 6;      // pitch: 2 turns over the 12 mm neck
thr_clr    = 0.4;    // radial clearance male/female

/* ---------- Shade (low-poly, Stealthburner style) ---------- */
// Octagon tiers, each turned 22.5 deg to the next -> triangular facets. A short
// flare under the collar, then a straight faceted skirt about 5 mm clear of the
// bulb. The shade is screwed on first and the bulb goes in through the bottom.
shade_over = 5;      // shade rim below the bulb face
shade_rc   = 37;     // outer radius of the round threaded collar (74 mm)
col_h      = 16;     // collar height
// bowl tiers: [corner radius, depth below the collar]; each tier is turned
// 22.5 deg to the previous one. The last tier sits at the rim band (depth ignored).
// Keep facets at <= 45 deg from vertical: it prints wide end down, no supports.
// The first radius (40.6) is the head's bottom octagon - keep it (head is printed).
shade_tiers = [[40.6, 0], [44, 16], [44, 0]];
rim_h      = 4;      // straight band at the rim
shade_t    = 2.4;    // wall (radial, at the corners) - 6 lines at 0.4 mm
n_flutes   = 36;     // grip flutes on the collar
vent_w     = 3;      // vent slot width
vent_tip   = 60;     // angle of the slot's pointed top from horizontal (steep = prints with little cooling, e.g. ASA)
// vent slots per diamond: [lateral offset, bottom, top] (Z below the collar top)
vent_slots = [[0, -42, -22], [-6, -38, -23.5], [6, -38, -23.5]];
plate_h    = 8;      // head top plate (holds the M4 inserts)
ch         = 1.5;    // Voron edge chamfer
ch_r       = 6.5;    // cable channel (octagon, round cable up to ~9 mm)
ins3_d     = 4.0;    // M3 heat-set insert hole (M3x5x4)

/* ---------- 2020 V-slot version ---------- */
vs         = 20;     // extrusion size
vs_c       = 0.2;    // clearance per side in the printed sockets
vs_w       = 6;      // block wall around the extrusion
vs_sock_v  = 45;     // how far the upright goes into the corner block
vs_sock_h  = 40;     // how far the beam goes into the corner block
m5_cb      = 10.4;   // counterbore for M5 button heads (ISO 7380)
vs_up_len  = 300;    // upright cut length. It slides through the saddle, so the lamp
                     // height is set on the tank: bulb_gap is the height you set it to
                     // (the console prints the range this length allows)

/* ---------- Derived ---------- */
y_g   = glass_out + tape;              // plate face on the glass
y_r   = rim_out + tape;                // saddle face against the rim
yu0   = max(y_r, flange_y + 0.6) + 4;  // upright inner face
yu1   = yu0 + rd;                      // upright outer face
yb    = yu1 + wall_b;                  // saddle outer face
yc    = (yu0 + yu1) / 2;
z_ped = z_top + hook_t;                // upright bottom (= top of the hook bar)
z_sad = z_ped + ped_h;                 // saddle top
z_bf  = z_top + bulb_gap;              // bulb face
z_m   = z_bf + bulb_out + skirt - sock_space;  // socket mouth (the neck end is bulb_out above the bulb face)
hh    = skirt + sock_h + plate_h;      // head height
za    = z_m - (skirt - sock_space) + hh;  // head top = beam underside (socket mouth sits sock_space into the neck)
zt    = za + ah;                       // lamp top
zm    = za + ah / 2;
shade_h = skirt + bulb_out + shade_over;  // shade top (head octagon bottom) to rim
head_scr = [for (sx = [-1, 1], sy = [-1, 1]) [sx * 15, sy * 22]];
wire_y   = head_y + 10;                // where the cable drops into the head
y_end    = head_y - head_f / 2;         // arm end, flush with the head's front face
// V-slot version
zm_v     = za + vs / 2;                // beam centre line (the beam sits on the head's top)
vs_hole  = vs + 2 * vs_c;
ext_end  = wire_y + 5;                 // front end of the beam (cable drops in front of it)
z_ut     = zm_v - vs / 2;               // upright top (in the corner block)
z_m5lo   = z_ped - 29;                  // lower saddle M5 (low in the sleeve)
z_m5hi   = z_sad - 10;                  // upper saddle M5
// height range: the upright must still cover the lower T-nut (top limit), the
// shade rim must stay 5 mm above the rim / lid (bottom limit)
gap_min  = shade_over + 5;
gap_max  = bulb_gap + (z_m5lo - 8) - (z_ut - vs_up_len);
vs_len_h = (yc + vs / 2) - ext_end;    // beam cut length

cable = [
    [0, yu1 + 4,      z_sad + 14],
    [0, yc,           z_sad + 14 + (yu1 + 4 - yc)],
    [0, yc,           zm - 14],
    [0, yc - 14,      zm],
    [0, wire_y + 10,  zm],
    [0, wire_y,       za + 8]
];

$fn = 96;

echo(str("Arm print size: ", yu1 - y_end, " x ", zt - z_ped, " x ", cw, " mm"));
echo(str("Saddle print size: ", yb - y_g, " x ", z_sad - (z_rimbot - plate_dn), " x ", sw, " mm"));
echo(str("Shade: ", 2 * shade_tiers[len(shade_tiers) - 1][0], " mm across corners, ", shade_h, " mm tall, rim ", bulb_gap - shade_over, " mm above the rim, bulb face ", shade_over, " mm inside the shade; inside ",
           2 * (t_r(nT - 1) - shade_t) * cos(22.5), " mm across flats for a ", bulb_d, " mm bulb"));
echo(str("V-slot cut lengths: upright ", vs_up_len, " mm (sets the height range), beam ", vs_len_h, " mm"));
echo(str("V-slot height range with a ", vs_up_len, " mm upright: bulb face ", gap_min, " to ", gap_max,
         " mm above the rim (now ", bulb_gap, "); its bottom is now ", z_top - (z_ut - vs_up_len), " mm below the top of the rim"));
echo(str("Bulb face ", bulb_gap, " mm above the rim; lamp top ", zt - z_top, " mm above the rim"));

/* ================= helpers ================= */

module octa(r) {
    polyhedron(points = [[r,0,0],[-r,0,0],[0,r,0],[0,-r,0],[0,0,r],[0,0,-r]],
        faces = [[4,2,0],[4,1,2],[4,3,1],[4,0,3],[5,0,2],[5,2,1],[5,1,3],[5,3,0]]);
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
    for (i = [0 : len(pts) - 2]) hull() { translate(pts[i]) octa(r); translate(pts[i + 1]) octa(r); }
}
module corner_cut(p, sy, sz, d) {
    polygon([p + [-sy * 0.01, -sz * 0.01], p + [sy * d, -sz * 0.01], p + [-sy * 0.01, sz * d]]);
}
// 2D profile drawn in (Y, Z) -> solid extruded along X, centred, chamfered
module yz_solid(w) { rotate([90, 0, 90]) chamfer_extrude(w) children(); }
// SHCS hole along +Z from z=0: clearance part, then head counterbore with chamfer
// bridge = true: the head counterbore prints on the bed side, so its step gets
// two sacrificial bridging layers (slot, then square) instead of a ring in mid-air
module shcs_counterbore(l_clear, l_head, bridge = false) {
    translate([0, 0, -0.01]) cylinder(d = 3.4, h = l_clear + 0.02 - (bridge ? 2 * lay : 0), $fn = 24);
    if (bridge) bridge_layers(3.4, 6.2, l_clear);
    translate([0, 0, l_clear]) cylinder(d = 6.2, h = l_head + 0.01, $fn = 36);
    translate([0, 0, l_clear + l_head - 1]) cylinder(d1 = 6.2, d2 = 8.4, h = 1.11, $fn = 36);
}

// rounded helical thread: an eccentric circle twisted one turn per pitch
// (right-hand). r = mean radius, e = eccentricity (depth = 2e)
module thread_body(r, e, pitch, h, fn = 128) {
    linear_extrude(height = h, twist = -360 * h / pitch, slices = ceil(h / pitch * 48), convexity = 6)
        translate([e, 0]) circle(r = r, $fn = fn);
}

/* ================= saddle (back side, +Y) ================= */

module saddle_profile() {
    z_low = z_rimbot - plate_dn;
    z_n0  = z_rimbot - 0.6;                     // notch around the rim flange
    z_n1  = z_rimbot + 0.4;
    z_k   = z_n0 - 4 - (yb - y_g - plate_t);    // start of the 45 deg flare
    difference() {
        polygon([
            [y_g, z_low], [y_g + plate_t, z_low], [y_g + plate_t, z_k],
            [yb, z_k + (yb - y_g - plate_t)], [yb, z_sad], [y_r, z_sad],
            [y_r, z_ped], [ridge_in + 0.5, z_ped], [ridge_in + 0.5, z_top],
            [y_r, z_top], [y_r, z_n1], [flange_y + 0.6, z_n1], [flange_y + 0.6, z_n0],
            [y_g, z_n0]
        ]);
        corner_cut([yb, z_sad], -1, -1, 6);
        corner_cut([y_g + plate_t, z_low], -1, 1, 3);
    }
}

// two triangular windows through the solid block under the upright
// (truss with a diagonal rib from under the upright down to the glass plate).
// They go straight through in X, so printed on its side they are plain holes.
module saddle_windows() {
    rotate([90, 0, 90]) {
        linear_extrude(sw + 2, center = true) { children_tri(0); children_tri(1); }
        for (s = [-1, 1]) for (w = [0, 1])            // 1 mm chamfer on both faces
            hull() {
                translate([0, 0, s * (sw / 2 + 0.01)]) linear_extrude(0.01, center = true)
                    offset(delta = 1) children_tri(w);
                translate([0, 0, s * (sw / 2 - 1)]) linear_extrude(0.01, center = true) children_tri(w);
            }
    }
}
module children_tri(w) {
    z_n0 = z_rimbot - 0.6;
    z_k  = z_n0 - 4 - (yb - y_g - plate_t);
    y0 = flange_y + 0.6 + 1.5;  y1 = yb - 2.5;  zt0 = z_ped - 4;
    zf = function(y) z_k + (y - y_g - plate_t) + 2.5 * sqrt(2);
    P1 = [y0, zf(y0)]; P2 = [y1, zf(y1)]; P3 = [y1, zt0]; P4 = [y0, zt0];
    t = w == 0 ? [P1, P2, P3] : [P1, P3, P4];
    offset(r = 1.5) offset(delta = -3.5) polygon(t);
}

module saddle(vslot = false) {
    difference() {
        yz_solid(sw) saddle_profile();
        if (!vslot) saddle_windows();   // the V-slot sleeve runs through where they are
        if (!vslot) {
            // pocket for the upright
            translate([-cw / 2 - 0.2, yu0 - 0.2, z_ped - 0.01]) cube([cw + 0.4, rd + 0.4, ped_h + 1]);
            // 2x M3x12 SHCS from the outside into inserts in the upright
            for (sx = [-1, 1]) translate([sx * 11, yu1 + 0.2, z_ped + ped_h / 2]) rotate([-90, 0, 0])
                shcs_counterbore(wall_b - 3.7, 3.7);
        } else {
            // 20x20 sleeve right through the saddle: the upright slides in it
            // for the height and can stick out below (outside the back glass)
            translate([-vs_hole / 2, yc - vs_hole / 2, z_ped - 150]) cube([vs_hole, vs_hole, ped_h + 151]);
            translate([0, yc, z_sad - 1.5]) rotate(45)
                cylinder(r1 = vs_hole / 2 * sqrt(2), r2 = (vs_hole / 2 + 2.5) * sqrt(2), h = 2.51, $fn = 4);
            // M5x10 button heads into drop-in T-nuts in the side slots, one per half,
            // one high and one low in the sleeve (deep counterbores from the side faces)
            for (q = [[1, z_m5hi], [-1, z_m5lo]])
                translate([q[0] * vs / 2, yc, q[1]]) rotate([0, q[0] * 90, 0]) m5_counterbore(sw / 2 - vs / 2);
        }
        // debossed name on the outer face (reads upright from outside)
        multmatrix([[-1, 0, 0, 0], [0, 0, -1, yb + 1.4], [0, 1, 0, z_ped - 22], [0, 0, 0, 1]])
            linear_extrude(2) text("TERRARIUM", size = 5, halign = "center", valign = "center",
                                   font = "Liberation Sans:style=Bold");
    }
}

/* ================= upright + arm ================= */

module arm_profile() {
    difference() {
        union() {
            translate([yu0, z_ped]) square([rd, zt - z_ped]);                 // upright
            translate([y_end, za]) square([yu1 - y_end, ah]);                 // arm
            polygon([[yu0 + 1, za + 1], [yu0 - gus, za + 1], [yu0 + 1, za - gus]]);  // gusset
        }
        corner_cut([yu1, zt], -1, -1, 12);
        corner_cut([y_end, zt], 1, -1, 5);
        corner_cut([y_end, za], 1, 1, 3);
    }
}

module arm(channel = true) {
    difference() {
        yz_solid(cw) arm_profile();
        if (channel) {
            path_channel(cable, ch_r);
            // wire chamber above the head (teardrop, point up when printed on its side)
            translate([0, wire_y, za - 0.01]) linear_extrude(12) hull() {
                circle(r = 6);
                translate([6 * sqrt(2) - 0.01, 0]) square(0.02, center = true);
            }
        }
        // 2x M3x16 SHCS down into the head, counterbored from the top
        for (p = head_scr) translate([p[0], head_y + p[1], za]) shcs_counterbore(ah - 7, 7);
        // 2x M3 inserts for the saddle screws
        for (sx = [-1, 1]) translate([sx * 11, yu1 + 0.01, z_ped + ped_h / 2]) rotate([90, 0, 0])
            cylinder(d = ins3_d, h = 6, $fn = 32);
    }
}

/* ================= V-slot version ================= */

// M5 hole along +Z from z=0 through a wall of thickness t, head counterbored on the far side.
// tear = 0: printed with the head side on the bed -> bridging layers at the step.
// tear = +1 / -1: printed with the axis horizontal -> teardrop pointing to local +X / -X.
module m5_counterbore(t, tear = 0) {
    z0 = min(4, t - 3);
    if (tear == 0) {
        translate([0, 0, -0.01]) cylinder(d = 5.5, h = z0 - 2 * lay + 0.01, $fn = 32);
        bridge_layers(5.5, m5_cb, z0);
        translate([0, 0, z0]) cylinder(d = m5_cb, h = t, $fn = 48);
    } else {
        translate([0, 0, -0.01]) linear_extrude(t + 0.02) teardrop(5.5 / 2, tear);
        translate([0, 0, z0]) linear_extrude(t) teardrop(m5_cb / 2, tear);
    }
}
module teardrop(r, dir) {
    hull() { circle(r = r, $fn = 48); translate([dir * r * sqrt(2) - 0.005, -0.005]) square(0.01); }
}
// Sacrificial bridging for a counterbore step at local z = zs whose head side
// (z > zs) prints on the bed: the first layer over the step is a slot as wide
// as the hole (bridges across the counterbore), the next one a square.
lay = 0.3;   // layer height these layers are sized for
module bridge_layers(d_hole, d_head, zs) {
    intersection() {
        translate([0, 0, zs - lay]) cylinder(d = d_head, h = lay + 0.01, $fn = 48);
        translate([-d_hole / 2, -d_head, zs - lay]) cube([d_hole, 2 * d_head, lay + 0.01]);
    }
    translate([-d_hole / 2, -d_hole / 2, zs - 2 * lay]) cube([d_hole, d_hole, lay + 0.01]);
}

module corner_vslot_profile() {
    yb_c = yc + vs / 2 + vs_w;              // back face
    zt_c = zm_v + vs / 2 + vs_w;            // top face
    yf   = yc - vs / 2 - vs_sock_h;         // front face of the beam sleeve
    zb   = zm_v - vs / 2 - vs_sock_v;       // bottom of the upright sleeve
    zhb  = zm_v - vs / 2 - vs_w;            // underside of the beam sleeve
    yvf  = yc - vs / 2 - vs_w;              // front face of the upright sleeve
    difference() {
        polygon([[yb_c, zb], [yb_c, zt_c], [yf, zt_c], [yf, zhb],
                 [yvf, zhb - (yvf - yf)], [yvf, zb]]);
        corner_cut([yb_c, zt_c], -1, -1, 8);
        corner_cut([yf, zt_c], 1, -1, 3);
        corner_cut([yf, zhb], 1, 1, 3);
    }
}

module corner_vslot() {
    yb_c = yc + vs / 2 + vs_w;
    yf   = yc - vs / 2 - vs_sock_h;
    zb   = zm_v - vs / 2 - vs_sock_v;
    bw   = vs + 2 * vs_w + 4;               // block width (X)
    difference() {
        yz_solid(bw) corner_vslot_profile();
        // upright socket (from below) and beam channel (from the front)
        translate([-vs_hole / 2, yc - vs_hole / 2, zb - 1]) cube([vs_hole, vs_hole, zm_v - zb]);
        translate([-vs_hole / 2, yf - 1, zm_v - vs_hole / 2]) cube([vs_hole, yc + vs_hole / 2 - yf + 1, vs_hole]);
        // cable: from the upright's back slot round the corner into the beam's top slot
        translate([-3.5, yc + vs / 2 - 0.01, zb - 1]) cube([7, 3, zm_v + vs / 2 + 3 - zb + 1]);
        translate([-3.5, yf - 1, zm_v + vs / 2 - 0.01]) cube([7, yc + vs / 2 + 3 - yf + 1, 3]);
        // M5x10 button heads into drop-in T-nuts in the side slots (one per side)
        for (q = [[1, zm_v - vs / 2 - 12], [-1, zm_v - vs / 2 - 33]])
            translate([q[0] * vs / 2, yc, q[1]]) rotate([0, q[0] * 90, 0]) m5_counterbore(bw / 2 - vs / 2);
        for (q = [[1, yc - vs / 2 - 12], [-1, yc - vs / 2 - 30]])
            translate([q[0] * vs / 2, q[1], zm_v]) rotate([0, q[0] * 90, 0]) m5_counterbore(bw / 2 - vs / 2);
    }
}

// End block: a plain chamfered box clamped over the beam end. The beam sits
// straight on the head's flat top; the box is an inverted U around it, fixed
// to the head by the 2 rear M3 inserts and to the beam by 2 M5 into the side
// slots. Prints in one piece upside down, so the beam channel is open to the
// top: no bridges, no supports. The cable leaves the beam's top slot at the
// beam end and drops into the head's wire hole in front of it.
end_w  = 39;                       // across (X)
end_h  = vs + 0.2 + 4;             // channel + 4 mm roof
end_y0 = wire_y - 9;               // front face (3 mm wall in front of the wire hole)
end_y1 = head_y + 50;              // back face
module end_vslot() {
    difference() {
        yz_solid(end_w) difference() {
            translate([end_y0, za]) square([end_y1 - end_y0, end_h]);
            corner_cut([end_y0, za + end_h], 1, -1, 6);
            corner_cut([end_y1, za + end_h], -1, -1, 2);
            corner_cut([end_y1, za], -1, 1, 1);
            corner_cut([end_y0, za], 1, 1, 1);
        }
        // beam channel, open at the bottom (the head closes it) and at the back;
        // its front part is the cable drop over the head's wire hole
        translate([-vs_hole / 2, end_y0 + 3, za - 1]) cube([vs_hole, end_y1 - end_y0, vs + 0.2 + 1]);
        // room for the cable over the beam's top slot
        translate([-3.5, end_y0 + 3, za + vs + 0.19]) cube([7, end_y1 - end_y0, 2]);
        // 2x M3x20 SHCS down into the head's rear inserts (bridged counterbores)
        for (sx = [-1, 1]) translate([sx * 15, head_y + 22, za]) shcs_counterbore(16, end_h - 16, true);
        // M5x10 button heads into T-nuts in the side slots (teardrops point
        // to -Z, which is up when printed)
        for (q = [[1, head_y + 34], [-1, head_y + 42]])
            translate([q[0] * vs / 2, q[1], zm_v]) rotate([0, q[0] * 90, 0]) m5_counterbore(end_w / 2 - vs / 2, q[0]);
    }
}

// ---- saddle and corner: split into halves at X = 0. Each half prints with its
// flat OUTER face on the bed, so every socket is a channel open to the top (no
// bridges, no supports). Each half has its own M5 screw into the extrusion, so
// the extrusion holds the halves together.
module half(sx) { intersection() { children(); translate([sx > 0 ? 0 : -2000, -1000, -1000]) cube(2000); } }
module print_half(sx, c, w, pins = []) {   // outer face down; w = full width, c = (y, z) centre
    translate([0, 0, w / 2]) rotate([0, sx > 0 ? 90 : -90, 0]) translate([0, -c[0], -c[1]])
        pinned_half(sx, pins) children();
}
// Tongue and groove across the split: the right half (+X) carries long ribs
// with 45 deg flanks, the left half the matching grooves. They locate the halves
// along their whole length and take shear. Both halves print cut face up, so the
// ribs stand up and the grooves are open at the top - no supports.
// ribs = [[[y0, z0], [y1, z1], b], ...] : straight rib from P0 to P1, base width b
rib_h   = 2;      // rib height
rib_clr = 0.15;   // clearance per side in the groove
module rib_seg(r, b, h, x0) {
    hh = min(h, (b - 0.2) / 2);    // a narrow rib/groove becomes a 45 deg V (never a negative top)
    hull() for (P = [r[0], r[1]]) translate([x0, P[0], P[1]]) rotate([0, -90, 0])
        cylinder(d1 = b, d2 = b - 2 * hh, h = hh + x0, $fn = 24);
}
module pinned_half(sx, ribs) {
    if (sx > 0) union() {
        half(1) children();
        for (r = ribs) rib_seg(r, r[2], rib_h, 0.01);
    } else difference() {
        half(-1) children();
        for (r = ribs) rib_seg(r, r[2] + 2 * rib_clr, rib_h + 0.3, 0.01);
    }
}
// rib paths on the cut faces
function saddle_pins() = [
    [[y_r + 5.2, z_ped + 5], [y_r + 5.2, z_sad - 6], 5],          // in front of the upright
    [[yb - 4.4, z_ped - 22], [yb - 4.4, z_sad - 9], 5],          // behind the upright
    [[y_g + 3, z_rimbot - plate_dn + 12], [y_g + 3, z_ped - 50], 4]];   // down the glass plate
function corner_pins() = let(zhb = zm_v - vs / 2 - vs_w, yvf = yc - vs / 2 - vs_w,
                             yf = yc - vs / 2 - vs_sock_h)
    [[[yf + 6, zhb + 0.5], [yc - vs_hole / 2 - 3, zhb + 0.5], 5],   // under the beam
     [[yvf - 4, zhb - 4], [yvf - 4, zhb - (yvf - 4 - yf) + 5], 5]];  // down the gusset

module vslot_ghost(l) {      // 2020 extrusion along +Z
    color([0.75, 0.76, 0.78]) linear_extrude(l) difference() {
        square(vs, center = true);
        for (a = [0 : 90 : 270]) rotate(a) translate([vs / 2 - 1.8, -3.1]) square([2, 6.2]);
        circle(d = 4.2, $fn = 24);
    }
}

/* ================= [a] head ================= */
// local Z = 0 at the skirt mouth; socket mouth at Z = skirt; top at Z = hh

module head() {
    zp = skirt + sock_h;
    difference() {
        union() {
            head_body();
            // threaded neck, lead-in chamfer at the bottom
            intersection() {
                translate([0, 0, 0]) thread_body(thr_r, thr_e, thr_p, skirt + 0.5);
                cylinder(r1 = thr_r + thr_e - 1.2, r2 = thr_r + thr_e - 1.2 + skirt + 2, h = skirt + 2);
            }
        }
        // bore through the neck, chamfered mouth
        translate([0, 0, -1]) cylinder(d = neck_bore, h = skirt + 1.01);
        translate([0, 0, -0.01]) cylinder(d1 = neck_bore + 3, d2 = neck_bore, h = 1.5);
        // socket pocket
        translate([0, 0, skirt - 0.01]) cylinder(d = sock_d + sock_tol, h = sock_h + 0.02);
        // 2x inserts for the socket screws (driven from inside the socket cup)
        for (sx = [-1, 1]) translate([sx * sock_hole_s / 2, 0, zp - 0.01]) cylinder(d = ins4_d, h = ins4_l, $fn = 32);
        // wire hole from the beam, groove under the plate to the far terminal
        translate([0, 10, zp - 1]) cylinder(d = 9, h = plate_h + 2, $fn = 32);
        translate([-2.5, -16, zp - 2.5]) cube([5, 26, 2.51]);
        // 4x M3 inserts for the beam screws
        for (p = head_scr) translate([p[0], p[1], hh - 5]) cylinder(d = ins3_d, h = 5.01, $fn = 32);
        // triangular vents in the four diagonal lower facets
        for (k = [1 : 2 : 7]) {
            lo = oct_pts(t_r(0), 22.5, skirt); mid = oct_pts(head_rm, 0, skirt + head_zm);
            tri_cut(lo[(k + 7) % 8], lo[k], mid[k], 0.5, 4, -24);
        }
        // debossed label in the front (-Y, room side) and back upper facets
        for (k = [6, 2]) head_label(k);
    }
}

// Thin "wheel" spacer, head-local coordinates: its top touches the plate (z = zp).
// An outer ring (locates it in the pocket and holds the parts together) and a
// bar under the socket's raised bar, carrying the M4 screws. Everything else is
// open, so the leads lie in the full spacer thickness: the windows either side
// lead to the wire hole, and a through slot in the middle of the bar lets the
// second lead cross under the socket's bar to the far terminal.
spc_ring = 2.4;      // ring wall
spc_slot = 5;        // lead slot through the bar (2.5 mm lead + room)
module sock_spacer() {
    zp = skirt + sock_h;
    D  = sock_d + sock_tol - 0.4;
    translate([0, 0, zp - sock_space]) difference() {
        union() {
            difference() {
                cylinder(d = D, h = sock_space, $fn = 128);
                translate([0, 0, -0.01]) cylinder(d = D - 2 * spc_ring, h = sock_space + 0.02, $fn = 128);
            }
            intersection() {
                cylinder(d = D - 0.1, h = sock_space, $fn = 128);
                translate([-D / 2, -spc_w / 2, 0]) cube([D, spc_w, sock_space]);
            }
        }
        for (sx = [-1, 1]) translate([sx * sock_hole_s / 2, 0, -0.01]) {
            cylinder(d = 4.5, h = sock_space + 0.02, $fn = 32);
            cylinder(d1 = 5.5, d2 = 4.5, h = 0.5, $fn = 32);        // elephant-foot chamfer
        }
        translate([-spc_slot / 2, -spc_w, -0.01]) cube([spc_slot, 2 * spc_w, sock_space + 0.02]);
    }
}

// low-poly head: bottom tier = the shade's top tier (mirrors it across the
// collar), crease tier turned 22.5 deg, flat top sized for the arm
function head_rt() = (head_f / 2) / cos(22.5);
module head_body() {
    hull() { oct_layer(t_r(0), 22.5, skirt); oct_layer(head_rm, 0, skirt + head_zm); }
    hull() { oct_layer(head_rm, 0, skirt + head_zm); oct_layer(head_rt(), 22.5, hh - ch);
             oct_layer(head_rt() - ch, 22.5, hh); }
}

// triangle a-b-c shrunk by k toward its centroid, cut along its outward normal
// from o_out (outside) to o_in (inside, negative)
module tri_cut(a, b, c, k, o_out, o_in) {
    m = (a + b + c) / 3;
    n0 = cross(b - a, c - a);
    n = n0 / norm(n0) * (n0 * [m[0], m[1], 0] > 0 ? 1 : -1);
    t = [for (v = [a, b, c]) m + (v - m) * k];
    hull() for (v = t, o = [o_in, o_out]) translate(v + n * o) cube(0.01, center = true);
}

// "LED ONLY" in the down-pointing upper facet centred on vertex k of the crease tier
module head_label(k) {
    top = oct_pts(head_rt(), 22.5, hh - ch); mid = oct_pts(head_rm, 0, skirt + head_zm);
    a = top[(k + 7) % 8]; b = top[k]; c = mid[k];
    u = (b - a) / norm(b - a);
    n0 = cross(b - a, c - a); m = (a + b) / 2;
    n = n0 / norm(n0) * (n0 * [m[0], m[1], 0] > 0 ? 1 : -1);
    v = cross(n, u);                       // up the facet, towards the top edge
    o = m - v * 6.5 - n * 0.6;
    multmatrix([[u[0], v[0], n[0], o[0]], [u[1], v[1], n[1], o[1]], [u[2], v[2], n[2], o[2]], [0, 0, 0, 1]])
        linear_extrude(2) text("LED ONLY", size = 3.6, halign = "center", valign = "center",
                               font = "Liberation Sans:style=Bold");
}

/* ================= shade ================= */
// local Z = 0 at the top of the collar (it butts against the head octagon),
// rim at Z = -shade_h. Tier A shares the head octagon's orientation.

function oct_pts(r, a0, z) = [for (i = [0 : 7]) [r * cos(a0 + 45 * i), r * sin(a0 + 45 * i), z]];
module oct_layer(r, a0, z) {                       // thin octagon slab for hull()
    translate([0, 0, z - 0.005]) linear_extrude(0.01) rotate(a0) circle(r = r, $fn = 8);
}
zA = -col_h;
nT = len(shade_tiers);
function t_r(i)   = shade_tiers[i][0];
function t_z(i)   = i == nT - 1 ? -shade_h + rim_h : zA - shade_tiers[i][1];
function t_rot(i) = i % 2 == 0 ? 22.5 : 0;

module shade_shell(d) {                            // d = inward offset (0 = outside)
    for (i = [0 : nT - 2]) hull() {
        oct_layer(t_r(i) - d, t_rot(i), t_z(i) + (i == 0 && d > 0 ? 1 : 0));
        oct_layer(t_r(i + 1) - d, t_rot(i + 1), t_z(i + 1));
    }
    rl = t_r(nT - 1); ro = t_rot(nT - 1);
    // rim band: 0.8 mm outer chamfer, straight inner wall - leaves a solid
    // (shade_t - 0.8) mm ring on the bed for the first layer
    hull() { oct_layer(rl - d, ro, t_z(nT - 1)); oct_layer(rl - d, ro, -shade_h + (d == 0 ? 0.8 : 1.5));
             oct_layer(rl - d - (d == 0 ? 0.8 : 0), ro, d == 0 ? -shade_h : -shade_h - 1); }
}

module collar() {
    rf = thr_r + thr_clr - thr_e;                  // crest radius of the female thread
    ri = (t_r(0) - shade_t) * cos(22.5);             // inner flat radius of tier A
    zi = -(skirt + 1.5);
    rotate_extrude($fn = 192) polygon([
        [rf, 0], [shade_rc - 1.2, 0], [shade_rc, -1.2], [shade_rc, zA],
        [ri, zA], [ri, zi - (ri - rf)], [rf, zi]]);
}

// Printable joint between the round threaded collar and the octagonal bowl:
// everything inside the bowl's outer skin above a 45 deg cone that starts at the
// bottom of the female thread. Printed rim-down, the cone is a 45 deg overhang,
// so the collar no longer floats over the bowl's corners.
module collar_fill() {
    rf = thr_r + thr_clr - thr_e;
    zi = -(skirt + 1.5);
    R  = 90;
    intersection() {
        rotate_extrude($fn = 192) polygon([[rf, zi], [R, zi - (R - rf)], [R, zi], [rf, zi]]);
        shade_shell(0);
    }
}

// vertical vent slot through the wall at azimuth az, offset x sideways. The top
// closes in a steep point (vent_tip from horizontal), so with little part cooling
// there is no shallow edge to droop. Keep the top below the collar cone (Z -21).
module vent_slot(az, v) {
    x = v[0]; zb = v[1]; zt = v[2];
    hs = vent_w / 2 * tan(vent_tip);               // height of the pointed top
    rotate(az) hull() {
        translate([34, x - vent_w / 2, zb]) cube([16, vent_w, zt - hs - zb]);
        translate([34, x - 0.005, zt - 0.01]) cube([16, 0.01, 0.01]);
    }
}

// vertical V groove cut into a surface facing +X (square s rotated 45 deg, h tall).
// Its top closes in a 45 deg roof up to a point at the surface, so printed
// upright it has no flat ceiling to bridge.
module v_groove(s, h) {
    d = s / sqrt(2);                               // depth into the wall
    hull() {
        rotate(45) translate([-s / 2, -s / 2, 0]) cube([s, s, h]);
        translate([d / 2, -0.005, h + 1.5 * d]) cube(0.01);
    }
}

module shade() {
    difference() {
        union() {
            collar();
            collar_fill();
            difference() { shade_shell(0); shade_shell(shade_t); }
        }
        // female thread, phase-matched to the neck (starts a whole pitch lower)
        intersection() {
            translate([0, 0, -(skirt + thr_p)]) thread_body(thr_r + thr_clr, thr_e, thr_p, skirt + thr_p + 0.1);
            translate([0, 0, -(skirt + 1.5)]) cylinder(r = 50, h = skirt + 1.6);
        }
        translate([0, 0, -1.8]) cylinder(r1 = thr_r + thr_clr + thr_e - 0.2, r2 = thr_r + thr_clr + thr_e + 1.6, h = 1.81);
        // grip flutes on the collar
        for (i = [0 : n_flutes - 1]) rotate(i * 360 / n_flutes)
            translate([shade_rc, 0, -col_h + 2]) v_groove(1.4, col_h - 4.5);
        // vent slots: a group of 3 down the middle of each of the 8 diamonds
        // where the flare meets the skirt
        for (i = [0 : 7], v = vent_slots) vent_slot(22.5 + 45 * i, v);
    }
}

/* ================= preview ================= */

c_primary = [0.17, 0.17, 0.18];
c_accent  = [0.93, 0.93, 0.91];   // white (head + shade)

module rim_ghost() {
    for (mx = [0, 1], my = [0, 1]) mirror([mx, 0, 0]) mirror([0, my, 0]) color([0.08, 0.08, 0.08]) {
        import("stl/rim/Corner.stl");
        import("stl/rim/sTRAIGHT.stl");
    }
    color([0.6, 0.8, 0.85, 0.25]) {
        for (s = [-1, 1]) translate([-300.5, s > 0 ? 145.5 : -150.5, 0]) cube([601, 5, 300]);
        for (s = [-1, 1]) translate([s > 0 ? 295.5 : -300.5, -145.5, 0]) cube([5, 291, 300]);
        translate([-294, -147, z_ledge]) cube([588, 294, 4]);       // lid panels
    }
}

module bulb_ghost() {          // rough shape: dome, widest band, taper into the neck
    zn = bulb_out;                 // neck end above the bulb face
    color([0.95, 0.95, 0.9, 0.6]) translate([0, 0, z_bf]) {
        scale([1, 1, 0.4]) translate([0, 0, bulb_d / 2]) sphere(d = bulb_d);
        translate([0, 0, bulb_d * 0.2]) cylinder(d = bulb_d, h = 15);
        translate([0, 0, bulb_d * 0.2 + 15]) cylinder(d1 = bulb_d, d2 = 40, h = zn - bulb_d * 0.2 - 15);
        translate([0, 0, zn]) cylinder(d = 26.5, h = skirt - sock_space + 0.1);
    }
}

module lamp() {
    if (arm_style == "vslot") {
        color(c_primary) saddle(true);
        color(c_primary) corner_vslot();
        color(c_primary) end_vslot();
        translate([0, yc, z_ut - vs_up_len]) vslot_ghost(vs_up_len);
        translate([0, ext_end, zm_v]) rotate([-90, 0, 0]) vslot_ghost(vs_len_h);
    } else {
        color(c_primary) saddle();
        color(c_primary) arm();
    }
    translate([0, head_y, 0]) {
        color(c_accent) translate([0, 0, za - hh]) head();
        color(c_primary) translate([0, 0, za - hh]) sock_spacer();
        color(c_accent) translate([0, 0, za - hh + skirt]) shade();
        bulb_ghost();
    }
}

// print orientations
if (part == "saddle") {
    translate([0, 0, sw / 2]) rotate([0, -90, 0]) saddle();
} else if (part == "arm") {
    translate([0, 0, cw / 2]) rotate([0, -90, 0]) arm(true);
} else if (part == "saddle_vslot_r" || part == "saddle_vslot_l") {
    print_half(part == "saddle_vslot_r" ? 1 : -1, [yc, z_ped], sw, saddle_pins()) saddle(true);
} else if (part == "corner_vslot_r" || part == "corner_vslot_l") {
    print_half(part == "corner_vslot_r" ? 1 : -1, [yc, zm_v], vs + 2 * vs_w + 4, corner_pins()) corner_vslot();
} else if (part == "end_vslot") {
    // upside down, flat top on the bed
    translate([0, (end_y0 + end_y1) / 2, za + end_h]) rotate([180, 0, 0]) end_vslot();
} else if (part == "spacer") {
    // flat on the bed
    translate([0, 0, -(skirt + sock_h - sock_space)]) sock_spacer();
} else if (part == "head") {
    translate([0, 0, hh]) rotate([180, 0, 0]) head();
} else if (part == "shade") {
    translate([0, 0, shade_h]) shade();
} else if (part == "assembly") {
    translate([lamp_x, 0, 0]) lamp();
    rim_ghost();
}
