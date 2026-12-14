# Sealed USB-C housing, dust cap and plug boot (USB-CM-inspired, 3D-printed)

DIY take on the US Army draft **MIL-DTL-32812 "USB-CM"** idea: a USB-C core inside an oval sealed shroud
(12.70 x 6.99 mm) with breakaway retention, silicone seals and a dust cap. Built around a cheap, off-the-shelf IP67
USB-C panel jack and printed on a Prusa MK-series (0.4 mm nozzle).

> **Honest status: this is a first-iteration design. It has been modelled, rendered, mesh-checked and checked for
> part-to-part interference in CAD. Nothing has been printed, fitted to a real jack, or leak-tested.**
> A printed housing will not reach a true IP67/IP68 rating until *you* test it (see "Leak test"). Treat it as a
> splash/spray-resistant prototype until it passes your own dunk or vacuum test.

Everything lives in one parametric file: **usbc_sealed_housing.scad** (OpenSCAD 2021.01+). \`./build.sh\` regenerates every STL and PNG.

## Files

| File | What |
|---|---|
| \`usbc_sealed_housing.scad\` | the parametric model (parameters at the top) |
| \`stl/housing.stl\` | (a) panel/bulkhead housing, **print orientation** (front rim on bed, O-ring face up) |
| \`stl/cap.stl\` | (b) tethered dust cap with its own O-ring, print orientation (lying on its side) |
| \`stl/tether.stl\` | (b) TPU tether strap, print flat |
| \`stl/boot_half.stl\` | (c) plug boot half, **print 2 copies** (identical halves), flat face down |
| \`stl/variants/\` | \`housing_ltw_nut_rear\` (captive-nut mount), \`housing_ss52400_007\` + \`cap_ss52400_007\` (big round-jack well) |
| \`png/\` | previews: housing, cap, boot_half, tether, assembly (exploded), section_cap_seated, section_boot_seated |
| \`build.sh\`, \`check_mesh.py\` | rebuild everything / verify watertight STLs (trimesh) |
| (not included) | third-party datasheets and handbook pages are linked below instead of copied |

Render one part by hand: \`openscad -D 'part="housing"' -D 'jack="ss52400_007"' -D 'mount_mode="nut_rear"' -o x.stl usbc_sealed_housing.scad\`.
\`part\` = housing | cap | boot_half | tether | assembly. Set \`print_orient=false\` for functional orientation.
The console prints a summary (flange size, groove sizes, O-ring/cord lengths, estimated breakaway force, suggested enclosure cut-out).

## What the draft spec says (and what I used)

Read from the PDFs in \`/workspace/usb-cm/\` (Draft 1 = 13 Apr 2026, Draft 2.1 = 7 Oct 2026). Dimensions are in the figures, not the text, so these come from the drawings.

| Item | Value | Source |
|---|---|---|
| Female (receptacle) oval bore | 12.70 +0.38/-0.00 x 6.99 +0.38/-0.00 mm (.500 +.015/-.000 x .275 +.015/-.000 in) | Draft 1 Fig. 5 (p.33); Draft 2.1 Fig. 7 (p.35) |
| Bore depth | 12.24 mm (.482 in; .484 in in D2.1); outer step 14.78 mm | Fig. 5 / Fig. 7 |
| Male (plug) oval nose | 12.70 +/-0.05 x 6.99 +/-0.05 mm, USB-C exposed length 6.65 +/-0.10 mm, nose ~11.33 mm | Draft 1 Fig. 6 (p.34); Draft 2.1 Fig. 8 |
| Plug general max size | body ~16.5 x 10.7 mm, cable max O.D. 6.4 mm, strain relief to 17.8 x 19.6 mm | Draft 1 Fig. 7 (p.35) |
| Bulkhead flange | 29.2 x 17.8 mm max, 2 holes 23.19 +/-0.12 mm apart, 2x #2-56 x 7.37 mm deep (second view: 2x 1.8 mm holes) | Draft 1 Fig. 12 (p.40). Draft 2.1 Fig. 14 is a "reference design" with **no dimensions** |
| Breakaway retention | 14 +/-3 lbf uncoupling force (Draft 1) / 13 +/-3 lbf (Draft 2.1) | Draft 1 §3.5.2.1; Draft 2.1 §3.5.2.1 |
| Locking receptacle | min 45 lbf uncoupling; collar actuation 4-6 lbf | §3.5.2.2 (both drafts) |
| Gaskets, grommet, interface seals | silicone or fluorosilicone elastomer | Draft 1 §3.3.2.g |
| Dust caps | spec only requires them for shipping | Draft 1 §3.8.1.1 |
| Glove use | must be operable with gloves | §3.8.2.1 |
| Unmated water jets | IP X6 | §3.17 |
| Immersion (qualification) | fresh and salt water, 33 ft +/-1 ft for 10 h | Draft 1 §3.25.1 |
| Cable tension | 100 lb (cable), 30 lb (device interface cable) | Draft 2.1 §3.18.2 |

My reading of the drawings: the **receptacle** has the oval *bore* (Fig. 5) and the **plug** has the oval *nose* (Fig. 6). The housing copies the bore; the cap and boot copy the nose.

## The parts

### (a) Housing (\`housing.stl\`) - default: Amphenol LTW snap-in jack, spec flange
* Flange 29.2 x 17.8 x 5.5 mm, holes 23.19 mm apart (Draft 1 Fig. 12). Mount holes: 2.4 mm clearance for #2-56 with a 4.5 mm counterbore on the front (\`mount_mode="spec_through"\`; nut or tapped hole in your enclosure), or blind captive hex-nut pockets open to the panel face (\`mount_mode="nut_rear"\`, screws from inside the enclosure, nothing goes through to the outside; flange grows to ~34.3 mm).
* Oval bore 12.99 x 7.28 mm (spec 12.70/6.99 + half the +0.38 tolerance + 0.10 mm FDM allowance), 12.24 mm deep, shroud wall 1.6 mm (outer 16.2 x 10.5 mm).
* Web 2.0 mm with the jack cut-out (default 10.94 x 5.16 mm + 0.10 mm/side), rear cavity 14.0 x 6.9 mm x 3.5 mm for the jack flange and tail.
* **Panel face O-ring groove** in the rear face: 2.18 mm wide x 1.10 mm deep for a 1.5 mm cross-section ring (27 % squeeze), centre-line path 17.8 x 10.7 mm (51.9 mm round the loop).
* Two retention ridges on the shroud ends (0.7 mm high, 30 deg lead-in, 45 deg release face) for the plug/cap snap arms.
* Optional tether tab with a keyhole (\`tether_tab\`). The tab sticks out 9 mm past the 17.8 mm flange edge, so it exceeds the spec footprint; turn it off for a strict-spec flange.
* Suggested enclosure cut-out: 15.0 x 7.9 mm (rear cavity + 1 mm) plus two #2-56 holes.

### (b) Dust cap (\`cap.stl\`) + tether (\`tether.stl\`)
* Oval nose 12.60 x 6.89 mm, 12.09 mm long (0.15 mm short of the web), with a **radial O-ring groove** (1.45 mm wide x 0.56 mm deep for 1.0 mm cross-section, 25 % squeeze) - the cap seals the bore itself, independent of the jack's unmated rating (the draft's unmated sealing is weak, so this matters).
* Same snap arms as the plug (so cap and plug are interchangeable), 7 mm grip body 22.9 x 12.1 mm with ribs, keyhole tab.
* TPU strap (5.5 x 1.6 mm, 40 mm between button centres) with a button head at each end that drops through the big keyhole circle and slides into the slot. Print the cap tether strap in TPU 95A, 0.2 mm layers, no supports.

### (c) Plug boot (\`boot_half.stl\` x2)
* Two identical clamshell halves. Same oval nose + O-ring groove + snap arms as the cap, 14 mm body, 12 mm tapered strain relief for a 4.0 mm cable (\`cable_d\`).
* Holds a **bare USB-C plug** (solder-type plug body, about 9.4 x 3.7 mm, 8.25 x 2.4 mm shell); a moulded cable plug will not fit inside a 12.7 x 7 nose. The shell sticks out 6.05 mm past the nose; mated depth into a flush jack is about 5.9 mm (the console prints this).
* Alignment: four 1.95 mm sockets for 1.75 mm filament dowels (cut 4 mm pieces). Pot the plug and cable with epoxy before closing, then glue the halves (CA gel or epoxy).
* **Retention = breakaway snap arms**: two cantilever arms (1.3 x 5 mm, 7.6 mm long) hook behind the housing ridges. Beam estimate with E = 1800 MPa, mu = 0.3 gives **about 25 N (5.5 lbf)** for the pair, vs. the spec's 14 +/-3 lbf (62 N). It is a rough number: tune \`ridge_h\`, \`arm_t\`, \`arm_w\`, \`rel_ang\` after a pull test with a spring scale. Locking (bayonet/collar) retention is **not** implemented.
* The boot only matches the compact 12.7 x 7 oval; it is not matched to the large-well presets.

## Jack presets and what is verified

| Preset | Fields | Status |
|---|---|---|
| \`ltw_snapin\` = Amphenol LTW **UC-00PFFT-QF7001** (IP67, SMT snap-in, 24 pin, 20 V, 5 A, -25..85 C) | cut-out **10.94 +/-0.03 x 5.16 +/-0.03**, inner step 9.06 x 3.28, corners R2.15 / R1.36, flange height 6.46, panel "2.00 / 1.00" | **Verified** from the LTW catalog p.3 (drawing). **Assumed:** flange width 14 mm (not dimensioned; I read ~14 mm off the picture), rear tail depth 3.5 mm, the meaning of the 2.00/1.00 callouts, jack face flush with the web front. FDM cannot hold +/-0.03 mm, so seal the jack in with RTV or epoxy; the snap latch will not work in a printed web. |
| \`ss52400_007\` = Stewart/Cinch **SS-52400-007** (IP67, 5/8"-27 UNS, right-angle PCB pins) | panel cut-out **O16.00 +/-0.05 with a flat at 14.90 +/-0.05**, max panel 0.118 in / 3.0 mm, thread length 17.30, hex 20.60, EPDM O-ring, jam nut 11.3-13 in-lb, dust cap SS-52400-011 | **Verified** from drawing CT520018 rev A2. **Assumed:** rear body O18.5 x 10 deep (not dimensioned), thread protrusion 14.3, nut well 25 mm. **The drawing states "20 V max, 1.0 A"**, so this jack does **not** meet your 60 W tier even though the Cinch product sheet quotes 5 A. Because the barrel is 16 mm, the shroud becomes a big ~28 mm round well, not the USB-CM oval, and the boot does not apply. Use it as a robust but bulky option. |
| \`generic_m16\` | O16.2 hole, nut well 26 | **UNVERIFIED placeholders.** Measure your jack. |
| \`generic_2hole\` | 13 x 7 cut-out, flange screws 18 mm apart | **UNVERIFIED placeholders.** Measure your jack. |
| \`custom\` | \`custom_jack\` array at the top | yours |

Amphenol LTW **UC-00PMFY-SC7001** (circular, 13/16"-28 UNS, IP67, 3 A): listed in the same catalog and on amphenolltw.com, but I did not get a dimensioned panel cut-out for it, so it is **not** a preset.

### Datasheets I actually opened this session
* Cinch/Stewart SS-52400-007 drawing: https://www.cinch.com/media/drawings/products/ethernet-usb/dr-STW-SS-52400-007.pdf
* Cinch/Stewart IP-rated USB-C product sheet (Farnell copy): https://www.farnell.com/datasheets/4772634.pdf
* Amphenol LTW USB Type-C waterproof catalog (Digi-Key copy): https://media.digikey.com/Resources/Amphenol-LTW/amphenol-ltw-usb-type-c-waterproof-connectors.pdf
* Seen only in search-result excerpts, **not opened**: amphenolltw.com/product-info/USB/USB-Receptacle/UC-00PMFY-SC7001.html and the Digi-Key/Mouser listings. The Mouser "AmphenolLTW_USBConnector.pdf" link returned an HTML page, not a PDF.
* Copies are in \`ref/ds/\`. **No prices were verified, so none are listed.**

## O-ring / gland maths (Parker)

Source: Parker O-Ring Handbook **ORD 5700** (2018 edition), Section 4, **Design Chart 4-3 "O-Ring Face Seal Glands"** and Section 3.6 "Squeeze". Parker's own PDF URL gave a 403, so I read a third-party copy at
https://static1.squarespace.com/static/5e25fda66b02aa4a67e0e89b/t/5e307134d4520c015cc544c8/1580233039488/PARKER+O-RING+HANDBOOK.pdf (excerpts in \`ref/\`).

* 1.78 mm (.070 in) section: gland depth 1.27-1.37 mm (.050-.054 in), squeeze 19-32 %, groove width for liquids 2.57-2.72 mm.
* 2.62 mm (.103 in) section: depth 1.88-2.03 mm, width for liquids 3.45-3.61 mm.
* Sec. 3.6: static seals may be squeezed up to about 30 % (more than that risks early deterioration; 30 % can make radial seals hard to assemble); minimum squeeze about 0.2 mm for any section.
* The model uses depth = CS x (1 - squeeze) and width = 1.45 x CS (stepping down above 1.78 mm). **The 1.5 mm and 1.0 mm sections I use are not rows in Parker's table; they are scaled from it.** FDM surfaces are rough, so I defaulted the face seal to 27 % and the radial seal to 25 % (nose gap included). Print a groove test strip before the real part.

## Bill of materials (part numbers only, no prices)

| Item | Qty | Notes |
|---|---|---|
| IP67 USB-C jack | 1 | Default: Amphenol LTW UC-00PFFT-QF7001. Alternatives: Stewart SS-52400-007 (1 A / 20 V per its drawing), or a no-name panel jack (measure it, then use \`custom\`) |
| Panel face O-ring or cord | 1 | **1.5 mm cross-section, ~51.9 mm path** (~15 x 1.5 mm ID x CS nearest standard, about 0 % stretch; 14 x 1.5 would be ~7 % stretched). Or cut 1.5 mm silicone cord to 52 mm and splice with CA. Silicone 50-70A |
| Nose O-ring or cord (cap and plug) | 1 each | **1.0 mm cross-section, ~32.7 mm path** (9 x 1.0 stretches ~4 %; 9.5 x 1.0 ~0 %) or 33 mm of 1.0 mm cord. Silicone or EPDM |
| #2-56 screws + nuts (stainless), plus washers | 2 | length = panel + 5.5 mm flange (spec_through) or panel + nut pocket (nut_rear) |
| 1.75 mm filament offcuts | 4 | boot alignment dowels |
| Bare USB-C plug (solder type) | 1 | check 8.25 x 2.4 mm shell, ~9.4 x 3.7 body; adjust \`pb_*\` |
| Cable | - | 4.0 mm O.D. default; USB 2.0 needs VBUS, GND, D+, D-, CC (Rd 5.1 k on a sink-only plug). 60 W (20 V x 3 A) needs 3 A-rated conductors and a power source that negotiates it |
| Epoxy (potting, clear 2-part) / neutral-cure silicone RTV | - | pot the plug, seal the jack to the web |
| Smooth-On XTC-3D (or thin 2-part epoxy) | - | brush-on coating, follow its mix ratio; keep it out of the groove |
| TPU 95A | ~1 g | tether |
| PETG or ASA | ~15 g | housing 2.7 cm3, cap 2.8, boot 2 x 2.6 |

**Salt water, O-rings:** silicone is what the draft calls for (§3.3.2.g) and EPDM is the usual marine alternative; nitrile (NBR) is the weakest for UV/ozone. I did not verify compatibility charts this session, so check Parker's compatibility table for your fluid and temperature. Use stainless screws (and keep them out of the wet side where you can).

## Print notes (Prusa MK3/MK4, 0.4 mm nozzle)

* **Material: PETG or ASA. Not PLA** (creeps under O-ring load and softens in a hot enclosure). ASA needs an enclosure; PETG is easier. Print dry filament.
* **Perimeters: 4-5, infill 100 % around seals.** The parts are small; just run 100 % infill (or use a modifier around the groove and bore). Top/bottom 5+ layers.
* **Layers 0.10-0.15 mm** for housing, cap and boot nose. Strap 0.2 mm.
* **Orientation (the STLs are already in print orientation):**
  * Housing: front rim on the bed, O-ring face **up**. The face groove prints as an open slot with a flat floor, and the shroud wall layer lines run around the oval bore (good for a radial seal). The 30 deg ridge lead-in is the steepest overhang; no supports needed. The bore ceiling bridges ~7 mm; use "bridge flow" or a sacrificial layer if it sags.
  * Cap: on its side with the tab up. Arms lie in the layer plane, so their bending load is along the layers (strong). Use a 3-4 mm brim.
  * Boot halves: flat face down. Same reason. **Do not print the arms standing vertical**: layers will split.
  * Tether: flat, TPU 95A, slow (20-25 mm/s), direct drive friendly.
* **Squish check:** first-layer elephant foot will pinch the groove; set elephant-foot compensation 0.1-0.2 mm. Hole/pocket sizes already include \`bore_fdm\`, but **calibrate with a test ring** (print only the shroud, check a caliper against 12.99 x 7.28).
* **Sealing the print:** FDM layer lines leak under pressure. Brush a thin coat of XTC-3D or 2-part epoxy over the outside, inside the bore and over the rear face; after cure, lightly wet-sand the O-ring faces flat and keep the groove at its designed depth (a 0.2 mm coat steals most of a 0.55 mm radial groove; mask it or re-sand). Seal the jack to the web and the screw heads/nuts to the panel with RTV or epoxy.
* Seal path to check: (1) jack-to-web (your RTV/epoxy), (2) panel face O-ring (needs a flat, dry panel; wipe it), (3) mounting screws and the panel holes behind them (use \`nut_rear\` blind pockets so the outside has no through hole), (4) the cap/plug nose O-ring against the bore, (5) the cable exit and plug potting.

## Leak test

1. **Dunk:** mount to a scrap enclosure with a dry tissue and a pinch of desiccant inside, fit the cap, submerge 1 m (IP67 means 1 m for 30 min per IEC 60529; I did not verify the standard text this session) for 30 min, open and look. Then repeat with a mated plug and cable. Do salt water last.
2. **Vacuum (more sensitive):** hand vacuum pump with gauge on the enclosure side or a sealed test box; pull about -30 kPa, hold 5 min, watch for decay. Soapy water on the outside shows bubbles. Do not go to hard vacuum on a thin printed wall.
3. Cycle it: 20 mate/unmate cycles, cap on/off, thermal swing, then retest. A printed shroud will creep under O-ring load; re-check after a week.
4. Measure the breakaway pull with a spring scale and adjust the arm parameters.

## Limitations / open questions

* Not printed, not fitted, not leak-tested; dimensions at the printer will differ. The snap-arm force is a beam estimate (and PETG creeps).
* The LTW jack's flange width and tail depth are assumed; the generic presets are placeholders. **Which exact jack did you buy?** Send me its flange size, body depth and thread, and I'll tune the cut-out.
* Only breakaway retention is done. Locking collar/bayonet, a silicone overmould boot and strain-relief testing are not.
* The plug side needs a bare solder-style USB-C plug; I have not checked a specific part number.
* The housing is a USB-2.0/60 W class design only; no USB 3 differential-pair or shielding work. Salt-water electrical safety (20 V) is your call.
* Spec flange (29.2 x 17.8) fits only the compact LTW preset; every other preset auto-grows the flange. The tether tab sticks out of the 17.8 mm limit.
