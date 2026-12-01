# Disk intersections detected by the marked rim longitude

1 December 2026, for Edward B. Baker III with OpenAI Codex. Selected ESD lead and effort retained, precise serving telemetry unavailable. Input checkout 726be8d23549. Use the oriented regular three-sphere, the printed arrows on the positive #75 row-1 nested corner-13 B level, and the specified smooth surgery gluing. Its signed exterior identification retains the original ordinary-precision qualification. The calculations below use integral dart, word and permutation data. [Original signed data](../research-progress/handoffs/RETURN_SSR_E03_DRILLED_Y_20261201.md) · [Pre-test predictions](../research-progress/REGISTER.md)

Write \(R=U_2\), \(G=\gamma_u\) and \(L=\gamma_\ell\). Let \(D'\) be a smoothly embedded disk spanning \(R\), oriented by \(R\), disjoint from \(U_1\cup L\) and transverse to \(U_0,m,G\). Denote its geometric intersections with the latter three curves by \(u,t,h\). Its interior may use any support.

* Always \(u\ge2,\ t\ge4,\ h\ge1\). The first two counts are even and the last odd.
* If \(h=1\), \(D'\) meets \(U_0\) on at least two distinct residues of the five-fold \(U_1\) cover, with \(u\ge4\), for any \(t\). Thus \(u+t+h\ge9\). At \(u=2\) the minimum of \(h\) is exactly three, attained by the right disk.
* For \(t=4,\ h=1\), sheet 4 of \(U_0\) is compulsory. If also \(u=4\), the disk meets \(U_{0,0}\) and \(U_{0,4}\) twice apiece in opposite signs. The trefoil hits have multiplicities \(1,2,1\) on \(-1,0,1\); the negative upper hit lies on sheet zero.

In particular the requested connected eight-boundary planar surface with its given peripheral slopes cannot exist in the full exterior. Capping disjoint meridional sections and attaching the radial rim annulus would give the excluded disk. This holds before imposing the old site positions, either rail, or a relative movie. A disk with nine spectator punctures trims to a connected surface with ten boundary circles and Euler characteristic \(-8\).

## Lifting and meridional filling

Drill the six component tubes. Take the unbranched cyclic cover \(X_5\) classified by the positive \(U_1\) meridian mapping to \(1\bmod5\) and the other meridians to zero. Use the high paths just after raw undercrossings 52, 17, 2, 123 and 39 to mark \(U_0,U_1,R,m,G\). The lower curve links \(U_1\) once and has one preimage of covering degree five. Its tube stays drilled. The rim, old dot, trefoil and upper saddle each have five preimages.

First take the cover with only \(U_1\) drilled. The disk lifts with boundary \(R_0\). Trim that lift at its transverse spectator punctures and at its rim. The outer boundary is the lifted preferred longitude \(\lambda_0\), because the spanning disk induces the zero-linking framing. Filling all spectator tubes the disk meets caps each new boundary circle by its original transverse section, giving a disk for \(\lambda_0\). Additional spectator fillings preserve this implication. Hence any representation of the partially filled group must send \(\lambda_0\) to identity if \(D'\) exists with the proposed support.

The signed intersection sum is zero on every \(U_0\) lift, and equals \(-1\) on \(G_0\) with zero on every other upper lift. For \(U_0\) the raw underpasses beneath \(U_1,R\) give \(b,a,a^{-1},b^{-1}\). For \(G\) the sole nonzero signed \(b\)-coefficient lies at level zero. Thus two old-dot hits form an opposite pair on one lift, and a single upper hit is negative on \(G_0\). The reduced trefoil word has four \(b^{\pm1}\) letters. At equality the geometric trefoil distribution is fixed, including its opposed pair on \(m_0\). E99 relates these word readings to an arbitrary disk clearing \(U_1\). [Marked word and basis argument](E99_DIRECT_DISK.md) · [Independent phase reconstruction](../reviews/E99_DIRECT_DISK_REPLAY.md)

## Certificates and group convention

Name an arc by its initial undercrossing. At a signed crossing \(\epsilon\) with over-meridian \(y\), incoming meridian \(x\) and outgoing meridian \(z\), read \(y^{-\epsilon}xy^\epsilon z^{-1}\). A positive meridian arc of \(U_1\) advances the sheet by one. For a negative letter move to the previous sheet before taking the inverse edge. The spectator lift index equals the pre-sheet of its positive meridian edge minus the running \(U_1\) underpass level on that arc. Collapse the four sheet-connecting edges of the marked \(U_1\) generator to a tree. Filling a tube kills its meridian and conjugates.

Each witness assigns to each generator edge an affine permutation \(x\mapsto(-1)^b x+d\) of \(\mathbb F_3\), encoded by \(3b+d\). Use ordinary function composition. There are 640 directed positive generator edges and 640 signed lifted crossing relations. The rim has no self-crossings, so its preferred longitude is the ordered product of the thirteen signed over-meridians read from its original high base. Each action maps every relation, tree edge and filled meridian to identity. On the same longitude the following translations survive.

| Filled old-dot sheets | Filled trefoil sheets | Filled upper sheets | Translations for \(k=0,1,2,3,4\) |
| --- | --- | --- | --- |
| One \(k\) | \(4,0,1\) | \(0\) | \(1,2,1,2,2\) |
| One \(k\) | All five | \(0\) | \(2,1,2,1,1\) |

The second row allows arbitrary trefoil intersections. If there is just one upper hit, the disk must reach at least two old-dot residues. Each reached residue costs at least two points since its signed sum is zero. The first row tests the original desired distribution with only its allowed fillings. The wrong-middle control omits \(m_0\) from the fillings and likewise detects the longitude. The older seven-fold test deleted the old dot and lower curve altogether. [Physical and control witnesses](../numerics/e104_fivefold.json) · [Enlarged fillings](../numerics/e109_enlarged_fills.json)

For \(t=4,h=1\), fill the permitted trefoil and upper tubes and any two candidate old-dot tubes. Nonidentity images for the pairs \(01,02,03,12,13,14,23,24,34\) exclude each of them. Filling \(U_0\) tubes \(0,1,2,3\) yields another nonidentity image, so all such disks must reach residue 4. The pair \(04\) is the only option at four old-dot hits. The bounded search on \(04\) returned no detector. [Two-sheet witnesses](../numerics/e109_enlarged_fills.json) · [Last witness forcing residue four](../numerics/e112_seven_hits.json)

## A smaller exterior and the total count

In the base fill the trefoil and upper tubes. Retain \(R,U_0,U_1,L\). There are fifteen crossings after deletion. The following outgoing meridian images use the same digit convention.

| Curve | Outgoing arcs | Digits in that order |
| --- | --- | --- |
| \(U_0\) | \(33,7,27,29,35,139\) | \(3,3,3,4,3,4\) |
| \(U_1\) | \(6,36,137,141,19\) | \(5,4,4,3,3\) |
| \(R\) | \(4,38\) | \(1,2\) |
| \(L\) | \(140,138\) | \(5,3\) |

The fifteen Wirtinger relations hold. From the original base after 2 the rim reads \(x_{139}x_{35}^{-1}\). Composing the reflections \(x\mapsto-x+1\) and \(x\mapsto-x\) gives \(x\mapsto x+1\). A spanning disk missing \(U_0,U_1,L\) would kill this longitude for any numbers of trefoil and upper hits. Thus \(u>0\), and signed linking zero gives \(u\ge2\). Since \(t\ge4\), the case \(u=2\) needs \(h\ge3\), while \(u\ge4\) already gives total at least nine. At nine the only possible count triples are \((2,4,3)\) and \((4,4,1)\). [Base witness](../numerics/e113_old_dot.json) · [Independent reduced proof](../reviews/E113_OLD_DOT_REPLAY.md)

For a second check on the seven-hit case \(u=0,t=4,h=3\), the three upper hits consist of one net negative on zero and an opposed pair on residue \(j\), possibly zero. Filling just \(G_0,G_j\) and \(m_{4,0,1}\), retaining all old dots, gives translations \(1,1,2,1,2\) for \(j=0,\ldots,4\). [Five additional actions](../numerics/e112_seven_hits.json) · [Independent signed-dart replay](../reviews/E107_FIVEFOLD_REPLAY.md) · [Topological audit](../reviews/E108_FIVEFOLD_TOPOLOGY.md)

The search used elementary Tietze eliminations in the lifted presentation and solved the translation equations for sampled order-two linear characters over \(\mathbb F_3\). The solutions were expanded back to the original edges. Verification needs only the raw chart and finite permutations. [Producer check](../numerics/e104_lift_fill.py) · [Independent reconstruction](../numerics/e107_fivefold.py) · [Physical station, two rails, seams and named sites](../numerics/e101_station/receipt.json)

## Attainment and the ten-fold refinement

The original right disk has eleven geometric intersections and can be pulled back from the split-rim side through the meridional lower station with support disjoint from the disk. A different full diagram obtained by one type-II move and one overpass realizes \((u,t,h)=(2,4,3)\). Both original \(U_0\) hits of this nine-hit specimen lie on its lower rail. A thin tube disk isotopy places them at the old \(4^+,1^-\) on the original chart; both original rail curves clear the endpoint, while points of intersection with the fixed band interior persist. Thus nine is the exact total even at these two specified old-dot sites with endpoint rail clearance. [Split-rim pullback](E101_STATION_DISK.md) · [Nine-hit disk](E116_FULL_DISK.md) · [Positioned disk](E120_POSITIONED_DISK.md) · [Independent full disk replay](../reviews/E117_FULL_REPLAY.md)

A different full disk attains \(h=1,\ u=4,\ t=8\) with its unique negative upper hit at the original site 7. The graph forces all eight in its own height family. The unrestricted trefoil minimum for \(u=4,h=1\) lies in \(\{4,6,8\}\). At \(t=4\) its old-dot residues project modulo five to \(\{0,4\}\). The four possible lifts of this pair modulo ten are \(\{0,4\},\{0,9\},\{5,4\},\{5,9\}\). The ten-fold analogues of the affine certificates kill \(m_{9,0,1},G_0\) and each hypothesized old-dot pair in turn. For \(\{0,4\},\{4,5\},\{5,9\}\) the translations are \(2,2,1\). This leaves only \(\{0,9\}\) at equality. The eight-hit specimen has actual integral old-dot labels \(0,-1\). [Composed disk](E118_COMPOSED_DETOURS.md) · [Ten-fold witnesses](../numerics/e122_tenfold.json) · [Independent reconstruction](../reviews/E122_TENFOLD_REPLAY.md)
