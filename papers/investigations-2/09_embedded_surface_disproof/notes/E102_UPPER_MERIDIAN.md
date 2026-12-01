# E102 · The actual upper-meridian extension

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
baseline `726be8d23549`. The bounded dispatch requested
`gpt-6.2-sol`/ultra. Actual model and effort telemetry is unavailable.
Work takes place in the oriented smooth regular three-sphere of the
signed #75 row-1 nested corner-13 B 128-crossing level. Use the printed
arrows throughout and put \(R=U_2\). The signed exterior identification
retains the inherited ordinary-precision qualification.
[Frozen test](../research-progress/handoffs/REQUEST_E100_SPLIT_RIM_20261201.md) ·
[Signed input](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)

**The actual \(R,U_1,\gamma_\ell,\gamma_u\) sublink is the split union
of opposite signed Hopf links.** There is a smooth disk on the actual
\(R\) clearing \(U_1,\gamma_\ell\) and meeting \(\gamma_u\) exactly
once negatively. The hit is on \((\gamma_u)_0\) when the disk is lifted
at the original \(R_0\). In the complement of the fixed other three
components \(R\) is isotopic to a small negative normal meridian of
\(\gamma_u\). The counts on \(U_0,m\), a prescribed upper intersection
point and the full seam placement remain open.

## Exact group of the actual quartet

Delete \(U_0,m\) at the projection level. Retain each raw crossing
when both its branches survive, keeping its slots and printed sign.
There are 22 crossings. Name the arc just after undercrossing \(j\)
by \(x_j\). At a crossing of sign \(e\), the rule used throughout
the postband chart is \(x_{\mathrm{out}}=x_{\mathrm{over}}^{-e}
x_{\mathrm{in}}x_{\mathrm{over}}^{e}\) for positive meridians and
the high whiskers.
[Signed Wirtinger convention and marking](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_global/README.md) ·
[All cycles and relators](../numerics/e102_upper_meridian.json)

Set \(A=x_{97}\), \(D=x_{140}\), \(B=x_{72}\), \(C=x_{61}\).
Their owners are \(U_1,\gamma_\ell,R,\gamma_u\), respectively.
At crossing 140 the relation is \(D=A^{-1}DA\).
Crossing 141 then gives \(x_{141}=D^{-1}AD=A\). Crossings 129 and
67 give
\[
 x_{129}=A x_{122}A^{-1},\qquad
 x_{67}=A^{-1}x_{129}A=x_{122}.
\]
Crossings 41 and 61 similarly give \(x_{41}=B x_{62}B^{-1}\)
and \(C=B^{-1}x_{41}B=x_{62}\). In the two rim relations at
71 and 72,
\[
 x_{71}=x_{122}x_{42}x_{122}^{-1},\qquad
 B=x_{67}^{-1}x_{71}x_{67}=x_{42}.
\]
Crossing 42 therefore gives \(B=CBC^{-1}\). Thus the four
chosen arc generators satisfy \([A,D]=[B,C]=1\).

Every other generator is expressible in the four by successive
Wirtinger substitutions. The following pairs give the relation
label and arc it defines, allowing backward substitution when
the outgoing arc is already known.

\[
\begin{gathered}
(61,41),(141,141),(41,62),(42,42),(62,68),(68,43),
(97,98),(127,127),(43,67),\\
(67,129),(72,71),(98,105),(103,103),(129,122),
(44,44),(106,106),(121,121),(122,104).
\end{gathered}
\]

For the reverse map, start with the four defined generators in
\(F=\langle A,D\mid[A,D]\rangle * \langle B,C\mid[B,C]\rangle\)
and evaluate the same substitutions. Reduce to alternating triples
(factor, first exponent, second exponent) and verify all 22 original
relators exactly. The receipt records these words and the check.
This gives inverse maps on the generating arcs and proves
\(\pi_1(X)=\mathbb Z^2*\mathbb Z^2\), where \(X\) is the compact
exterior of the quartet.
[Standard-library replay](../numerics/e102_upper_meridian.py)

## Splitting and the meridian isotopy

The fundamental classes of the four boundary tori generate
\(H_2(X;\mathbb Z)\) with the single sum relation by Mayer–Vietoris
for the exterior and the four solid tori in \(S^3\). Hence
\(H_2(X;\mathbb Z)\cong\mathbb Z^3\). A classifying space of
\(\mathbb Z^2*\mathbb Z^2\) is the wedge of two tori. Its
universal cover is a tree of Euclidean planes joined at lifts of
the wedge point, so it is contractible. The classifying space
has \(H_2\cong\mathbb Z^2\). If \(\pi_2(X)=0\), attaching cells
of dimension at least four kills the higher homotopy groups to
form a classifying space with the same \(H_2\), a contradiction.

Apply the sphere theorem to \(X\subset S^3\). Here \(X\) is
orientable and the containing \(S^3\) is simply connected,
as required by the original sphere theorem. The resulting
essential sphere may be taken smooth in the interior by smoothing
and using a boundary collar. The smooth three-dimensional
Schoenflies theorem makes each side a ball in \(S^3\). Each ball
contains a retained component, since an empty side would make
the sphere nullhomotopic in \(X\). The nonzero linkings
\(\operatorname{lk}(U_1,\gamma_\ell)=+1\) and
\(\operatorname{lk}(R,\gamma_u)=-1\) prevent a separation of
either pair, so the partition is forced.
[Papakyriakopoulos, PNAS 43 (1957), p. 170, Sphere Theorem](https://www.maths.ed.ac.uk/~v1ranick/papers/papa.pdf#page=2) ·
[Hatcher, Notes on Basic 3-Manifold Topology, `1.1, Theorem 1.1](https://pi.math.cornell.edu/~hatcher/3M/3M.pdf#page=2)

The two-component \(U_1,\gamma_\ell\) projection has only the
two positive crossings 140 and 141, with the lower saddle
alternately over and under. This is the positive Hopf diagram.
On deleting the lower pair, the following successive empty type-II
faces reduce the original \(R,\gamma_u\) projection to the
two negative crossings 71 and 122.

| Move | Face in raw dart slots |
| --- | --- |
| II | `41.1,61.0` |
| II | `43.1,62.0` |
| II | `42.0,72.1` |
| II | `44.1,121.0` |

In the endpoint the rim alternates over and under, with both
components free of self-crossings. This is the negative Hopf
diagram. Inverting these four pair isotopies gives a disk
in \(S^3\) for the actual \(R\), with one transverse negative
upper hit. To put the disk in the pair's splitting ball, first
make it transverse to the split sphere. An innermost circle
on the sphere bounds a cap with interior disjoint from the
disk. Replace the subdisk cut off from its rim by a slightly
pushed copy of this cap on the side of the remaining disk,
and smooth. The cap is disjoint from the link and the operation
reduces the number of intersections with the sphere. It cannot
discard the unique upper hit, since the resulting transverse
disk would then have signed intersection zero with the upper
curve, contradicting the linking number \(-1\). Repeating
puts the disk entirely in the rim-side ball and therefore
clear of \(U_1,\gamma_\ell\).

Center disk coordinates at the upper hit and shrink \(R\) to
a small circle about that point. The moving circles stay in
the complement of the other three actual cores. The smooth
isotopy extends relative to those cores and the endpoint is
straightened to a negative normal meridian in a transverse
coordinate ball. Conversely, the standard normal disk of that
meridian pulls back under the inverse isotopy. Thus the
four-component link is the meridian extension of the actual
three-component deletion with its three base cores fixed.

## Original high basing and the upper hit

Use the chart's \(a,b\) for the positive meridians of the
crossing-free reduced pair \(U_1,R\). The original \(R_0\)
and \((\gamma_u)_0\) high paths start on the outgoing arcs
just after raw undercrossings 2 and 39. These are independent
of the generator names used in the quartet proof. Counting the
ordered upper underpasses beneath \(U_1,R\) from the raw
upper anchor gives
\[
 b a a^{-1}b^{-1}b a b^{-1}a^{-1}a b a^{-1}b^{-1}b^{-1}.
\]
The total \(a\)-degree is zero and the cyclic word reduces
to \(b^{-1}\). For the original phase, use the full word:
the \(b\)-exponent total at accumulated \(a\)-level zero is
\(-1\), and the level-one total is zero. A passage of
\((\gamma_u)_0\) at level \(j\) meets \(R_j\), equivalent to
a passage of \((\gamma_u)_{-j}\) at \(R_0\). The only nonzero
coefficient is consequently \(-1\) on \((\gamma_u)_0\).
A disk clearing \(U_1\) lifts with boundary \(R_0\), and its
sole upper hit must occur at that index with that sign.
[Original lift convention](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_global/README.md) ·
[Replayed phase](../numerics/e102_upper_meridian.json)

The next full-diagram test still has to place the required four
hits on \(m\), the required two on \(U_0\), and audit the complete
marked collars and rail supports on the same disk.
