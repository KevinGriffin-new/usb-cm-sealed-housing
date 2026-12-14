import trimesh, sys, glob
for f in sorted(glob.glob('stl/*.stl')+glob.glob('stl/variants/*.stl')):
    m = trimesh.load(f)
    comps = m.split(only_watertight=False)
    print(f"{f}: faces={len(m.faces)} watertight={m.is_watertight} winding_ok={m.is_winding_consistent} volume={m.volume:.1f} mm3 bbox={[round(x,2) for x in m.extents]} components={len(comps)} zmin={m.bounds[0][2]:.2f}")
