# SP4-M2C-E79 · A further marked reduction to 3,379 ideal tetrahedra

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance as a bounded E packet on checkout `28f3f69e6ee68926cefe82ae69163446b3879817`. The request specifies Astra/ultra for the lead and Sol 6.2/ultra for bounded readers. Independent serving model and realized effort are unavailable. The input is the sole torus cusp of the smooth oriented outward minus \(n=2\) Miller–Schupp material knot exterior. The E74 decorated input signature has SHA-256 `81d079655021187540a0896205c51fcc7673874b147699a78354f0a10dbd5524`. [Frozen geometry request](REQUEST_M2C_E78_E80_ONE_TRIVIAL_HOLE_20261203.md) · [E74 marking and certificate](RETURN_M2C_E74_MARKED_IDEAL_REDUCTION_20261203.md)

## Six passes from E74

All six searches started from a fresh import of the 3,400-tetrahedron signature. The seed initializes the C random generator. The nonzero blowup multiples select SnapPy's randomization followed by simplification, while multiple zero directly selects the seeded simplifier. The four-edge iteration argument counts sweeps since the last decrease. The recorder assigns stable identifiers to new tetrahedra and saves each accepted atomic move. SnapPy 3.1.1 on arm64 macOS completed each pass within the 90-second limit. [Pinned SnapPy 3.1.1 source archive](https://pypi.org/project/snappy/3.1.1/#files)

| Seed | Four-edge iteration argument | Blowup multiple | Final tetrahedra | Wall seconds |
|---:|---:|---:|---:|---:|
| 79 | 30 | 0 | 3,395 | 9.16 |
| 80 | 30 | 1 | 3,385 | 13.73 |
| **81** | **60** | **1** | **3,379** | **13.66** |
| 82 | 30 | 2 | 3,395 | 15.02 |
| 83 | 90 | 1 | 3,381 | 19.78 |
| 84 | 60 | 2 | 3,382 | 21.59 |

## Replay of the best pass

Seed 81 saves 21 tetrahedra relative to E74 and 72 relative to the E66 ideal exterior. Its trace has 54,998 \(2\to3\), 53,131 \(3\to2\) and 944 \(2\to0\) moves, followed by one cusp-curve normalization. The peak is 5,041 tetrahedra. The net change is \(54{,}998-53{,}131-2\cdot944=-21\).

Replaying the winning stable-identifier trace converted it into the four-byte E74 format, with the same labeled output. The deposited driver then reads the fixed E74 signature, verifies the trace hash and independently replays the local move records using E74's pinned source checker. The checker requires the recorded edge degree, valid local indices and success of every move. The 6.187-second replay reproduced the exact labeled output, which includes both signed cusp curve arrays. The output signature is generated with orientation, cusp ordering and curve directions retained. Reloading that signature gives one torus cusp with a combinatorial isomorphism taking cusp 0 to cusp 0 and inducing \(I_2\) on the ordered signed cusp basis. A separate Regina 7.4.1 read confirmed that the E74 and E79 face pairings each give a valid connected oriented ideal triangulation with one torus vertex link. The local updates in SnapPy 3.1.1's `simplify_triangulation.c` carry the signed peripheral weights for each move, and `tidy_peripheral_curves.c` recovers the two classes by algebraic intersection in the same cusp. [Replay driver](../../numerics/m2c_e79_marked_ideal_reduction.py) · [Trace](../../numerics/m2c_e79_ideal_moves.bin.gz) · [Oriented decorated signature](../../numerics/m2c_e79_k_cusp.isosig) · [E74 format and signed transport](RETURN_M2C_E74_MARKED_IDEAL_REDUCTION_20261203.md#ideal-reduction-and-move-certificate)

| Record | Bytes | SHA-256 |
|---|---:|---|
| Compressed trace | 180,362 | `2d7d32ae74e302f60bb987407b26c3341d5e3ab571dbf2a593fb078b4ed1b991` |
| Raw trace | 436,296 | `5ee2352fe2c9e75c00aaf6e9bfaed876008ff74663ded33bf6c4516974ba1797` |
| Labeled output | 918,173 | `9f3ea3631596bf7bf117ffd803c787671d849ae92920842586c9096db7e7b7bb` |
| Decorated signature | 12,403 | `bf06a49829047e0d2ac1ec19203e22623b00f583e22016474cf8ee07fb6a0fb5` |

The signed cusp classes in the certificate are unbased classes. The rooted identification of the positive meridian \(+g_{32}\) is in E64. For a compression claim, E60 identifies the only possible essential boundary slope as the meridian up to sign and specifies the carried-link comparison to the old \(y\)-belt. The four spectator attaching tubes, both reverse attaching products and the native cap are data of that physical comparison. The scope of E79 is the six seeded searches and the certified decrease of the marked ideal triangulation. [E64 physical basing](RETURN_M2C_E64_PERIPHERAL_20261203.md) · [E60 slope and link comparison](RETURN_M2C_E60_MERIDIAN_20261203.md#the-old-belt-and-the-permitted-transport)

Run the replay from the repository root with SnapPy 3.1.1 and Clang available.

```sh
python3.10 -B papers/master-2/numerics/m2c_e79_marked_ideal_reduction.py \
  /path/to/snappy-3.1.1.tar.gz
```
