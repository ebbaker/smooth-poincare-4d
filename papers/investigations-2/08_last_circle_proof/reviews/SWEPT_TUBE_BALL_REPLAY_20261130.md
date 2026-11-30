# Independent replay of the swept tube ball

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E task `LCP-ball-tube-replay` specifies GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable to the reviewer. Checkout `3d3099cedac4`. Frozen request SHA-256 prefix `5d6cbf44f3bf`, with the lead’s same-ball integer-radius refinement supplied during replay. E04 `fd67bfd41423`, E05 `96000857678e`, E09 `12ea210d9e3d` and the trial estimate `e6edd1af3b87` are shared inputs. The topology and the signed evaluations below were reconstructed for this packet. [Frozen request](../research-progress/handoffs/REQUEST_INDEPENDENT_BALL_INTAKE_20261130.md) · [E04 disk](../notes/E04_FRAMED_DISK_20261129.md) · [E05 sign](E05_ORBIT_ACTION_20261129.md) · [E09 clock](E09_ACTION_REPLAY_20261129.md) · [Trial estimate, equation (1)](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md)

**Assessment.** Each original prepared one-twisted-circle input with the stipulated exact tube and positive ambient period admits the specified cap-free smooth four-ball. The degree-one equatorial sweep interrupts every old equatorial orbit. The same boundary has a positive polar trial characteristic and a disjoint invariant torus with strictly negative mean. The trial estimate fails both its positive normal-Hessian condition at the pole and its positive complementary bound. The torus supplies an actual invariant-measure obstruction even with arbitrary exact gauge corrections on the sphere.

## Original disk and smooth inside

Take a smooth closed oriented homotopy four-sphere with its prepared Riemannian self-dual pole form \(\Omega=d\alpha\) on the original puncture. Its only zero set is the transverse twisted circle \(Z\). Work inside the cap-free marked core, with the pole, residue and cap germ fixed. The exact model on the oriented normal double cover uses \(t\bmod 2\ell\), orientation \(dt\wedge dx\wedge dy\wedge dz\), and deck map \((t,x,y,z)\mapsto(t+\ell,x,-y,-z)\). Put \(N^2=x^2+y^2+z^2\), \(f=N^2/2-3z^2/2\), \(h=z(x^2+y^2)\) and \(\phi=\arg(x+iy)\). The form is \(dt\wedge df+d\phi\wedge dh\). The given preparation supplies the exact model. Taubes's §1(c) distinguishes the leading-order normal form from a preparation with an exact model. [Taubes, equation (1.1) and §1(c), pp. 222, 230–232](https://arxiv.org/pdf/math/9901142#page=2) · [Prepared twisted model](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md)

Let \(A\) be \(2\pi\) times a smooth step on \([0,\ell]\) with all positive-order derivatives zero at both endpoints. Set \(n(t)=(\cos A(t),\sin A(t),0)\) there and extend by \(n(t+\ell)=(n_1(t),-n_2(t),-n_3(t))\). Matching jets make this a smooth section. The prescribed collar is \([t,r n(t)]\), with \(r\ge0\) small. E04 gives an embedded spanning disk with exactly this collar in the cap-free interior. Its construction uses simple connectivity to isotope the parametrized boundary circle to a planar one, with the equal-time double-point domain of dimension three against a codimension-four diagonal. A homotopy of the inward directions in the unit normal two-sphere then matches the collar by compactly supported isotopy extension. The disk can be chosen before the final radius. [E04 collar construction](../notes/E04_FRAMED_DISK_20261129.md#a-disk-with-the-exact-collar-germ) · [Hirsch, ch. 3 §2, Theorem 2.7 and ch. 8 §1, Theorems 1.3 and 1.5](https://virtualmath1.stanford.edu/~ralph/math215b/Hirsch.pdf)

Fix a compact subcollar within the prescribed germ. The remaining compact part of the embedded disk misses \(Z\), so the tube of sufficiently small radius misses it. The disk and this tube have positive clearance from the fixed cap and its collar. Write \(a=P/\ell\), where \(P=\int_Z\alpha>0\) is the ambient period. Choose the first positive integer \(n\) for which

\[
R=\frac{12\ell}{13\pi n},\qquad R^2\le a/2,
\]

and the radius lies in the exact tube and the chosen radial collar, with the stated clearances. All sufficiently large integers qualify. The truncated disk \(D_R\) now meets \(N=R\) transversely exactly along \(C_R=[t,Rn(t)]\). A relative tubular thickening of \(D_R\) in the closed exterior of \(N<R\) attaches one embedded \(D^2\times D^2\) along a normal disk bundle of \(C_R\) in \(N=R\). The attachment uses the framing induced by a trivialization of the normal bundle over the truncated disk. Near its boundary the vertical two-plane in \(T(N=R)\) projects isomorphically to the disk normal quotient by the collar transversality. Product normal coordinates there give the relative thickening with boundary in \(N=R\). Its radius and the subsequent corner rounding can be chosen so that the entire changed footprint on \(N=R\) lies in \(|z|<R/8\). Compactness and the clearance keep the complete thickening and rounding in the original cap-free interior.

The monodromy of the three-ball tube is a rotation, so the oriented bundle is trivial and the tube is a zero-handle with one one-handle. A fiber two-sphere is a belt sphere. The graph \(C_R\) crosses it transversely exactly once, which gives geometric one–two cancellation for the attachment. The framing can also be checked directly for this section. Represent its disk-induced boundary frame in the vertical plane and orthonormalize it. Together with \(n(t)\), it gives an equivariant orthonormal frame trivializing the three-ball bundle and straightening an attaching fiber disk to a fixed spherical cap. A product relative neighborhood can be chosen with this boundary parametrization using this frame. In the rounded product model \(D^3=D^1\times D^2\) the cap is the positive end face and the union is the product of an annulus capped along that end with a two-disk. Rounding gives \(D^4\). This uses an extending disk frame with no independently prescribed frame to satisfy. The embedded smooth domain \(V\) contains \(Z\) in its interior and has outward oriented boundary \(H\cong S^3\).

## Clock, primitive, and the polar trial loop

On the unchanged tube rim use the product boundary volume \(\nu=-R\,dt\wedge d\phi\wedge dz\), which is smooth at the poles in Cartesian charts. Extend this clock as a smooth positive volume form over \(H\). The restriction of \(\Omega\) is \(-3z\,dt\wedge dz+(R^2-3z^2)d\phi\wedge dz\). Thus the positive physical characteristic defined by \(\iota_K\nu=\Omega|_{TH}\) and the convenient ambient gauge give

\[
K=\frac{3z^2-R^2}{R}\,\partial_t-\frac{3z}{R}\,\partial_\phi,
\qquad
\alpha_0=(a-f)dt-h\,d\phi.
\]

The term \(h\,d\phi=z(x\,dy-y\,dx)\) is smooth. Since \(\alpha-\alpha_0\) is closed on the tube and its core period vanishes, it is exact there. A cutoff on a larger retained exact tube realizes \(\alpha_0\) near \(N=R\) by one exact correction of the ambient primitive. In particular the gauge has the same fixed \(P\). Direct multiplication gives

\[
G(z)=\alpha_0(K)=-aR+\frac{R^3}{2}+\frac{3a}{R}z^2+\frac{3}{2R}z^4. \tag{1}
\]

The two lifted poles form one embedded orbit downstairs, represented by \(z=R\) with \(t\bmod 2\ell\). The positive flow travels with \(\dot t=2R\), so the simple physical period is \(\ell/R\), the evaluation is \(2R(a+R^2)\), and the circulation is \(2\ell(a+R^2)\). Use the oriented trial chart \(\theta=\pi t/\ell\), \(\eta=(x,-y)\), since near the north pole \(\nu=-(R/z)dt\wedge dx\wedge dy\). Here \(j=\ell(a+R^2)/\pi\) is constant and the transverse covector of \(\alpha_0\) vanishes on the orbit. The trial correction from the trial note is zero in this gauge. The transverse velocity and the first transverse derivative of \(K^\theta\) vanish on the orbit. The transverse Hessian follows from \(z^2=R^2-|\eta|^2\).

\[
G=2R(a+R^2)-\frac{3(a+R^2)}{R}|\eta|^2+\frac{3}{2R}|\eta|^4,
\qquad D_\eta^2G\big|_{\eta=0}=-\frac{6(a+R^2)}{R}I.
\]

The unchanged disk \(|\eta|\le R/4\) still has the direct lower bound \(G\ge (29/16)R(a+R^2)>0\), since \(3|\eta|^2/R^2\le3/16\) and the quartic term is nonnegative. The Hessian cannot be made uniformly positive in this chart by any trial-normalizing exact gauge. Such a gauge preserves the constant central evaluation and the zero first transverse derivative from the trial identity. A uniform positive normal Hessian would raise every nearby evaluation above the central value. On each nearby preserved polar torus the normalized translation-invariant probability has mean exactly the displayed \(G\), strictly below the central value. The mean of a flow derivative is zero.

## Equatorial sweep and the adverse physical return

At \(z=0\) the lifted flow has constant \(\phi\) and decreasing \(t\). One traversal of the sweep attains every \(\phi\) in \([0,\ell]\), and the deck image repeats the statement on the second half of the cover. Every original equatorial leaf meets the attaching center line, including the two deck-fixed simple equatorial orbits. The attachment replaces a neighborhood of that line. Consequently none of the old equatorial orbits survives entirely on the retained rim.

The positive-latitude sheet \(z=R/4\) maps injectively from the torus \((t,\phi)\in(\mathbb R/2\ell\mathbb Z)\times(\mathbb R/2\pi\mathbb Z)\) to the quotient. Its negative-latitude deck partner projects to the same torus. The torus and a neighborhood miss the footprint. Its physical field is \(-13R\partial_t/16-3\partial_\phi/4\), so the positive probability \(dt\,d\phi/(4\pi\ell)\) is invariant under the actual flow. By (1) its ambient-primitive mean in any global exact gauge is

\[
G(R/4)=-\frac{13aR}{16}+\frac{259R^3}{512}
\ \le\ -\frac{573aR}{1024}.
\]

One decreasing traversal of \(t\) through \(2\ell\) takes \(T=32\ell/(13R)\) and changes the angular coordinate by \(-24\ell/(13R)=-2\pi n\). Positive-latitude points first return after that traversal because their \(t\)-coordinate has period \(2\ell\) on this sheet. Every torus point is therefore fixed by the physical time-\(T\) map. Its closed action is

\[
T G(R/4)=-2P+\frac{259}{208}\ell R^2\ \le\ -\frac{573P}{416}.
\]

At this step length every member of a whole-boundary cover containing a torus point has a realized negative self-transition. The conclusion comes from the exact characteristic and its action, independently of graph enclosures. The negative invariant probability also prevents any positive all-itineraries margin at any step length. Because \(H^1(H;\mathbb R)=0\), a primitive near the whole sphere gives the same invariant mean. A sufficiently small polar trial tube has this torus in its complement, so no exact trial correction can give that complement a strictly positive pointwise lower bound. [Primitive and invariant averaging](E09_ACTION_REPLAY_20261129.md#from-invariant-measures-to-a-smooth-collar-primitive)

## Limits of the obstruction for other footprints

For fixed \(R\) satisfying \(R^2\le P/(2\ell)\), set \(s=P/(\ell R^2)\ge2\) and \(u=z^2/R^2\). The function \(G/R^3=1/2-s+3su+3u^2/2\) increases strictly on \(u\ge0\) and is positive at \(u=1/3\). Its unique nonnegative zero is

\[
u_*=-s+\sqrt{s^2+(2s-1)/3}.
\]

If a cooriented boundary keeps the original tube rim for \(|z|>wR\) with \(0\le w<\sqrt{u_*}\), any latitude \(w^2<u<u_*\) gives a preserved torus of strictly negative mean. At \(w=\sqrt{u_*}\), closedness includes the limiting latitude in the boundary and smoothness preserves its tangent planes and outward coorientation by continuity. With the product clock from the unchanged part this is an invariant torus of zero mean and excludes strict positivity. Above the threshold the test leaves the modified region unmeasured.

For the chosen integer radius the torus at \(R/4\) has coordinates \(s_0=t/(2\ell)\) and \(v=\phi/(2\pi)\) modulo one. Their physical derivatives are \(-1/T\) and \(-n/T\), so \(v-ns_0\bmod1\) is constant on orbits. For a fixed phase its fiber is parametrized by \(s_0\mapsto(s_0,v_0+ns_0)\) and is one closed leaf. If the projection of the alteration support misses a phase, the corresponding negative orbit persists. Here the support is closed in the old rim and contains every point where the cooriented boundary germ changes. Intersect that support with the torus before projecting by the phase map. A missing phase gives a compact leaf separated from the support in the old rim. This proves the missed-phase test of the [producer calculation](../notes/SWEPT_TUBE_BALL_20261130.md#how-much-of-the-old-shell-must-be-changed).

For a different fixed smooth attaching longitude \(C\) on \(N=R\), first fix the radius and \(C\). Choose a closed latitude interval strictly inside \((R/8,R/4)\). On its preimage in \(C\) the function \(|z|\) is smooth. Its critical values in the closed interval form a compact null set by Sard, leaving an open interval of regular values. In this adverse band the normalized angular shift per decreasing double traversal is

\[
\mathcal R(z)=-\frac{3\ell z}{\pi(R^2-3z^2)},\qquad z>0.
\]

Its derivative is strictly negative there. Pick a positive latitude \(z_0\) in that regular interval with rational \(\mathcal R(z_0)=p/q\) in lowest terms and \(q>0\). Its quotient torus meets \(C\) in finitely many points by compactness and regularity. On that torus the constant flow has a circle's worth of disjoint periodic leaves, all of period \(2q\ell R/(R^2-3z_0^2)\), so choose one avoiding those finitely many points. Its distance from \(C\) is strictly positive. Only after this choice take the attachment and rounding footprint inside a neighborhood of \(C\) narrower than that distance. The selected leaf then survives unchanged with strictly negative period action and gives an invariant normalized orbit measure. This argument requires no uniform footprint width over longitudes. The longitude must already be realized by the intended relative attachment, and a standard-ball conclusion requires an independent smooth inside identification, such as the geometric once-over-one condition used above.

The result concerns the original prepared form and the tested families of actual embedded boundaries. A different enclosing ball or a wider modification of the rim would require its own analysis. The negative mean obstructs the outward-primitive criterion on these shapes. Other mechanisms for replacing the form on the inside lie beyond this test.
