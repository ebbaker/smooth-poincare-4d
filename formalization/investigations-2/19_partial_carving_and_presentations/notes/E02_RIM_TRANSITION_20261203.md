# 19-E02 R07 · Transition tests at the first split rim

3 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Fixed E comparison from formal 03 R13 and owner 19 R06
at `8d67e66849945eb23583deec471f8a60f05f5563`, including the dated B47 freeze.
The selected lead is GPT-6.2 Astra/ultra, with bounded Sol 6.2/ultra E readers.
Actual serving variant and realized effort are unavailable.
[R06 source inventory and formulas](../research-progress/handoffs/RETURN_19_E02_SPLIT_RIM_20261203.md) · [Formal R13 continuation](../../continuation-notes/03_AFTER_SUPPORTED_RAY_AND_DETECTED_MERIDIAN_20261203.md)

## Source gate

Carve slot one of the first ordered split positive \(0,0\)-framed Hopf pair and
keep slot two. CRV B03 and the partial-carving manuscript give one surviving
zero-framed attachment and allow a choice of a split three-ball. E01 fixes the
enlarged attaching **solid tori**, the inverse cocore carve and its rounding.
E05 states the underlying one-survivor type. E10 charts the disk fibers of
the upper inverse surgery, including the rounded seam and actual tube boundary.
Gabai's Operation 12.5 contains both Hopf components in one ball and deletes
the pair. His Theorem 13.13 uses a stabilized diffeomorphism to transport the
cocores. These constructions supply different local data from the two enlargements,
collars and common \(S^2\) transition for the first split three-ball.
[CRV B03](../../../../papers/investigations-2/08_last_circle_proof/03_smooth_handle_cancellation/03_carving_presentations/notes/B03_PARTIAL_EXTERIOR.md) · [CRV manuscript](../../../../papers/investigations-2/08_last_circle_proof/03_smooth_handle_cancellation/03_carving_presentations/manuscript/partial_carves_and_smooth_recognition.tex) · [E01](../../../../papers/investigations-2/08_last_circle_proof/03_smooth_handle_cancellation/03_carving_presentations/notes/E01_LOCAL.md) · [E05](../../../../papers/investigations-2/08_last_circle_proof/03_smooth_handle_cancellation/03_carving_presentations/notes/E05_OWNER.md) · [E10](../../../../papers/investigations-2/08_last_circle_proof/03_smooth_handle_cancellation/03_carving_presentations/notes/E10_NATIVE_PAIR.md) · [Gabai, Operation 12.5 and §13](https://arxiv.org/html/2212.02004v2#S13)

E54 chooses and follows a disjoint split patch through the equatorial identity
double. Its enlarged products and corner rounding are for the equatorial
handle charts. Its coordinate ball adjustment carries the end collar, and its
cap uses the actual outgoing \(S^1\times S^2\) map. The subsequent B43 rails,
B46 meridian return, and B47 figure-eight cylinder specify framed attaching
knot data. Comparing these dated sources and the new files since
`28f3f69e6ee6` found no independently prescribed enlarged boundary-sum charts on
both the puncture and \(S^2\times D^2\) sides, and no common rim atlas with
unchanged overlap for the frozen first split ball. This is a source inventory
result. The missing data are the two placements, their extending collars,
and the prescribed rounding across the \(S^2\) in those same placements.
[E54](../../../../papers/master-2/research-progress/handoffs/RETURN_M2C_E54_EQUATORIAL_DOUBLE_20261203.md#the-upper-end-ball-reverse-handles-and-carried-boundary) · [B43](../../../../papers/master-2/notes/M2C_MATERIAL_SPLIT_COMPONENT_20261203.md) · [E81](../../../../papers/master-2/research-progress/handoffs/RETURN_M2C_E81_DETECTED_MERIDIAN_20261203.md) · [B47 freeze](../../../../papers/master-2/research-progress/handoffs/REQUEST_M2C_E82_E84_FIGURE_EIGHT_BAND_20261203.md)

## What the chosen comparison reads

In the normalized R05/R06 model let \(Q=\{(h,t):t\ge0,\ |h|^2+t^2\ge1\}\),
\(H_+=\{(h,s):s\ge0\}\), and let \(F:Q\to H_+\), \(G:H_+\to Q\) be the
supported flattening and restoration with \(1<L<4/3\). Use the literal inward
mark \(p=(h,s)\) and put \(v=G(p)\). On the puncture side the physical
write is \(w=4v/|v|^2\) and the read is \(F(4w/|w|^2)\). On the surviving
summand side the write is \(w=4v\) and the read is \(F(w/4)\). Both
round trips hold on their stated domains. At \(p=(\xi,0)\), \(|\xi|\le1\),
both writes give the same \(4u(\xi)\), including the rim. The unrounded
coordinates retain the forward three-velocity and inverse two-velocity
obstructions at every unit \(\xi\). The model fixes the complementary pieces
off the support and agrees with the original chart maps on the part of their
overlap with normalized radius at least \(L\).
[Both physical reads, writes and support identities](../../../SmoothPoincare/MasterTwo/CarveRayPhysical.lean)

The marked interior sphere comes from the original radius-two sphere in the
puncture coordinates. Its map is \(2\theta\mapsto C(2\theta)\), with collar
\((2+\sigma)\theta\mapsto C((2+\sigma)\theta)\). In the puncture foot the
entire sphere has normalized radius at least \(4/3>L\), and an open
neighborhood is outside the support. The cap belongs to the later whole
exterior comparison. Given the oriented diffeomorphism \(f:E\to E_0\) and
original cap gluing \(j\), use \((f|_{\partial E})\circ j\). For zero survivors
the enlarged balls and collars must be matched first, before the auxiliary
summand is attached.
[R05 sphere and cap geometry](E02_ONE_SURVIVOR_EXCHANGE_20261203.md) · [Checked sphere and its neighborhood](../../../SmoothPoincare/MasterTwo/CarveRayPhysical.lean)

## Local necessary tests

Let \(p_0=(\xi,0)\) with \(|\xi|=1\). For a proposed pair of coordinates
test the *same* pointwise germ. For the forward comparison this means
\(F(q)=b(T(a(q)))\) on a relative neighborhood of \(p_0\) in \(Q\), with
\(a\) the raw-to-source coordinate, \(T\) the proposed transition, and \(b\)
the target-to-raw coordinate. The two image conditions require that
\(a(q)\) and \(T(a(q))\) land eventually in the respective derivative domains.
If all three arrows are differentiable there, the relative chain rule gives
a derivative of the raw height of \(F\) at \(p_0\), which contradicts R06.
The same test applies on \(H_+\) to \(G\) using the inverse transition,
in the opposite coordinate order. The derivative domains may be arbitrary
subsets of real normed spaces. They need not contain an ambient open ball, and
the equalities and image memberships need only hold on the corresponding
relative germs. A proposed \(C^1\) equivalence with both coordinate pairs
regular in the raw charts through the rim therefore fails on this fixed ray
comparison. A different smoothing can change the comparison from its rim
atlas to raw coordinates. The result is a control for a proposed atlas
supplied with its actual transition formulas.
[Forward and inverse germ theorems](../../../SmoothPoincare/MasterTwo/CarveRimTransition.lean)

The same probes quantify the precision of a trial linear height derivative
in the unrounded normalization. The forward wall, ray and disk velocities are
\((\xi,0),(\xi,1),(0,1)\), with output height velocities \(0,1,0\).
The ray vector is the sum of the other two, so a uniform absolute error
\(\varepsilon\) must satisfy \(3\varepsilon\ge1\). The inverse uses the
opposite flat-wall velocities \((\xi,0),(-\xi,0)\) with height velocities
\(0,1\), forcing \(2\varepsilon\ge1\). The bounds are attained on these
finite lists by \(D_F(u,t)=(\langle\xi,u\rangle+t)/3\) and
\(D_G(u,t)=-\langle\xi,u\rangle/2\). These numerical tolerances concern the
stated directional first-order readings in these units. They give no
sufficiency criterion for extending a chart, and the original atlas
comparison awaits a supplier.
[Lean bounds](../../../SmoothPoincare/MasterTwo/CarveRimTransition.lean) · [Sharpness controls](../../numerics/M2FC_RIM_TRANSITION_PUBLIC_20261203.lean)

## Verification

In the pinned Lean v4.35.0-rc3 package, the module target built all 3,284 jobs.
A direct-module replay of the audit checked the four public types and axiom
lists and both attainment examples with warnings treated as errors. All four
declarations use only `propext`, `Classical.choice` and `Quot.sound`.
Formal 03 exposed the module through `import SmoothPoincare` and replayed
the four declarations and both sharpness examples at that public entry point.
[Package pins](../../../lake-manifest.json) · [Public audit](../../numerics/M2FC_RIM_TRANSITION_PUBLIC_20261203.lean)
