# disk-fsm — Mechanical FSM with 6 disks (504/168/24/21/7/3)

Prototype of a mechanical finite-state machine with six disks whose face counts are 504, 168, 24, 21, 7, 3.

## Structure

| Disk | Faces | Speed (rel. to 504) | Role |
|------|-------|---------------------|------|
| d504 | 504 | 1x | full macrocycle |
| d168 | 168 | 3x | PSL(2,7) orbit |
| d24  | 24  | 21x | Legato (S4) |
| d21  | 21  | 24x | Staccato (F8) |
| d7   | 7   | 72x | 7th hour (Apophis) |
| d3   | 3   | 168x | Z3 (three forms of Ra) |

## Build

```bash
make py     # run Python emulation
make asm    # build NASM object
make test   # run C harness (504 steps)
```

## 3D model

Open `3d/disk_fsm.scad` in OpenSCAD and export STL.

## License

MIT — see LICENSE.
