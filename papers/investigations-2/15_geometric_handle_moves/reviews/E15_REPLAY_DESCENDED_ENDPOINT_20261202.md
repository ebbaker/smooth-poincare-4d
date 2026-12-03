# SP4-GHM-E15 · Descent of a paired ambient-isotopy endpoint

3 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex
assistance. The bounded helper launch specified gpt-6.2-sol and ultra effort. The exact
serving variant, effort and tier are unavailable. Checkout
`fd274ac32958007de87788c1a8a3aaa609b6adc0`. Working input SHA-256 prefixes are
B06 `deec77fcbf56`, R03 `3a8356b65aaa`, E12 `5ee7318656e4`, E14
`fe8d71cff500` and SHC E24 `003088ddd3a8`. The replay concerns the specified
oriented smooth native level and its split even birth.
[B06 request](../research-progress/handoffs/B06_ENDPOINT_CONTEST_20261202.md) ·
[R03](../research-progress/REGISTER.md#r03--2-december-2026--cancel-the-original-pair-after-an-even-birth) ·
[E12](E12_NECK_EXCHANGE_20261202.md) · [E14](E14_PSEUDOISOTOPY_TRACE_20261202.md) ·
[SHC E24](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E24_LAST_REVIEW.md)

**Result.** There is a protected ambient-isotopy endpoint carrying
\((B,T)\) to \((C_3,A)\). Its residual signed intersections can be read on
the original \(Y\cong S^2\times S^2\) as \(C_3\cap d(T)\) for a descended,
homology-trivial diffeomorphism \(d\). A smooth ambient isotopy of
\(d(T)\) to \(T\) on closed \(Y\) suffices for an eligible endpoint with
the exact E24 signs \((+,+,-)\). The two ball marks can be kept in the
lift of that isotopy. The replay gives no such smooth isotopy and hence no
numerical upper bound for \(\rho\). Independently, E14's pseudo-isotopy
presentation has the reciprocal survivor \((C_3,T)\) on the original
level model.

## Carry the ordered old pair

Write \(M=Y\#(S^2\times S^2)\) and \(C=C_3\). All balls carry their
chosen product collars. Take the E12 oriented exchanges to identify
\((B,T)\) and \((C,A)\), respectively, with \((U,V)\) in both directions.
Use the fixed chart around the protected ball \(K\).

The AKMRS §2 theorem applies to \(B,C\) in the old \(Y\). They are oriented
homologous spheres. In the even hyperbolic form their common class is
ordinary because it pairs oddly with \([A]\). The individual complements
are simply connected because the punctured dual \(T\) or \(A\) kills the
corresponding normally generating meridian. The even summing ball is
disjoint from both spheres. The AKMRS isotopy can be supported away from
the protected ball and collar by the ball argument below, and extended to
an ambient path with endpoint \(f_0(B)=C\). Then \(f_0(T)\) and \(A\)
both meet the literal square-zero \(C\) once positively. Both represent
\([A]=[T]\) because \(f_0\) is ambiently isotopic to the identity.
In the complement of an enlarged protected ball they remain homologous
and are homotopic by simple connectivity and Hurewicz.
[AKMRS, §2](https://arxiv.org/pdf/1708.03208v1#page=2) ·
[SHC E24, exact last-pair target](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E24_LAST_REVIEW.md#exact-last-pair-target-and-alternatives)

Move the crossing of \(f_0(T)\) along \(C\) to the crossing of \(A\),
using an isotopy supported in a normal chart of \(C\) and preserving
\(C\) setwise. The two positive transverse disks can now be made equal
near the crossing by writing them as graphs over the same normal disk
and interpolating in a smaller chart. Compactness gives a thin
neighborhood of all of \(C\) on which their intersections agree.
Gabai's Theorem 1.2 in the open protected-ball exterior then gives a
smooth ambient isotopy taking the aligned sphere to \(A\) and fixing a
neighborhood of \(C\). One can use a compactly supported extension of
the sphere track there. Its composition with the alignment and the
first ambient path gives \(g(B,T)=(C,A)\), relative to \(K\), with the
oriented cores identified. Consequently \(g(V)\) misses both \(C\) and
\(A\). Framed germs can be matched as part of the following correction.
[Gabai, Theorem 1.2](https://web.math.princeton.edu/facultypapers/Gabai/Light.Bulb.pdf#page=1)

## Straighten the crossing and cap

Set \(l=s_C g s_B^{-1}\). It preserves the two oriented spheres \(U,V\)
individually. At their crossing choose product coordinates with the
two spheres as axes. Rescaling this germ to its derivative and joining
the two oriented diagonal blocks in \(\mathrm{GL}^+(2,\mathbb R)\) to
the identity straightens it near the crossing by an isotopy preserving
both axes. Realize the germ correction by the flow of its time-dependent
vector field with a local cutoff. The induced diffeomorphisms on the
remaining disks of \(U,V\) fix their boundary collars. Smale's Theorem B
gives disk isotopies to the identity there. Extend the core corrections
in thin tubular neighborhoods away from the common crossing, keeping
the common chart fixed. Once the cores are fixed pointwise, rescaling
the normal variables straightens each remaining germ to its normal
linear map over the identity. The oriented normal gauge is identity
on a crossing disk and is null-homotopic relative to a smaller such disk
by \(\pi_2(\mathrm{GL}^+(2,\mathbb R))=0\). Extending the germ
isotopies by cutoff yields \(l'=a_1l\) for an ambient path \(a_t\) with
\(a_0=\mathrm{id}\), with \(l'\) the identity in a neighborhood of
\(U\cup V\). The constructions are compatible on the overlapping
crossing chart. [Smale, *Diffeomorphisms of the 2-sphere*, Theorem B](https://www.jstor.org/stable/2033664)

The supports of these corrections can be taken in a neighborhood of
\(U\cup V\) disjoint from \(T,l(T),C\) and the protected collar. In
particular \(l'(T)=l(T)\), with equality as parametrized cores.
The corrected endpoint \(g'=s_C^{-1}l's_B\) is eligible, since its
postcomposition from \(g\) is the path \(s_C^{-1}a_t s_C\). It agrees
with the exchange product \(h=s_C^{-1}s_B\) on a neighborhood of
\(B\cup T\), so it realizes the corresponding compatible plumbing
germs. A literal prescribed tube on \(C\) can be compared on a smaller
neighborhood disjoint from \(U,g'(V)\): the oriented core parameter
can be isotoped and the oriented normal framing on the sphere is
unique up to homotopy. In this supported straightening
\(g'(V)=g(V)\), even though \(g'\) is the map used to descend. A
straightening with unrestricted support gives the formula below for its
corrected endpoint's count.

Choose a smaller standard regular neighborhood \(N\) of \(U\cup V\)
in the birth summand on whose collar \(l'\) is identity. In the factor
coordinates take \(N\) to be the complement of a rounded product of
two large disks avoiding the two factor basepoints. This complementary
product is a standard ball containing the original coordinate
summing ball. Its exterior of the summing ball is a product collar.
Indeed the parametrized inner ball can be shrunk in its own chart,
made round in a chart in the product ball, and moved to a concentric
position by isotopy extension in the interior. Attach the intervening
collar to the old ball exterior and cap the inner boundary by a
coordinate ball \(J\). Identify the capped level with \(Y\) by a
collar reparametrization, literally on neighborhoods of the old
spheres and \(K\). One may absorb the extra collar in an outer
collar of the old summing ball if \(J\) is to be identified with that
marked coordinate ball. Keeping the identification literal on the
whole old summand instead gives a smaller cap inside that chart.
For the lift the marked ball is the actual reinserted cap, with a
collar on which \(l'\) was already the identity.

The restriction of \(l'\) to the exterior of \(N\) extends by the
identity on \(J\) to \(d\). Its homology action is trivial because
\(g_*\) is trivial and the two swaps act by the same exchange of
hyperbolic bases. The inclusion of the capped exterior's
\(H_2\) as the old summand follows by Mayer–Vietoris along \(S^3\), so
\(d_*\) is the identity on \(H_2(Y;\mathbb Z)\). Orientation and
the homology of \(S^2\times S^2\) give the other degrees.

Applying \(s_C\) gives the point correspondence

\[
 (U,g'(V))\ \,\longmapsto\,\ (C,l'(T))
 \qquad\text{since }s_C(U)=C\text{ and }s_B(V)=T.
\]

Since \(T,l'(T),C\) miss \(N\), capping identifies the second
intersection with \(C\cap d(T)\) by an oriented diffeomorphism on the
exterior. This proves the signed count equality for transverse
representatives. By the support choice it also reads the count of the
original \(g(V)\). The map on the exterior is what identifies the
actual points. Changing the cap coordinates with this identification
fixed leaves the signed count intact. If a transverse representative
is needed, a small perturbation of \(g'(V)\) away from \(A,C,K\)
preserves its framed upper placement as an isotopy endpoint.

## Correct an isotopic descended image

Suppose that on closed \(Y\) the sphere \(d(T)\) is ambiently isotopic
to \(T\). Both endpoint spheres miss \(K,J\) and smaller collars
there. The compact projected track of a smooth sphere isotopy has
empty interior by dimension. The complement of the two endpoint
spheres is path connected by general position. In this complement
shrink the two slightly enlarged marked coordinate balls, move
them to disjoint small balls outside the track along paths with
separated moving balls, and extend by an ambient isotopy. The final
ball-moving diffeomorphism fixes the endpoint spheres pointwise.
Pull the sphere isotopy back by it. The resulting compact track
misses the two original enlarged balls. Isotopy extension now gives
an ambient path \(b_t\) fixed on the required ball collars from
\(d(T)\) to \(T\). This is also the single-ball localization used
for the first AKMRS isotopy above. [R03 ball localization](../manuscript/stable_transfer.tex)

Lift \(b_t\) from the cap exterior by identity on \(N\) to
\(\widetilde b_t\) on \(M\). The ambient path
\(s_C^{-1}\widetilde b_t s_C\) is fixed near \(C\cup A\) and \(K\).
Its endpoint postcomposed with \(g'\) carries the upper sphere
\(V\) precisely to \(s_C^{-1}(T)\) as an oriented core. The change
keeps the framed germ on \(C\) and the transported tube on \(V\)
can be identified with the corresponding oriented framing on its
image using the same sphere and normal-gauge adjustments. The
result is eligible and its signed count is exactly the E24 count
\((+,+,-)\). The isotopy on \(Y\) need not preserve \(C\)
because its conjugate on \(M\) fixes \(C\) by fixing \(U\).
[SHC E24, framing and exact signs](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E24_LAST_REVIEW.md#upper-geometry-and-actual-framing)

In particular \(\rho>3\) would imply that every \(d\) obtained
by the supported descent above moves the specified \(T\) out of
its closed smooth ambient isotopy class. Each such \(d\) is an
orientation-preserving diffeomorphism of the original \(S^2\times
S^2\) acting trivially on homology. The proof needs isotopy of one
sphere image. The duals \(B\) of \(T\) and \(d(B)\) of \(d(T)\)
are available separately, whereas a common geometric dual or a
different proof of the sphere isotopy is still needed for this route.
Failure of the sphere test for one descended \(d\) gives no lower
bound on \(\rho\) over the eligible endpoints.

## Reciprocal model of the pseudo-isotopy survivor

Take the E14 presentation with upper pair \((C,D)\) where
\(D=h(V)=s_C^{-1}(T)\), and lower reference pair \((A,U)\).
In the single coordinate change \(s_C\), the cancelled lower
and upper are respectively \(V,U\) and the survivor lower and
upper are respectively \(C,T\). The cancelling pair in these
coordinates is the split-factor pair of the standard product birth.
Its surgery and cancellation can be taken in the birth summand with
the gluing collar fixed. For the four-level check, framed surgery on
the factor \(V\) changes the product to the rounded
\(\partial(D^2\times D^3)\), with \(U\) the single transverse
attachment of the inverse handle. Removing the disjoint summing cap
and using the product cancellation puts the standard ball back in
the same chart. The two surviving framed germs lie in the untouched
old part, with every crossing and sign transported by \(s_C\).
Thus the reduced level has lower belt \(C\) and upper attachment
\(T\), so its lower and upper surgeries are those on \(C\) and
\(T\), respectively. The end identifications are the ones induced by
the E14 slab comparison and by transport of both cancellation charts
under \(s_C\), including the inverse. This is a model of the same
collared trace with three points. A smooth path of same-height
ambient diffeomorphisms remains the missing datum for the
unconditional R03 bound.
[E14, gluing and cancellation](E14_PSEUDOISOTOPY_TRACE_20261202.md#gluing-through-both-upper-handles-and-the-old-outgoing-boundary) ·
[Product birth and support](../manuscript/stable_transfer.tex) ·
[Milnor, §5, Theorem 5.4](https://www.math.auckland.ac.nz/~hekmati/Books/Milnor2.pdf)
