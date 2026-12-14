#!/usr/bin/env bash
# Rebuilds every STL + PNG preview.  Needs: openscad (2021.01+), xvfb-run (for PNGs), python venv with trimesh (for the mesh check).
set -e
cd "$(dirname "$0")"
mkdir -p stl stl/variants png logs
S=usbc_sealed_housing.scad
# default parameters (LTW snap-in compact jack, 29.2 x 17.8 spec flange)
for p in housing cap boot_half tether; do openscad -D "part=\"$p\"" -o stl/$p.stl $S > logs/$p.log 2>&1; done
# variants
openscad -D 'part="housing"' -D 'mount_mode="nut_rear"' -o stl/variants/housing_ltw_nut_rear.stl $S > logs/v1.log 2>&1
openscad -D 'part="housing"' -D 'jack="ss52400_007"' -o stl/variants/housing_ss52400_007.stl $S > logs/v2.log 2>&1
openscad -D 'part="cap"'     -D 'jack="ss52400_007"' -o stl/variants/cap_ss52400_007.stl $S > logs/v3.log 2>&1
# previews (functional orientation, not print orientation)
cam() { xvfb-run -a -s "-screen 0 1280x1024x24" openscad -D "part=\"$1\"" -D print_orient=false --imgsize=1000,800 --projection=$3 --autocenter --viewall --camera=$2 --colorscheme=Tomorrow -o png/$4.png $S > logs/png_$4.log 2>&1; }
for p in housing cap boot_half tether; do cam $p 0,0,0,60,0,28,200 p $p; done
cam assembly 0,0,0,62,0,28,300 p assembly
cam seated_section 0,0,0,90,0,180,200 o section_cap_seated
cam seated_boot_section 0,0,0,90,0,180,200 o section_boot_seated
.venv/bin/python check_mesh.py
