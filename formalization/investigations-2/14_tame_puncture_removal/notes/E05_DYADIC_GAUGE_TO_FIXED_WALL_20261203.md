# From gauges on isolated open shells to the original wall

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The session records the lead configuration as GPT-6.2 Astra/ultra. The three bounded E readers used the requested Sol 6.2/ultra settings. Independent serving telemetry is unavailable. Starting checkout `54ac9cca2b03`. The scientific argument is TAM §12, SHA-256 prefix `931a9a64134e`, with its fixed-germ E29 replay `41301bf6935a`. The new work is verification in Lean. [TAM §12](../../../../papers/investigations-2/10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex) · [E29](../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E29_SPARSE_SHELL_ENERGY_20261202.md)

## The radius, gauge and wall

Use the positive Cartesian orientation on a smooth four-ball of radius $R>0$. The given smooth positive almost complex structure $J$ extends across the closed ball. The original primitive $A$ is smooth on a neighborhood of $0<|x|\le R$ and $F=dA$ strictly tames $J$ there. The energy is the unhalved square and the helicity $h_A(R)$ is outward. Write $U_r=\{r<|x|<2r\}$. For $r>0$ the implemented quantity is
$$
g_A(r)=r\inf_{h\in C^\infty(U_r)}\sup_{x\in U_r}\lVert A(x)-dh(x)\rVert .
$$
Lean takes the infimum and supremum in the extended nonnegative reals. A gauge is a real function smooth on $U_r$; its values outside $U_r$ are unrestricted. Any scalar on the open shell has such a representative. The differential on the shell depends only on its germ. The lower limit at zero is from the right. Every strict finite majorant of that lower limit gives gauges with scaled norm below the majorant on arbitrarily small shells. No infimum need be attained. [Definitions and selection](../../../SmoothPoincare/QAF/TameDyadicGaugeNorm.lean)

## The transition inequality

Choose one shell with $2r<R$, $r\le1$ and $P=A-dh$ bounded by $M/r$. The radial cutoff $\chi$ runs from zero at $9r/8$ to one at $15r/8$ with $|d\chi|\le 2/r$. Its transition is contained in $17r/16<|x|<31r/16$. A separate nonnegative smooth test $\eta$ is one throughout this latter interval and vanishes at the two ends of the larger interval $(65r/64,127r/64)$ inside $U_r$. For the fundamental form $\Omega$ of the averaged $J$-Hermitian metric, Cartesian trace density satisfies $\tau\,dx=F\wedge\Omega$. Integration of $d(P\wedge\eta\Omega)$ gives
$$
\int \eta\tau\,dx=\int P\wedge d(\eta\Omega).
$$
The boundary flux vanishes at both test spheres. On the fixed closed ball, the smooth $\Omega$ and its derivative have common bounds. Rescaling one test gives $|d\eta|\le k/r$. The product is bounded by a fixed multiple of $M/r^2$ for $r\le1$. The Euclidean four-ball of radius $2r$ has volume $8\pi^2r^4$, so the transition trace mass is at most $Lr^2$ with one $L$ independent of the selected radius and gauge. This step includes $\eta\,d\Omega$ for the given nonconstant $J$. [Localized mass proof](../../../SmoothPoincare/QAF/TameDyadicTraceMass.lean)

For $E_r=\int_{0<|x|<R}\chi^2 F\wedge F$, the checked Stokes identity gives $E_r=h_A(R)-T_r$, where $T_r=2\int_{U_r}\chi\,d\chi\wedge(P\wedge F)$. Interior plateau spheres allow the gauge to be smooth solely on $U_r$. The integral uses the original curvature and the original primitive at the wall. Let $\rho_{\max}$ bound the Hermitian volume density relative to Cartesian volume on the fixed ball. The implemented estimate is
$$
|T_r|\le 8ML+36864\pi^2M^2\rho_{\max}+\tfrac12 E_r .
$$
The $J$-invariant part costs the trace term. For the anti-invariant part, Young's inequality and $B\wedge B\le F\wedge F$ charge half the weighted square on the full annulus out to $R$. In particular $E_r\le2(h_A(R)+8ML+36864\pi^2M^2\rho_{\max})$. The constants in this estimate serve the absorption argument. [Gauge-invariant Stokes](../../../SmoothPoincare/QAF/TameDyadicTransitionStokes.lean) · [Transition estimate](../../../SmoothPoincare/QAF/TameDyadicTransitionEnergy.lean)

The plateau is one throughout $2r\le |x|\le R$. Each chosen shell therefore bounds the energy of every intervening annulus outside $2r$ and the original helicity at $2r$ from below. Cofinality yields finite volume on $0<|x|<R$. In the chart normalized at the centre, the existing coefficient theorem gives $L^1$ trace density, $L^2$ anti-invariant norm for Hermitian volume and an $L^1$ weakly closed coefficient extension. Every representative agreeing with $F$ off zero satisfies the full-ball test identity. In the reference-normalized wall geometry the repaired primitive agrees with $A$ on an open neighborhood of the exterior and strictly tames the same $J$ throughout the closed ball. This holds at the original radius and separately at each smaller positive radius. [Exhaustion](../../../SmoothPoincare/QAF/TameDyadicWallExhaustion.lean) · [Joined public theorems](../../../SmoothPoincare/QAF/SparseShellMass.lean)

## Sharp circulation and unbounded gaps

In the fixed E28 model a central logarithm contributes $4\pi$ on a complex circle of radius $s\in(r,2r)$. Every smooth single-valued exact gauge has zero integral there. The length $2\pi s$ and the nonnegative contributions of the other terms give $g_A(r)\ge 2r/s$, hence $g_A(r)\ge2$. On $r_i=R2^{-2^{i+1}}$ the ungauged upper bound tends to 2. At intermediate radii $\rho_j=2t_j/3$ a short circle about the translated logarithmic centre forces $g_A(\rho_j)\ge \rho_j c_j/\epsilon_j\to\infty$ on the very same primitive. The normalized complex disk has $\Theta=1/R^2$ and limiting defect $4/R^2$. These are paper controls on the hypothesis and normalization. The Lean theorem takes a finite lower limit and gives repair. The sharp all-radii defect formula has a separate proof obligation. [E28 fixed example, including the circulations](../../../../papers/investigations-2/10_tame_structures_and_punctures/reviews/E28_GAP_GAUGE_CONTROL_20261202.md)

For a globally marked application one still needs the qualifying germ on the missing core of one member, with both primitive overlaps and the original pole. The changed signed-member comparison locates the missing trace on its residual disk. [Signed-member tests](../../reviews/M2FC_MARKED_SUPPLIERS_20261203.md)
