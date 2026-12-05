# E17 · Native cuts of the four-pentachoron sphere Q

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Bounded execution was assigned to `gpt-6.2-sol` at ultra effort. The serving model and effort are unavailable independently of that assignment. Source checkout `1c7c4dc8b301`. Input is the native signature and orientation frozen in the master. This is a working exact incidence calculation in the generalized PL triangulation, with a replay script. [R05 freeze](../../../master-3/research-progress/03_PROGRESS.md#r05--b12-authenticates-q-and-freezes-e17--4-december-2026) · [Replay script](../numerics/e17_native_q.py)

Every nonempty proper union of native pentachora has a connected common frontier with a singular normal link. Both images on its sides fail the PL manifold-with-boundary test at the witness. All four possible three-to-one replacements therefore fail before the one-cell filling or its boundary marking is needed.

## Input and frontier

Regina 7.4.1 in Python 3.10.0 decodes and re-encodes `eAMPcaabcddd+aoa+aAa8aQara`, with \(f=(2,2,8,10,4)\). The decode is valid, closed, connected and orientable, with oriented simplex signs \((+,-,+,-)\) in the native order \(0,1,2,3\). The incidence tests below use the decoded maps. Faber–Murphy v1 §1 gives the signature and face vector in (1), and describes its auxiliary surgery model in (2). Neither the PL identification of \(Q\) with the standard sphere in Theorem 1.1 nor the auxiliary model enters the test. The generalized triangulation and validity conventions are those of Burke–Burton–Spreer v2 §2.1. [Faber–Murphy §1](https://arxiv.org/html/2610.27283v1#S1) · [Burke–Burton–Spreer §2.1](https://arxiv.org/pdf/2412.04768v2#page=4)

In pairing \((i,a)\) to \((j,b)\), the second coordinate is the omitted vertex. The permutation is written as the ordered images of \(0,1,2,3,4\), with \(a\mapsto b\). The reverse pairing uses the inverse permutation. The script checks this and the oriented cancellation on each pair. The IDs \(F_i,t_i,e_i\) refer to ambient tetrahedra, triangles and edges in the decoded table.

| ID | Pairing direction | Permutation |
| --- | --- | --- |
| \(F_0\) | \((0,4)\to(1,4)\) | `01234` |
| \(F_1\) | \((0,1)\to(0,3)\) | `03214` |
| \(F_2\) | \((0,0)\to(0,2)\) | `23104` |
| \(F_3\) | \((1,3)\to(2,2)\) | `10324` |
| \(F_4\) | \((1,0)\to(1,2)\) | `23104` |
| \(F_5\) | \((1,1)\to(2,1)\) | `01234` |
| \(F_6\) | \((2,4)\to(3,3)\) | `14023` |
| \(F_7\) | \((2,3)\to(3,1)\) | `23014` |
| \(F_8\) | \((2,0)\to(3,0)\) | `01234` |
| \(F_9\) | \((3,2)\to(3,4)\) | `03421` |

Bit \(i\) selects native simplex \(i\). Give each top cell its selected or exterior color. The closed side images meet in the union of cross-color tetrahedra and their faces. For a lower face with both colors incident, the dual graph of its full ambient normal link connects the chambers across facets. A path from one color to the other therefore passes through a cross-color tetrahedron containing that face. This proves that the lower faces already appear in the listed frontier. The replay uses occurrences in the full quotient for this link test. A side made by retaining only its internal pairings can split occurrences identified in the ambient space. For instance, cell 2 alone before exterior identifications is a simplex, whereas its image (mask 4) has six normal frontier rays at \(t_3\).

All seam tetrahedra and all cell images contain the ambient vertex 0. Thus the closed frontier and both closed side images are connected in every row. The table separately counts components of the open interiors in \(Q\), using the native facet dual graph restricted to each color. Within one color, any interior point in a lower face has an all-one-color neighborhood and joins the incident chambers. Conversely, a path in the interior can avoid the codimension-two skeleton by PL general position in the open 4-manifold, so the full-dimensional connectivity is given by facet transitions.

## Exhaustion

At a point in the relative interior of an ambient triangle, the normal link of the ambient space is a circle. If that circle has \(k>2\) color changes, the frontier's normal link contains \(k\) points, and each side's normal link is a disjoint union of \(k/2\) closed intervals. A closed PL 3-manifold at a point of a triangle needs the normal 0-sphere there. Either PL 4-manifold side at a boundary point would need one interval. The failure occurs at \(t_3\) for ten masks. An occurrence \(i(abc)\) specifies cell \(i\) and the three local vertices. Reading around \(t_3\) gives

```text
0(012) → 0(023) → 1(023) → 2(023) → 3(012) → 3(034)
       → 2(124) → 3(124) → 2(013) → 1(012) → 0(012)
```

For the four remaining masks every mixed triangle has two crossings. In the ambient normal link \(S^2\) of \(e_0\), trace the interface edges. Each local edge occurrence \(i(ab)\) gives one triangular chamber whose vertices are the flags \(i(ab)+c\), where \(c\notin\{a,b\}\). A facet pairing transports a flag when that facet contains \(a,b,c\). Take the orbits of these flags under all such facet transitions, including those within either color. For each cross-color facet incident to the edge, insert the corresponding link arc between the two endpoint orbits. This retains loops and parallel arcs. There are two or three components, each a circle because all endpoint degrees are two. A frontier that is a closed PL 3-manifold would have the single normal circle at an interior point of \(e_0\).

For mask 1, the two circles have 1 and 5 arcs. Using lexicographically least flags as names for their orbits, they are the loop at `0(02)+1` and the cycle

```text
0(01)+2 → 0(01)+3 → 0(12)+0 → 0(12)+3 → 0(03)+1 → 0(01)+2
```

The two circles separate the ambient \(S^2\) into two selected disks and an exterior annulus. The selected chamber components contain 1 and 5 triangles and the exterior contains 30. Mask 14 interchanges the colors. For mask 3 the three interface cycles are

```text
0(02)+1 → 1(02)+4 → 0(02)+1
0(01)+2 → 1(01)+4 → 0(12)+0 → 1(03)+4 → 0(01)+2
1(04)+2 → 1(04)+3 → 1(14)+0 → 1(24)+0 → 1(14)+3 → 1(04)+1 → 1(04)+2
```

Here the first cycle uses two distinct parallel arcs. The selected chamber components contain 2, 4 and 10 triangles and the exterior contains 20. Each selected component has one boundary circle, so the regions are three selected disks and an exterior sphere with three open disks removed. Mask 12 interchanges the colors. The two sides in each pair have normal links different from a disk or sphere, so the individual side images fail to be PL 4-manifolds with boundary there. The arc list and chamber counts are emitted by the replay.

The last column states why a strict replacement is excluded. If a side has \(n\) pentachora and \(h\) boundary tetrahedra, then \(5n-h\) counts twice its internal pairs. A replacement with the very same boundary must have the same parity in its positive number of top cells. With \(n\leq3\), a strict saving can only replace three by one, reducing the total count from four to two. A one-cell candidate with \(h\) tetrahedra on its boundary would require exactly \((5-h)/2\) facet self-pairs. All four masks of that arity fail already on the literal seam. The argument applies to all oriented one-cell pairings because every compatible PL ball has an embedded PL 3-sphere as its boundary.

| Mask | Selected cells | Seam tetrahedra | Open interior components, selected / exterior | First local obstruction | Strict saving |
| ---: | --- | --- | --- | --- | --- |
| 1 | 0 | \(F_0\) | 1 / 1 | \(e_0\), two circles | Parity |
| 2 | 1 | \(F_0,F_3,F_5\) | 1 / 2 | \(t_3\), four crossings | Parity |
| 3 | 0, 1 | \(F_3,F_5\) | 1 / 1 | \(e_0\), three circles | Parity |
| 4 | 2 | \(F_3,F_5,F_6,F_7,F_8\) | 1 / 2 | \(t_3\), six crossings | Parity |
| 5 | 0, 2 | \(F_0,F_3,F_5,F_6,F_7,F_8\) | 2 / 2 | \(t_3\), eight crossings | Parity |
| 6 | 1, 2 | \(F_0,F_6,F_7,F_8\) | 1 / 2 | \(t_3\), six crossings | Parity |
| 7 | 0, 1, 2 | \(F_6,F_7,F_8\) | 1 / 1 | \(t_3\), four crossings | Seam obstructs one self-pair arity |
| 8 | 3 | \(F_6,F_7,F_8\) | 1 / 1 | \(t_3\), four crossings | Parity |
| 9 | 0, 3 | \(F_0,F_6,F_7,F_8\) | 2 / 1 | \(t_3\), six crossings | Parity |
| 10 | 1, 3 | \(F_0,F_3,F_5,F_6,F_7,F_8\) | 2 / 2 | \(t_3\), eight crossings | Parity |
| 11 | 0, 1, 3 | \(F_3,F_5,F_6,F_7,F_8\) | 2 / 1 | \(t_3\), six crossings | Seam obstructs zero self-pair arity |
| 12 | 2, 3 | \(F_3,F_5\) | 1 / 1 | \(e_0\), three circles | Parity |
| 13 | 0, 2, 3 | \(F_0,F_3,F_5\) | 2 / 1 | \(t_3\), four crossings | Seam obstructs one self-pair arity |
| 14 | 1, 2, 3 | \(F_0\) | 1 / 1 | \(e_0\), two circles | Seam obstructs two self-pair arity |

Each witness excludes a PL 3-sphere frontier, a bicollar, and a PL ball model for either embedded side. No row of the frozen topology test remains undecided. This closes the unrefined same-boundary move class. A cut-open or refined side changes the input to the incidence argument. Burke–Burton–Spreer §5 describes the singular links of their two-cell subcomplex, which uses cells 2 and 3. The computation above identifies the complementary pair of masks 3 and 12 at the shared ambient edge. Faber–Murphy's regular neighborhood of a two-sphere has the different seam \(S^2\times S^1\) in the auxiliary 832-cell model. The separate cut-open ball conjecture in the census paper lies outside this calculation. [Burke–Burton–Spreer §5](https://arxiv.org/pdf/2412.04768v2#page=16) · [Faber–Murphy §1](https://arxiv.org/html/2610.27283v1#S1)

To replay from the repository root with Regina installed for Python, run

```sh
python3 papers/investigations-3/03_census_spheres/numerics/e17_native_q.py
```

The recorded execution covered the fourteen masks and stopped on each at the first singular triangle or edge link. A one-cell search, boundary match and analytic witness would require a surviving native seam.
