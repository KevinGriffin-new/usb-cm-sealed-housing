// =====================================================================
//  usbc_sealed_housing.scad  --  DIY sealed USB-C panel housing, dust cap and
//  plug boot, inspired by the draft MIL-DTL-32812 "USB-CM" connector family.
//  OpenSCAD 2021.01+ (tested 2021.01).  All units mm.
//
//  Render one part:   openscad -D 'part="housing"' -o housing.stl usbc_sealed_housing.scad
//  part = "housing" | "cap" | "boot_half" | "tether" | "assembly"
//
//  READ README.md FIRST: a printed housing is NOT a rated IP67/IP68 part.
//  Every dimension marked UNVERIFIED must be checked against your real jack.
// =====================================================================

/* [Which part] */
part = "housing";        // housing | cap | boot_half | tether | assembly
print_orient = true;     // true: STL laid out as it should be printed; false: functional orientation (used for PNG previews)

/* [Enclosure] */
panel_t = 3.0;           // enclosure wall thickness (mm). Informational: used for screw-length hints only.

/* [Jack preset] */
// ltw_snapin   = Amphenol LTW UC-00PFFT-QF7001 (compact IP67 snap-in, datasheet panel cut-out)  -> fits the real 12.70 x 6.99 USB-CM oval
// ss52400_007  = Stewart/Cinch SS-52400-007 (5/8"-27 bulkhead, datasheet panel cut-out)          -> big round well, no boot
// generic_m16  = generic M16 round jack, flange in front, nut behind (ALL DIMENSIONS UNVERIFIED)
// generic_2hole= generic rectangular 2-screw flange jack (ALL DIMENSIONS UNVERIFIED)
// custom       = use custom_jack below
jack = "ltw_snapin";
jack_clr = 0.10;         // extra clearance per side on the web cut-out (FDM cannot hold the +/-0.03 mm of the LTW drawing; seal the jack in with RTV / epoxy)
// custom_jack = [shape, A, B, r_or_flat, web_t, well_L(0=USB-CM), well_W, bore_depth, rear_L, rear_W, rear_r, rear_depth, jack_screw_pitch, jack_screw_d, jack_protrusion]
//   shape "rrect": cut-out A x B with corner radius r ; shape "dhole": diameter A, B = width across the D-flat (B>=A = no flat)
custom_jack = ["rrect", 12.0, 6.0, 1.0, 2.5, 0, 0, 12.24, 15.0, 8.0, 1.0, 4.0, 0, 0, 0];

/* [USB-CM interface (draft MIL-DTL-32812, Draft 1 Fig. 5 / Fig. 6; Draft 2.1 Fig. 7 / Fig. 8)] */
usbcm_L = 12.70;         // oval long axis, nominal
usbcm_W = 6.99;          // oval short axis, nominal
usbcm_tol_max = 0.38;    // female bore is 12.70 +0.38/-0.00 x 6.99 +0.38/-0.00 (Fig. 5)
bore_fdm = 0.10;         // extra FDM allowance added to the printed bore (holes print small)
nose_gap = 0.195;        // radial gap per side between plug nose and bore

/* [Shroud / housing walls] */
shroud_wall = 1.6;       // wall of the oval shroud tube (4 perimeters of 0.4 mm)
rear_wall = 0.8;         // wall between rear cavity and panel O-ring groove

/* [Panel face O-ring (static face seal, Parker ORD 5700 Design Chart 4-3)] */
panel_oring_cs = 1.5;    // O-ring / cord cross-section (mm). 1.78 (AS568 -0xx) is the standard Parker row; 1.5 mm fits the 29.2 mm USB-CM flange better
face_squeeze = 0.27;     // 27 % -> inside Parker's 19-32 % window for static face seals
stretch = 0.02;          // O-ring stretch allowance used for the ID suggestion

/* [Nose / dust-cap radial O-ring (static radial seal, Parker ORD 5700 sec 3.6)] */
nose_oring_cs = 1.0;     // cross-section (mm); silicone cord or 1.0 mm O-ring
rad_squeeze = 0.25;      // 25 %  (Parker: max 30 % for static; keep >= 0.2 mm absolute)

/* [Mount: flange footprint + screws] */
flange_style = "usbcm";   // "usbcm" = 29.2 x 17.8, holes 23.19 apart (Draft 1 Fig. 12); falls back to "auto" if it can't fit
mount_mode = "spec_through"; // "spec_through": #2-56 clearance holes + counterbore, screws from front into nuts/tapped panel
                              // "nut_rear"   : blind captive #2-56 hex-nut pockets open to the panel face, screws come from inside the enclosure
screw_clear_d = 2.4;      // #2-56 clearance hole (0.094 in)
cbore_d = 4.5;            // #2-56 pan-head counterbore
cbore_h = 1.2;
nut_af = 4.76;            // #2-56 hex nut 3/16 in across flats
nut_t = 1.6;              // 1/16 in thick
nut_clr = 0.25;

/* [Tether] */
tether_tab = true;
tab_ext = 9.0;            // how far the housing tab sticks out past the flange edge
tab_t = 2.0;
tether_len = 40;          // centre-to-centre of the TPU strap buttons
kh_big = 5.8;             // keyhole big hole
kh_slot = 3.0;            // keyhole slot width
kh_run = 3.5;             // slot length from big-hole centre

/* [Retention: breakaway snap arms] */
ridge_h = 0.7;            // ridge height on the shroud
ridge_start = 3.5;        // distance of ridge's rim-side foot from the shroud rim
lead_ang = 30;            // lead-in ramp angle from the pull axis
rel_ang = 45;             // release-face angle from the plane perpendicular to the pull axis (0 = square, never lets go)
arm_t = 1.3;              // arm thickness
arm_w = 5.0;              // arm width
hook_len_flat = 0.5;
pla_E = 1800;             // flexural modulus guess for PETG, MPa (used only for the force estimate)
mu = 0.3;

/* [Plug boot / cap body] */
cable_d = 4.0;            // cable OD
sh_L = 8.55;  sh_H = 2.75;   // bare USB-C plug metal shell 8.25 x 2.40 + clearance (USB-C spec plug)
pb_L = 9.4;   pb_H = 3.7;    // plug base cavity (solder-type bare plug body) UNVERIFIED generic
pb_len = 8.0;
lip_t = 0.6;              // front lip that stops the plug base
boot_len = 14;
relief_len = 12;
cap_len = 7;
tab_ext_c = 7.5;

/* [Quality] */
$fn = 64;

// =====================================================================
//                         derived values
// =====================================================================
eps = 0.01;

function jp(n) =
  n=="ltw_snapin"   ? ["rrect", 10.94, 5.16, 2.15, 2.0, 0, 0, 12.24, 14.0, 6.9, 1.0, 3.5, 0, 0, 0] :
  n=="ss52400_007"  ? ["dhole", 16.00, 14.90, 0,   3.0, 25.0, 25.0, 20.3, 18.5, 18.5, 9.25, 10.0, 0, 0, 14.3] :
  n=="generic_m16"  ? ["dhole", 16.20, 16.20, 0,   3.0, 24.0, 24.0, 16.0, 26.0, 26.0, 13.0, 12.0, 0, 0, 0] :
  n=="generic_2hole"? ["rrect", 13.00, 7.00, 1.0,  3.0, 28.0, 16.0, 14.0, 28.0, 14.0, 2.0, 6.0, 18.0, 1.8, 0] :
  custom_jack;

jv = jp(jack);
shape = jv[0]; jA = jv[1]; jB = jv[2]; jR = jv[3]; web_t = jv[4];
compact = (jv[5] == 0);
bore_L = compact ? usbcm_L + usbcm_tol_max/2 + bore_fdm : jv[5];
bore_W = compact ? usbcm_W + usbcm_tol_max/2 + bore_fdm : jv[6];
bore_depth = jv[7];
rear_L = jv[8]; rear_W = jv[9]; rear_r = jv[10]; rear_depth = jv[11];
js_pitch = jv[12]; js_d = jv[13]; jack_protr = jv[14];

fl_t = rear_depth + web_t;                 // flange thickness; bore floor = web front face at z = fl_t
z_top = fl_t + bore_depth;                 // shroud rim
so_L = bore_L + 2*shroud_wall;  so_W = bore_W + 2*shroud_wall;

nose_L = bore_L - 2*nose_gap;  nose_W = bore_W - 2*nose_gap;
nose_standoff = 0.15;                       // gap between nose front and web/jack face
nose_len = bore_depth - jack_protr - nose_standoff;

// ---- O-ring gland maths (Parker ORD 5700 Design Chart 4-3 for CS 1.78 / 2.62) ----
function gw_for(cs) = cs * (cs <= 1.78 ? 1.45 : 1.45 - (cs-1.78)*0.16);   // groove width for liquids
gw = gw_for(panel_oring_cs);
gd = panel_oring_cs * (1 - face_squeeze);                                  // face gland depth
ngw = gw_for(nose_oring_cs);
nd  = nose_oring_cs * (1 - rad_squeeze) - nose_gap;                        // groove depth cut into the nose

function perim_rr(L,W,r) = 2*(L+W) - 8*r + 2*PI*r;
function perim_stad(L,W) = PI*W + 2*(L-W);

// panel groove centre-line (offset of the rear cavity)
gcl = rear_wall + gw/2;
gc_L = rear_L + 2*gcl;  gc_W = rear_W + 2*gcl;  gc_r = min(rear_r, min(rear_L,rear_W)/2) + gcl;
g_P  = perim_rr(gc_L, gc_W, gc_r);
g_ID = g_P/((1+stretch)*PI) - panel_oring_cs;      // suggested O-ring ID
g_out_x = rear_L/2 + rear_wall + gw;
g_out_y = rear_W/2 + rear_wall + gw;

// mount geometry
nut_pocket_x = (nut_af + nut_clr)/2;          // flats face +-x
nut_pocket_r = nut_pocket_x/cos(30);
hole_edge_g = (mount_mode == "spec_through") ? screw_clear_d/2 : nut_pocket_x;   // what must clear the rear-face groove
hole_edge   = (mount_mode == "spec_through") ? cbore_d/2 : nut_pocket_r;          // what must clear the flange outline
min_hole_x = g_out_x + hole_edge_g + 0.4;
spec_ok = (flange_style == "usbcm") && (mount_mode == "spec_through") && (min_hole_x <= 23.19/2);
pitch = spec_ok ? 23.19 : 2*max(min_hole_x, 11.595);
FL = spec_ok ? 29.2 : pitch + 2*(hole_edge + 1.4);
FW = spec_ok ? 17.8 : max(17.8, so_W + 6.0, 2*g_out_y + 3.2);

// nose groove centre-line perimeter, for suggested ring/cord length
n_off = nd - nose_oring_cs/2;
n_P = perim_stad(nose_L - 2*n_off, nose_W - 2*n_off);
n_ID = n_P/((1+stretch)*PI) - nose_oring_cs;

// retention geometry (all in plug-local coords: z_p = distance from the shroud rim, measured INTO the housing)
rf_len = ridge_h / tan(lead_ang);          // lead-in ramp axial length
rr_len = ridge_h * tan(rel_ang);           // release ramp axial length
d1 = ridge_start;  d2a = d1 + rf_len;  d2b = d2a + hook_len_flat;  d3 = d2b + rr_len;
a_tip = 0.15;                               // hook tip offset from shroud outer surface when seated
hook_h = 0.9;
a_in = a_tip + hook_h;                      // arm inner-face offset
hk_back_z0 = d2b - (a_in - ridge_h);        // hook release face line passes through the ridge crest edge
hk_tip_z0 = d2b + (ridge_h - a_tip)*tan(rel_ang) ;
hk_tip_z1 = hk_tip_z0 + 0.5;
hk_front_z = hk_tip_z1 + hook_h/tan(lead_ang + 5);
arm_len = hk_front_z + 0.1;
defl = ridge_h - a_tip + 0.05;
k_arm = pla_E * arm_w * pow(arm_t,3) / (4*pow(arm_len,3));       // N/mm per arm
F_arm = k_arm*defl*(tan(rel_ang)+mu)/(1-mu*tan(rel_ang));          // axial release force per arm
body_L = so_L + 2*(a_in + arm_t + 1.0);
body_W = so_W + 1.6;
cap_body_len = cap_len;

echo(str("JACK=", jack, "  compact=", compact));
echo(str("bore ", bore_L, " x ", bore_W, " depth ", bore_depth, " | shroud outer ", so_L, " x ", so_W, " | nose ", nose_L, " x ", nose_W, " len ", nose_len));
echo(str("flange ", FL, " x ", FW, " x ", fl_t, "  hole pitch ", pitch, "  spec_ok=", spec_ok, "  mount_mode=", mount_mode));
echo(str("PANEL GROOVE: width ", gw, " depth ", gd, " centre-line ", gc_L, " x ", gc_W, " r", gc_r, " perimeter ", g_P, " -> cord length ", g_P, " mm, or O-ring ID ~", g_ID, " x ", panel_oring_cs));
echo(str("NOSE GROOVE: width ", ngw, " depth ", nd, " perimeter ", n_P, " -> cord length ", n_P, " mm, or O-ring ID ~", n_ID, " x ", nose_oring_cs));
echo(str("Panel groove outer edge x=", g_out_x, "  rear-face hole/pocket inner edge x=", pitch/2 - hole_edge_g));
echo(str("RETENTION: arm_len ", arm_len, "  deflection ", defl, "  k=", k_arm, " N/mm  est. release ", 2*F_arm, " N for 2 arms (", 2*F_arm/4.448, " lbf).  Spec target: 14+-3 lbf (Draft 1 3.5.2.1) / 13+-3 (Draft 2.1)"));
echo(str("BOOT: bare USB-C shell (6.65 long, USB-C spec plug length) reaches ", 6.65 - lip_t + nose_len - bore_depth + jack_protr, " mm past the web-front plane = mated depth into a jack whose mouth is flush with the web front"));
echo(str("Suggested enclosure panel cut-out (rear cavity + 1 mm): ", rear_L+1, " x ", rear_W+1, " mm"));
if (!compact) echo("NOTE: non-compact jack -> the shroud is a large round/oval well, not the 12.70 x 6.99 USB-CM envelope; boot_half is not matched to it.");
if (flange_style == "usbcm" && !spec_ok) echo("NOTE: spec flange 29.2 x 17.8 / 23.19 does not fit this jack+mount_mode; flange auto-grown.");
if (2*gd + 0.8 > fl_t) echo("WARNING: flange too thin for the groove depth");

// =====================================================================
//                         2-D helpers
// =====================================================================
module stad(L, W) { r = W/2; hull() { translate([-(L-W)/2,0]) circle(r); translate([(L-W)/2,0]) circle(r); } }
module rrect(L, W, r) { rr = min(r, min(L,W)/2 - 0.01); offset(r=rr) square([L-2*rr, W-2*rr], center=true); }
module rear2d() { rrect(rear_L, rear_W, rear_r); }
module dhole2d(d, flat_w, c) {
  intersection() {
    circle(d=d+2*c);
    translate([-(d/2+c)-1, -(d/2+c)-1]) square([flat_w + 2*c + 1 + 0.0, d+2*c+2]);
  }
}
module jack2d() {
  if (shape == "rrect") rrect(jA+2*jack_clr, jB+2*jack_clr, jR+jack_clr);
  else dhole2d(jA, jB, jack_clr);
}
module panel_groove2d() {
  difference() {
    offset(r = gcl + gw/2) rear2d();
    offset(r = gcl - gw/2) rear2d();
  }
}
module hex2d(af) { circle(d = af/cos(30), $fn=6); }
module keyhole2d() { circle(d=kh_big); hull() { circle(d=kh_slot); translate([kh_run,0]) circle(d=kh_slot); } }

// =====================================================================
//                         HOUSING
// =====================================================================
module flange2d() { stad(FL, FW); }

module tab2d_housing() {
  // tab sticks out in -Y
  hull() {
    translate([0, -(FW/2 - 1)]) square([10, 2], center=true);
    translate([0, -(FW/2 + tab_ext - 4.5)]) circle(r=4.5);
  }
}
kh_y = -(FW/2 + tab_ext - 4.5);

module ridge_solid() {
  // ring-shaped ridge around the shroud, trimmed to the two X ends
  module slab(o, zd) { translate([0,0,z_top - zd]) linear_extrude(eps) offset(delta=o) stad(so_L, so_W); }
  intersection() {
    union() {
      hull() { slab(0, d1);  slab(ridge_h, d2a); }
      hull() { slab(ridge_h, d2a); slab(ridge_h, d2b); }
      hull() { slab(ridge_h, d2b); slab(0, d3); }
    }
    for (sx=[-1,1]) translate([sx*(so_L/2 - 0.8), 0, z_top - 12]) translate([sx*3, 0, 6]) cube([6+2, arm_w + 1.0, 14], center=true);
  }
}

module housing_body() {
  difference() {
    union() {
      linear_extrude(fl_t) flange2d();
      translate([0,0,fl_t-eps]) linear_extrude(bore_depth+eps) stad(so_L, so_W);
      ridge_solid();
      if (tether_tab) translate([0,0,fl_t - tab_t]) linear_extrude(tab_t) tab2d_housing();
    }
    // oval bore (USB-CM female interface)
    translate([0,0,fl_t]) linear_extrude(bore_depth+1) stad(bore_L, bore_W);
    // rear cavity open to the panel side
    translate([0,0,-1]) linear_extrude(rear_depth+1) rear2d();
    // jack cut-out through the web
    translate([0,0,rear_depth-0.5]) linear_extrude(web_t+1) jack2d();
    // jack's own flange screws (pilot holes from the front)
    if (js_pitch > 0) for (sx=[-1,1]) translate([sx*js_pitch/2, 0, fl_t - web_t + 0.6]) cylinder(d=js_d, h=web_t);
    // panel O-ring face groove in the rear face
    translate([0,0,-eps]) linear_extrude(gd+eps) panel_groove2d();
    // mounting holes
    for (sx=[-1,1]) translate([sx*pitch/2, 0, 0]) {
      if (mount_mode == "spec_through") {
        translate([0,0,-1]) cylinder(d=screw_clear_d, h=fl_t+2);
        translate([0,0,fl_t-cbore_h]) cylinder(d=cbore_d, h=cbore_h+1);
      } else {
        translate([0,0,-1]) linear_extrude(nut_t + 0.4 + 1) hex2d(nut_af + nut_clr);
        translate([0,0,-1]) cylinder(d=screw_clear_d, h=fl_t - 1.2 + 1);
      }
    }
    // keyhole for the tether strap
    if (tether_tab) translate([0, kh_y, fl_t - tab_t - 1]) rotate([0,0,0]) linear_extrude(tab_t + 2) keyhole2d();
  }
}

// =====================================================================
//                         PLUG-SIDE PARTS (cap, boot) in plug coords
//   z_p = 0 : body front face (seats on the shroud rim);  +z_p goes INTO the housing
// =====================================================================
module nose_solid() {
  difference() {
    union() {
      translate([0,0,-eps]) linear_extrude(nose_len+eps) stad(nose_L, nose_W);
    }
    // front chamfer
    translate([0,0,nose_len-0.6]) difference() {
      translate([0,0,0]) linear_extrude(1) stad(nose_L+2, nose_W+2);
      hull() { translate([0,0,0]) linear_extrude(eps) stad(nose_L, nose_W);
               translate([0,0,0.6]) linear_extrude(eps) stad(nose_L-1.2, nose_W-1.2); }
    }
    // radial O-ring groove
    gz = nose_len*0.5;
    translate([0,0,gz - ngw/2]) linear_extrude(ngw) difference() {
      offset(delta=1) stad(nose_L, nose_W);
      offset(delta=-nd) stad(nose_L, nose_W);
    }
  }
}

module arms_solid() {
  module slab(o, z) { translate([0,0,z]) linear_extrude(eps) offset(delta=o) stad(so_L, so_W); }
  module cutter() {
    hull() { slab(a_in, -1.0); slab(a_in, hk_back_z0); }
    hull() { slab(a_in, hk_back_z0); slab(a_tip, hk_tip_z0); }
    hull() { slab(a_tip, hk_tip_z0); slab(a_tip, hk_tip_z1); }
    hull() { slab(a_tip, hk_tip_z1); slab(a_in, hk_front_z); }
    hull() { slab(a_in, hk_front_z); slab(a_in, arm_len+1); }
  }
  intersection() {
    difference() {
      translate([0,0,-1]) linear_extrude(arm_len+1) offset(delta=a_in+arm_t) stad(so_L, so_W);
      cutter();
    }
    for (sx=[-1,1]) translate([sx*(so_L/2), 0, arm_len/2 - 0.5]) cube([ (a_in+arm_t)*2+4, arm_w, arm_len+1 ], center=true);
  }
}

module body_outer(len) { translate([0,0,-len]) linear_extrude(len) stad(body_L, body_W); }

module tab2d_cap() {
  hull() {
    translate([0, -(body_W/2 - 1)]) square([10, 2], center=true);
    translate([0, -(body_W/2 + tab_ext_c - 4.5)]) circle(r=4.5);
  }
}
kh_yc = -(body_W/2 + tab_ext_c - 4.5);

module cap() {
  difference() {
    union() {
      nose_solid();
      body_outer(cap_len);
      arms_solid();
      if (tether_tab) translate([0,0,-cap_len]) linear_extrude(tab_t) tab2d_cap();
      // grip ribs on the flanks
      for (sy=[-1,1]) for (i=[-2:2]) translate([i*3.2, sy*(body_W/2), -cap_len/2]) cube([1.2, 0.8, cap_len*0.8], center=true);
    }
    if (tether_tab) translate([0, kh_yc, -cap_len - 1]) linear_extrude(tab_t + 2) keyhole2d();
  }
}

module boot_full() {
  difference() {
    union() {
      nose_solid();
      body_outer(boot_len);
      hull() {
        translate([0,0,-boot_len]) linear_extrude(eps) stad(body_L, body_W);
        translate([0,0,-boot_len-relief_len]) cylinder(d=cable_d+3.6, h=eps);
      }
      arms_solid();
    }
    // plug-shell channel through the lip
    translate([0,0,nose_len-lip_t-0.5]) linear_extrude(lip_t+1) rrect(sh_L, sh_H, 1.0);
    // plug base cavity
    translate([0,0,nose_len-lip_t-pb_len]) linear_extrude(pb_len) rrect(pb_L, pb_H, 1.0);
    // cable channel out the back
    translate([0,0,-boot_len-relief_len-1]) cylinder(d=cable_d+0.4, h=boot_len+relief_len+1+(nose_len-lip_t-pb_len)+pb_len*0.5);
  }
}

dowel_z = [-4.0, -11.0];
dowel_x = 8.2;
dowel_d = 1.95;      // sockets for 1.75 mm filament dowels (cut 4 mm pieces) - alignment only, glue/epoxy the halves
module boot_half_local() {
  difference() {
    intersection() {
      boot_full();
      translate([-50,0,-60]) cube([100, 20, 120]);   // y >= 0 half
    }
    for (sx=[-1,1]) for (z=dowel_z) translate([sx*dowel_x, -0.01, z]) rotate([-90,0,0]) cylinder(d=dowel_d, h=2.4);
  }
}

// =====================================================================
//                         TPU TETHER STRAP
// =====================================================================
module button() {
  cylinder(d=2.6, h=tab_t + 0.4 + 0.01);
  translate([0,0,tab_t + 0.4]) cylinder(d1=2.6, d2=5.2, h=1.3);
  translate([0,0,tab_t + 0.4 + 1.3]) cylinder(d=5.2, h=0.8);
}
module tether() {
  strap_t = 1.6; strap_w = 4.0;
  hull() { cylinder(d=strap_w+1.5, h=strap_t); translate([tether_len,0,0]) cylinder(d=strap_w+1.5, h=strap_t); }
  translate([0,0,strap_t - 0.01]) button();
  translate([tether_len,0,strap_t - 0.01]) button();
}

// =====================================================================
//                         top level
// =====================================================================
module housing() {
  if (print_orient) translate([0,0,z_top]) rotate([180,0,0]) housing_body();   // front rim on the bed, rear (O-ring face) up
  else housing_body();
}
module cap_out() {
  if (print_orient) { translate([0,0,body_W/2 + 0.4]) rotate([-90,0,0]) translate([0,0,cap_len]) cap(); }
  else cap();
}
module boot_half_out() {
  if (print_orient) translate([0,0,0]) rotate([90,0,0]) translate([0,0,boot_len]) boot_half_local();
  else boot_half_local();
}

if (part == "housing") housing();
else if (part == "cap") cap_out();
else if (part == "boot_half") boot_half_out();
else if (part == "tether") tether();
else if (part == "fit_cap") intersection() { housing_body(); translate([0,0,z_top]) mirror([0,0,1]) cap(); }
else if (part == "fit_boot") intersection() { housing_body(); translate([0,0,z_top]) mirror([0,0,1]) boot_full(); }
else if (part == "seated_section") difference() {
  union() { color("SteelBlue") housing_body(); color("OrangeRed") translate([0,0,z_top]) mirror([0,0,1]) cap(); }
  translate([-50,-0.01,-50]) cube([100,50,100]);   // remove y>0 half to show the XZ section
}
else if (part == "seated_boot_section") difference() {
  union() { color("SteelBlue") housing_body(); color("OrangeRed") translate([0,0,z_top]) mirror([0,0,1]) boot_full(); }
  translate([-50,-0.01,-50]) cube([100,50,100]);
}
else if (part == "assembly") {
  housing_body();
  // cap exploded above the rim, nose pointing into the bore
  translate([0,0,z_top + 22]) mirror([0,0,1]) cap();
}
