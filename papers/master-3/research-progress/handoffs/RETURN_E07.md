# SP4-M3-E07 · Invariant pole form on the matched trivial-knot metric

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The issue specifies gpt-6.2-sol / ultra for the bounded E calculation. Independent serving metadata is unavailable. Baseline 2eb438a31d7d, issue blob 3890119995f1, E06 return blob e531bdb3e89b, second-master TeX blob defd74464b7a8, zero-circle TeX blob b536c519183e, and its calibration and Fourier code blobs 8fda585cb5ef and 4beea0c0cdeb. Evidence is a direct continuum proof on the stated matched metrics and a discrete round control of the existing zero-circle code. [Issue](ISSUE_E07.md) · [E06](RETURN_E06.md) · [Second master, Pole space proposition](../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex#L161) · [Zero-circle tool, incidence and flat transfer](../../../investigations-2/02_zero_circles/manuscript/zero_circles_of_self_dual_pole_forms.tex)

## Round control

Use the unit round oriented sphere $(S^4,g_0)$ in the join model $S^4\subset\mathbb R^3\oplus\mathbb C$ with marked pole $p_*=(1,0,0;0)$. Use a positive orthonormal frame of $T_{p_*}S^4$ whose first two vectors span the tangent plane of the fixed sphere and whose last two span its rotating normal plane. Write $q=\cos\rho\,p_*+\sin\rho\,n$, where $n$ is a unit tangent vector at $p_*$, and $y=\rho n$ for normal coordinates. Let $J$ reflect the fourth coordinate in this frame. The positively oriented stereographic chart

$$
x=\tfrac12\cot(\rho/2)\,Jn,\qquad
g_0=\frac{16}{(1+4|x|^2)^2}\,g_{\mathrm{Eucl}}
$$

is taken with the standard orientation in $x$. In fact ordinary stereographic coordinates using the positive tangent frame at $p_*$ reverse orientation, as does inversion in the normal coordinates. The extra reflection $J$ restores it. Use the constant unit Euclidean self-dual form $u=(dx^1\wedge dx^2+dx^3\wedge dx^4)/\sqrt2$ and denote its pullback by $\omega_0$. Four-dimensional self-duality of two-forms is conformally invariant, so $\omega_0$ is closed and self-dual for $g_0$. In the second master's normal-coordinate convention,

$$
\beta=J^*u=(dy^1\wedge dy^2-dy^3\wedge dy^4)/\sqrt2,\qquad
\omega_0=\rho^{-4}R_y^*\beta+O_\infty(\rho^{-2}),\qquad
R_y=\mathrm{Id}-2n\otimes n.
$$

Indeed $\tfrac12\cot(\rho/2)=\rho^{-1}-\rho/12+O(\rho^3)$, so $dx=J\,d(y/\rho^2)+O(1)$ in normal coordinates. The lower-order term has the stated symbol estimates by the smooth radial expansion. The residue has unit length in $\Lambda^-_{p_*}$, and the same construction works for every residue by linearity. In the norm of $g_0$, $\lvert\omega_0\rvert=(1+4|x|^2)^2/16\ge1/16$. The half scale in this chart makes the normal-coordinate residue have unit length. The circle fixes $\omega_0$ because its action on $x$ fixes the first plane and rotates the second.

I ran the existing zero-circle calibration's $\varepsilon=0$ case by importing its compare function and calling it on $(n,L)=(13,3.25),(17,5),(33,5)$ with NumPy 1.25.1. It returned zero residual, zero iterations and zero component errors on all three columns, on 1,281, 665 and 9,409 fixed-ball grid points respectively. In the continuum the graph $\mu=0$ gives $\psi=0$ in $(I-\mu T)\psi=\mu u$. The constant fields give an evaluation isomorphism at every point of $S^4\setminus\{p_*\}$, so the real spatial zero set and the zero-circle incidence set are both empty. [Calibration code](../../../investigations-2/02_zero_circles/numerics/e01_calibration.py) · [Fourier solver](../../../investigations-2/02_zero_circles/numerics/e01_fourier.py)

## Matched metric and the compact inverse

Use E06's smooth constant-frame trivial-knot gluing and its fixed cutoff $\eta$. In the same oriented smooth join, with $q=(\sin r\,u_{S^2},\cos r\,e^{i\theta})$, its metric is

$$
g_\delta=dr^2+A_\delta(r)^2\,d\theta^2+\sin^2 r\,g_{S^2},\qquad
A_\delta(r)-\cos r=-\int_r^\delta\sin t\,(1-\eta(t/\delta))\,dt
$$

for $r\le\delta$, and $g_\delta=g_0$ for $r\ge 2\delta/3$. The metric is $S^1$-invariant and round on a fixed neighbourhood of the pole for $0<\delta<\pi/4$. The difference is supported in the fixed compact set $K=\{r\le\pi/6\}$. The formula bounds $\lvert A_\delta-\cos r\rvert\le\delta^2/2$ and $\lvert(A_\delta-\cos r)'\rvert\le\delta$. In Cartesian normal disk coordinates $v=r u_{S^2}$ about the circle at $r=0$, the difference tensor is $(A_\delta^2-\cos^2 r)d\theta^2$. The displayed bounds give $C^0=O(\delta^2)$ and a Lipschitz bound $O(\delta)$ in fixed charts, including at $v=0$. The Hölder seminorm obeys

$$
[b]_\alpha\le(2\|b\|_\infty)^{1-\alpha}\operatorname{Lip}(b)^\alpha
$$

by bounding each difference by the smaller of its uniform and Lipschitz bounds. Thus $\|g_\delta-g_0\|_{C^{0,\alpha}}=O(\delta^{2-\alpha})$ in fixed compact norms. The Hodge-star coefficients are smooth functions of the metric coefficients on a compact positive-definite range, so the same bound applies to $P_\delta^- - P_0^-$, where $P_\delta^-=(1-*_{g_\delta})/2$. This bound follows by writing the difference with the integral of the smooth differential of the star along the segment between the metrics and using the Hölder product bound. [E06 matched metric and marking](RETURN_E06.md#trivial-knot-and-marking)

Use the round adjoint $d_0^*$ and write

$$
D_0=(d_0^*,\sqrt2 P_0^-d),\qquad
Y=C^{0,\alpha}_0(S^4)\oplus C^{0,\alpha}(\Lambda^-_0).
$$

The subscript on the scalar target means mean zero for $g_0$. Stokes gives this condition for every $d_0^*a$. The compact round homotopy is $D_0^{-1}=D_0^*G$, with $D_0^*(f,b)=df+\sqrt2\,d_0^*b$ and $G$ the round Hodge Laplacian inverse on the indicated scalar and negative two-form targets. In detail, $D_0^*D_0=\Delta_0$ on one-forms and $D_0D_0^*=\Delta_0$ on the two target summands. The mixed terms vanish by $d^2=(d_0^*)^2=0$, $d_0^**_0d=0$ in the first identity, and $2P_0^-dd_0^*b=\Delta_0 b$ in the second since $*_0b=-b$. The kernel on one-forms vanishes. This follows from $\Delta_0=\nabla^*\nabla+k(4-k)$ on round $k$-forms, since the curvature term in a normal orthonormal frame is $3k-2\binom{k}{2}$. The same identity keeps $\Delta_0$ on the negative bundle and gives coercivity on two-forms. On mean-zero functions the identity $2\operatorname{Vol}(S^4)\int f^2=\iint(f(q)-f(q'))^2$ and Cauchy–Schwarz on each minimizing geodesic give $\|f\|_2\le C\|df\|_2$. In polar coordinates about $q$ the weight is $\sin^3 t$. At geodesic time $s$ the rotation of the orthonormal pair $(q,n)$ preserves its invariant measure, so the double integral is bounded by $|S^3|\int_0^\pi t^2\sin^3t\,dt\,\|df\|_2^2$. The two coercive energy pairings give the weak inverse $G$ with $\|GF\|_{H^1}\le C\|F\|_2$ by Hilbert space representation. The calculation of the square is the compact version of the second master's first-order Hodge system. [Pole-form A1 identities](../../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility)

Here is the Hölder estimate for this round inverse. In a stereographic chart and ordinary coordinate components, multiplication by the round conformal factor squared makes the top-order part of $\Delta_0$ the negative Euclidean Laplacian on each component, with smooth first- and zero-order terms. On smaller chart balls, apply a compactly supported cutoff and invert the Euclidean Laplacian by $N(v)=(4\pi^2|v|^2)^{-1}$. Each second derivative of $N$ consists of a local delta term and a principal-value kernel with zero mean on concentric spheres, bounded by $C|v|^{-4}$ with derivative bounded by $C|v|^{-5}$. These statements follow by differentiating $N$ and integrating over a sphere. Subtract the source value at the evaluation point to bound the integral near that point. For two evaluation points at distance $h$, the integrals within $2h$ are bounded by $C[F]_\alpha\int_0^{3h}t^{\alpha-1}dt$. In the outer integral subtract the same source value from both terms and use the kernel-difference bound $Ch|v|^{-5}$. This gives $C[F]_\alpha h\int_{2h}^{O(1)} t^{\alpha-2}dt$ and a smooth far term of size $O(h)\|F\|_\infty$. Changing the centres of the excluded balls adds a shell term bounded by $C[F]_\alpha h^\alpha$, since the centred constant terms cancel on annuli. All contributions are $O(h^\alpha)\|F\|_{C^{0,\alpha}}$. The cutoff and lower-order terms cost $\|GF\|_{C^{1,\alpha}}$. A finite cover and interpolation absorb that term, using $\|v\|_{C^{1,\alpha}}\le\epsilon\|v\|_{C^{2,\alpha}}+C_\epsilon\|v\|_2$. This interpolation follows by contradiction from compactness of bounded $C^{2,\alpha}$ sequences in $C^{1,\alpha}$, obtained by uniform convergence of their first derivatives and the Lipschitz-to-Hölder bound above. The energy estimate then gives $\|GF\|_{C^{2,\alpha}}\le C\|F\|_{C^{0,\alpha}}$.

For smooth forcing the weak solution is smooth before applying this estimate. In the same cutoffs the Euclidean equation has $L^2$ right side, so its Fourier multiplier estimate gives $H^2$ locally. Iterating on nested charts gives all Sobolev orders, and Fourier inversion with Cauchy–Schwarz gives smoothness. For general $C^{0,\alpha}$ forcing, smooth it in charts with uniformly bounded $C^{0,\alpha}$ norms, retaining the mean-zero condition and negative projection. The estimates pass to a subsequential limit by compactness and the continuity of the weak inverse, including the bound on the Hölder seminorm of the second derivatives. This proves that $D_0^{-1}:Y\to C^{1,\alpha}(\Lambda^1)$ is bounded using the compact round homotopy, with constants removed from the scalar problem.

## A chosen positive parameter and the real zero set

Fix $\alpha=1/2$ and compact norms as above. Define

$$
D_\delta=(d_0^*,\sqrt2 P_0^-P_\delta^-d),\qquad E_\delta=D_\delta-D_0,\qquad
F_\delta=(0,-\sqrt2 P_0^-P_\delta^-\omega_0).
$$

For $F_\delta$ use $P_\delta^-\omega_0=(P_\delta^--P_0^-)\omega_0$. The right side is supported in $K$, so $\omega_0$ in this product can be cut off away from the pole. For all unit residues there is a common finite constant $B\ge1$ bounding $\|E_\delta\|/\delta^{3/2}$, $\|F_\delta\|_Y/\delta^{3/2}$ and $\|P_\delta^--P_0^-\|_{C^0(\mathrm{op})}/\delta^{3/2}$. The bounds are from the projector estimate and the fixed bounded smooth round forms on the support. Let $M=\max(1,\|D_0^{-1}\|)$ and take $C_d\ge1$ with $\|da\|_{C^0(g_0)}\le C_d\|a\|_{C^{1,\alpha}}$. One choice of matched parameter, in terms of these fixed constants, is

$$
\delta_*=\tfrac12\min\{\pi/4,(4MB)^{-2/3},(64 C_d MB)^{-2/3}\}>0 .
$$

The parameter is specified in terms of analytic operator bounds. The formula $a_\delta=\sum_{j\ge0}(-D_0^{-1}E_\delta)^jD_0^{-1}F_\delta$ solves $D_\delta a_\delta=F_\delta$ on the compact sphere for $0<\delta\le\delta_*$. The series contracts with ratio at most $1/4$. The map $P_0^-:\Lambda^-_{g_\delta}\to\Lambda^-_0$ is an isomorphism, since the projections differ in operator norm by at most $1/4$ and both ranks are three. Thus $P_\delta^-(\omega_0+da_\delta)=0$ and $d_0^*a_\delta=0$.

The corrected form $\omega_\delta=\omega_0+da_\delta$ is closed and self-dual on the punctured sphere. The weak chiral regularity proof in the second master applies to this locally integrable field. Near $p_*$, the equation for the correction is itself homogeneous, round and chiral, so $da_\delta$ is smooth across $p_*$. It has zero quartic coefficient in normal coordinates and preserves exactly the residue $\beta$. In the $x$ chart its components are $O(|x|^{-4})$ at infinity because the coordinate differential of the inverse chart has size $O(|x|^{-2})$. Round gauge, $D_\delta$ and the forcing for the displayed invariant residue commute with the circle, so uniqueness of the compact solve gives invariance. [Weak chiral regularity and pole convention](../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex#L103)

At the chosen positive parameter the estimate is pointwise on all of $S^4\setminus\{p_*\}$:

$$
\|da_{\delta_*}\|_{C^0(g_0)}\le2C_d MB\delta_*^{3/2}\le1/32,\qquad
|\omega_{\delta_*}(q)|_{g_0}\ge1/32.
$$

The actual real zero set of this invariant pole form is empty. The estimates scale with the norm of any residue and are uniform over the residue unit sphere. They give full rank of evaluation everywhere for the three computed columns. Consequently the real incidence space and its set of projective directions with zeros are empty on $g_{\delta_*}$.

These columns exhaust the pole space defined by $O(d_{g_\delta}(p_*,q)^{-4})$ growth. Near $p_*$ the metric is round. In the oriented stereographic chart the coefficients of any such pole form are bounded Euclidean harmonic functions on an exterior domain, since the form is closed and flat self-dual there. Each coefficient has a constant limit with remainder $O(|x|^{-2})$. The four-dimensional Kelvin transform of a bounded exterior harmonic coefficient is harmonic off the inverted origin and $O(|y|^{-2})$. Its gradient is $O(|y|^{-3})$ by rescaling the derivative of the harmonic mean-value formula. In integration by parts on spheres, the test function minus its value at the origin and the term with its normal derivative contribute $O(|y|)$, while the constant term pairs with the conserved flux. The distributional Laplacian is therefore a multiple of the delta mass. Subtract a multiple of $|y|^{-2}$ to remove it. Smooth radial mollifications of the residual distribution are harmonic, so convolution with any fixed smaller radial unit-integral bump preserves them on an interior ball by the mean-value identity. Passing to the distributional limit shows the residual itself equals that fixed smooth convolution there. Inverting again gives the expansion. The vector of constant coefficients is self-dual in the oriented Euclidean chart. Subtract the constructed member with this residue. The resulting closed chiral form has compact norm $O(\rho^{-2})$, which extends distributionally as closed across the pole by a cutoff on an $\epsilon$-annulus with error $O(\epsilon)$. Weak chiral regularity yields a smooth closed self-dual form on all of $S^4$. Its cohomology class vanishes, so Stokes and self-duality force its squared norm integral to vanish. This proves uniqueness and dimension three directly on the matched metric.

The residue map intertwines circle pullbacks because normal coordinates at the fixed point intertwine the isotropy and $R_y$ transforms under orthogonal maps. On the negative residue bundle the fixed line is generated by $\beta$. The other real plane is generated by $(dy^1\wedge dy^3+dy^2\wedge dy^4)/\sqrt2$ and $(dy^1\wedge dy^4-dy^2\wedge dy^3)/\sqrt2$, and rotates with weight one up to the sign of the pullback convention. The invariant members form a real line. The corresponding coefficient space in the oriented flat chart uses positive chirality, as in the zero-circle tool.

On the matched metric the two tools compute the same fields. In the oriented flat chart let $\mu_\delta:\Lambda^+_{\rm flat}\to\Lambda^-_{\rm flat}$ be the graph of $\Lambda^+_{g_\delta}$. It has compact support. For $w\in\Lambda^+_{g_\delta}$ the projection bound gives $|P_0^-w|\le |w|/4$ and $|P_0^+w|\ge\sqrt{15}|w|/4$, so $\|\mu_\delta\|_\infty\le1/\sqrt{15}$. The compact solution has square-integrable difference from $u$ in this chart. For its negative part $\psi$, the Fourier closed-symbol relation therefore gives $\omega_\delta^+=u+T\psi$, hence $(I-\mu_\delta T)\psi=\mu_\delta u$. The graph solution in the zero-circle tool is unique in this class by the Fourier isometry and contraction. The compact norm bound certifies its continuum zero set. [Flat graph transfer and its uniqueness](../../../investigations-2/02_zero_circles/notes/E01_FLAT.md#2-euclidean-fixed-point-for-compact-graphs)

## Transfer boundary

The calculation gives a pole-space and zero-circle control on E06's matched constant-frame trivial-knot surgery. The join identifies that smooth manifold with $S^4$, and the positive parameter selects one pair of matching data in E06. For this compact perturbation proof to apply to another matching on a fixed manifold, it needs a zero-free comparator with the same normalized end, an invertible compact gauge operator, a controlled small Hodge-star perturbation supported away from the pole, and a positive lower norm bound in the comparator's fixed norm. A fixed-point circle action of the same isotropy type gives the invariant residue line by equivariance and uniqueness. For E06's trefoil and prism, the missing inputs for this argument are the comparator and its global perturbation bound.
