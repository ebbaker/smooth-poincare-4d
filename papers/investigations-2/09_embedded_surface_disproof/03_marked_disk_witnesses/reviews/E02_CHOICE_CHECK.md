# MDW-E02 · Independent check of the marked map choices

2 December 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. Helper dispatch gpt-6.2-sol, ultra.
Independent serving telemetry unavailable. Input checkout
`63512a30ce677b86941a2eee5d5ac670618195cf`.
[Map-choice request](../research-progress/handoffs/REQUEST_MDW_E02_MAP_CHOICE_20261202.md) ·
[Signed trace calculation](../notes/E01_SEWING.md) ·
[Producer](../notes/E02_MAP.md) ·
[Mark-preserving move words](../numerics/E02_moves/paths.json)

## Fixed attachment and precise hypothesis

Let $P=S^3_0(J)$, $Q=S^3_0(K)$, and $T=-X_0(J)$. The
common primary exterior supplies the same physical solid torus
$V_m$ in $Q$, with the ordered framed core. On $P$, $V_J$
is the surgery solid torus. Orient its core by $\mu_J$.
Its positive meridian and zero parallel are $(-\lambda_J,\mu_J)$.
Both sewn maps give $(-\mu_m,-(3\mu_m+\lambda_m))$ on this
basis. This specifies the same framing and orientation of the
physical attachment. The relative comparison uses representatives
$\phi_0,\phi_1\colon P\to Q$ whose restrictions to the whole $V_J$
are the same fixed product-coordinate map to $V_m$, with
compatible collars. This is the normalization in the request.
Equality on peripheral homology alone supplies the boundary
slope and push-off classes. A choice of extension in the model
solid torus is part of using either recipe.

The four input-to-terminal words were replayed on the frozen
inputs with the lead checker, in the pinned SnapPy 3.1.1
environment. I obtained 62, 42, 37 and 41 successful marked
Pachner moves. These transports and the producer's signed
terminal maps fix the comparison data. The historical
`canonize()` recipe has its own executable regeneration. The
map-choice argument below uses only the relative normalization
and the fixed oriented trace and cap. [Move checker](../numerics/E02_moves/replay.py) ·
[Finite terminal receipt](../numerics/E02_producer/receipt.json)

## Relative trace extension

Put $h=\phi_1^{-1}\phi_0\colon P\to P$. It is smooth and orientation
preserving, also when $P$ is viewed with the boundary orientation
of $T$, and fixes $V_J$ pointwise. Turn $T$ upside down as in
MP §3. The relative handle decomposition has a two-handle
attached along the fixed framed surgery core in $P$, followed
by a four-handle. On $P\times I$ take $h\times\mathrm{id}$.
It extends over the two-handle by the identity because the
attaching solid torus has the same literal product coordinates
for both maps. Product collars give smooth gluing and preserve
the cocore of this relative handle, which is the original
trace handle core. The induced map $g$ on the outgoing cap
sphere is an orientation-preserving diffeomorphism of $S^3$.
It fixes the belt and its model neighborhood on the handle side.
[Manolescu–Piccirillo v3, Lemma 3.3](https://arxiv.org/pdf/2102.04391v3#page=8)

Use Cerf's smooth isotopy of $g$ to the identity. On a thin
radial collar $S^3\times[0,1]$ of the standard four-handle, with
parameter increasing inward, the cap extension is
$(x,t)\mapsto(g_{\rho(t)}(x),t)$, with $g_0=g$, $g_1=\mathrm{id}$,
and $\rho$ constant near both endpoints. It has a smooth inverse
on each level and extends as the identity inside the second
endpoint. The collar can be placed clear of the selected closed
coordinate ball $C$ and an open neighborhood of $C$ in the
cap. This gives an extension $H\colon T\to T$ of $h$ that is identity
near $C$. An independent cap argument uses any Cerf extension
and then Palais Theorem B and Corollary 1 on the open interior
of the cap. Apply them to the extension's image of a slightly
larger parametrized coordinate ball and to that same ball.
The resulting compactly supported adjustment fixes the cap
boundary and restores the coordinates on the larger ball.
[Cerf, Γ₄ = 0, first chapter](https://doi.org/10.1007/BFb0060396) ·
[Palais, Theorem B and Corollary 1, pp. 275–276](https://paperzz.com/doc/8888202/extending-diffeomorphisms) ·
[Gerig v3, Theorems 1.2–1.3](https://arxiv.org/pdf/1905.10938v3#page=1)

Since $\phi_1\circ(H|_P)=\phi_0$, the identity on the chosen seed disk
exterior and $H$ on the reversed trace induce an oriented
diffeomorphism of the two closed versions. Restricting to the
punctures gives a diffeomorphism that is the identity near the
actual $C$, in the same outward boundary chart including its
reflection convention. On either puncture, the original handle
core joined to the radial product annulus gives a smooth proper
disk with boundary the literal $J$. Transport under the
comparison yields a proper disk with the original outward
collar, since the whole collar near $C$ is fixed.

## What the check supplies

| Item | Conclusion |
| --- | --- |
| Actual recipe | The numerical recipe and the chosen move words have separate reproducible transports. Equality of the surgery maps as maps or mapping classes remains unclaimed. |
| Oriented closed object | The two normalized choices are orientation-preservingly diffeomorphic, by an identification that is the identity on the common seed disk exterior. |
| Fixed coordinate ball and chart | The comparison is the identity on a neighborhood of the actual ball, so it fixes the outward chart and its product collar. |
| Existence of a disk | It preserves the existence of a smooth proper disk for the same literal signed $J$ and collar. The trace construction also supplies such a disk in each realization directly. |
| Isotopy of the full core and annulus | Unproved. The comparison diffeomorphism fixes the handle core and the end collar. Its cap interpolation may turn the annulus into the trace of a moving $J$ in $S^3$, even though the end levels agree. |

An isotopy $g_s$ through diffeomorphisms fixing the parametrized
belt would allow this particular construction to carry the full
product annulus. Unrestricted Cerf isotopy supplies the cap
extension needed here. The marked witness uses existence of the
disk with a fixed outward chart and collar. It requires neither
equality of surgery mapping classes nor a disk isotopy class.
The relative comparison uses the common framed *neighborhood*
and the literal collar normalization. The underlying smooth
existence claim still uses the trace attachment and source disk
documented in E01. Ordinary nonsliceness of the signed $J$
remains the independent mathematical input.
