# SSR-E03f spanning disk for the cap-2 pair

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Baseline `3d3099cedac4` with the first-saddle return. The helper was dispatched as gpt-6.2-sol at ultra effort. Exact server telemetry was unavailable. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_CAP2_DISK_20261130.md)

The marked cap 2 bounds a disk meeting the attaching trefoil exactly twice in the extracted two-component link. The signed intersections are opposite. Together with the fixed pair's nonzero determinant and linking number zero, this gives geometric intersection minimum two over spanning disks for this cap in the pair. [Exact receipt](receipt.json)

## From the frozen diagram to a simple cap

The reconstruction uses the first-saddle script and extracts slots 1 and 2 of its 39-crossing output. Slot 1 is the component persisting to cap 2. Slot 2 is the original transported trefoil. The extraction agrees with the frozen 12-crossing PD, its labels and its orientations. [First-saddle receipt](../row1_joint_band/receipt.json) · [Cap genealogy](../row1_belts/README.md)

| Move | Supporting face in the pair |
| --- | --- |
| RII removing 24 and 32 | `[(32,3),(24,2)]` |
| RIII | `[(3,2),(0,2),(34,3)]` |
| RIII | `[(20,0),(34,0),(0,1)]` |
| RI removing 0 | `[(0,1)]` |

The resulting pair has nine crossings, six mixed and three trefoil self-crossings. The cap has no self-crossings. The replay checks each face, surviving labels, component order and arrows. The trefoil retains its three positive self-crossings and the carried Seifert coefficient $+3$.

## The disk and its two punctures

In the projection sphere the cap is the Jordan curve with oriented mixed-vertex order $34,12,2,22,3,20$. Glue adjacent projected faces across trefoil edges to partition the complement of this curve. The faces $0,3,5,8$ in the recorded face enumeration give the chosen open disk side. Its closure is the cap's spanning disk at height zero. The three trefoil self-crossings $10,16,21$ project to the other side.

| Oriented trefoil darts bounding an interior arc | Endpoint heights | Disk intersections |
| --- | --- | --- |
| `(22,0)` to `(2,1)` | $-1,+1$ | One upward crossing |
| `(12,0)` to `(34,0)` | $-1,-1$ | Zero |
| `(20,3)` to `(3,0)` | $+1,-1$ | One downward crossing |

The three proper projected arcs join consecutive pairs of boundary vertices. In a unit disk chart, put the six boundary vertices at equal angular spacings in the recorded order and use straight chords for the arcs. The crossing-free projected arc system realizes this chart up to a disk isotopy fixing the endpoints. Interpolate the heights along those chords. The punctures occur at their respective midpoints, on the chords joining 22 to 2 and 20 to 3. Every mixed crossing uses above-cap height $+1$ or below-cap height $-1$ as dictated by its recorded over/under data. At each exterior trefoil self-crossing set the underpass to $-2$ and the overpass to $-1$, and interpolate along the exterior edges. Smoothing leaves the midpoint intersections transverse. The height slopes have opposite signs with either common choice of disk normal.

The recorded Fox and independent bracket determinants both have absolute value eight. Thus the pair is nonsplit. A spanning disk disjoint from the trefoil would put the cap in a small ball neighborhood of that disk disjoint from the trefoil. Linking number zero makes the signed sum of intersections vanish, so a transverse disk has an even positive count. The displayed disk attains the lower bound. This disk was constructed after forgetting the other marked curves. Its simultaneous placement with the other dotted circles and saddle attaching curves remains a separate geometric question. [Fox determinant](../row1_cap2/receipt.json) · [Independent bracket determinant](../row1_cap2_check/receipt.json)

## Replay

The bounded search admitted 16 diagrams and expanded 10, with nonincreasing crossing count. The searched run including input reconstruction and exact path replay took 0.440 s and 113,508,352 bytes peak resident memory on Darwin arm64. The disk step uses the side with no projected trefoil self-crossings. Each of the three interior arcs is then assigned an explicit affine height, and the replay checks the global height order at all exterior crossings. [Replay code](replay.py)

From this directory, use Python 3.10.0 with SnapPy 3.1.1 and Spherogram 2.4.1 in the same environment as the first-saddle input.

```sh
python -B replay.py --search | cmp - receipt.json
```

Omit `--search` to replay just the saved four-move path.

