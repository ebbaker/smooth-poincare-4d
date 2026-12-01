# Independent reconstruction of the folded second face

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded non-author packet DLP-E52, base `7c644bae2097`. Exact serving model and effort unavailable. The calculation uses the [R26 specification](../research-progress/handoffs/DLP_R26_SECOND_FACE_20261201.md), the [original marked disk](../research-progress/handoffs/DLP_R13_DISK_FACE_REQUEST_20261201.md), the [B13 Darboux data](../notes/DLP_R13_DRIVEN_FACE_ACTION_20261201.md), and the [B15 material-wall identity](../notes/DLP_R15_MATERIAL_DISK_ACTION_20261201.md). The verified final typesetting of the same frozen R26 geometry has SHA-256 prefix `feaa456f0605`. The calculation was reconstructed independently of the B17 working proofs. It concerns the smooth oriented Riemannian one-circle preparation with its original exact form, ambient primitive period and metric.

The tracked disk exits the entire old transverse footprint, reaches a height above the old low range, and returns with its full section area. The new base projection reverses on the specified closed orbit. The total action gains exactly `ℓp*/8 + πδ²` on every material orbit closing in one turn. The entire returning solid torus still supports a strictly negative invariant mean in the original physical metric on the new boundary.

## Ambient marking and clearance

Use `s` for the original base, `u=(u₁,u₂)` for the original Darboux plane, and `a=P/ℓ` for the positive normalized period. Put `dA=du₁∧du₂`, `J(u₁,u₂)=(-u₂,u₁)` and `λ(u)=det(u,du)/2`. The original boundary is `p=F(s,u)`, with interior on the decreasing-`p` side. The original form is `ds∧dp+dA`. Its primitive class on this tube is `(a-p)ds+λ(u)`. Put `R=δ/2`, `b=1/4`, `Y=R_{-ωs}u/(bδ)` and `F=p*−μ|u|²/δ²+δ⁴H(Y)` with `μ=p*/4`. This formula is valid a little beyond `R`, since the unshifted collar starts at `|z|=3/4` and the full taper ends at `|u|=3δ/8`. In particular it holds at `|u|≤17δ/32`.

Before the shear the map at isotopy parameter `τ∈[0,1]` is

\[
(s,p,u)\longmapsto(s,p+\tau g(s)-\tau\det(q'(s),u),u+\tau q(s)).
\]

The actual generator at time `τ` is `q·∂ᵤ+(g−det(q′,u−τq))∂ₚ`. It follows by evaluating the derivative of the isotopy at the inverse image of its current point. Multiply this time-dependent field by a smooth deck-invariant cutoff equal to one on an open neighborhood of the entire traced ambient band. The trace is compact on the quotient. Solutions that start in the chosen band follow the formula for the full isotopy, by uniqueness. In the shear use `B(p)∂ₛ`, multiplied by a transverse cutoff equal to one on a neighborhood of every tracked shear section. The sign change in `q,q′,u` and the periodicity of `g` give equivariance under the original deck. Both cutoff flows are smooth ambient diffeomorphisms, with identity continuation past their compact supports.

For the clearance in this construction, take the initial band around `p=F(s,u)` over the slightly larger disk above. There `F≥(1−(17/32)²/4)p*−δ⁴‖H‖∞`. The bound `|q|≤2δ`, fixed `‖θ′‖∞` and `0≤g≤p*` place the entire traced band within `3p*/4<p<9p*/4` and `|u|<3δ` for thin enough resonant `δ`. A slightly larger rectangular band of this kind is within the exact negative-axis chart. For fixed `p*>0`, `(p,U,V)=(p,0,0)` has `x₁=-√(2p)`, so its radius stays strictly between zero and `2c` throughout the displayed height interval. Compactness gives clearance for transversely nearby points. This is the negative-axis sector of the prepared collar, with the positive attaching collar on the other side and the remote disk, pole, cap and other protected marks clear of the support. The new support need not fit inside the extended disk marking itself at height near `2p*`. It fits inside the ambient Darboux chart. Compose these flows with the original embedding on a neighborhood of the closed unit ball. This gives the same disk framing in material parameters, the same smooth known inside and two-sided collar, with the rounding transported as part of the embedding. The map fixes a neighborhood of the full zero circle. The form and metric are fixed on the ambient puncture, so the original zero exclusion on the exterior of the compact ball still holds. [Prepared clearance, frame and zero set](../notes/DLP_R13_EXTENDED_DISK_AND_MOMENTS_20261201.md)

Denote the final height and Darboux-plane coordinate by `P₁=F+g−det(q′,u)` and `v=u+q`. The physical base after the shear is `t=s+B(P₁)`. The isotopy before the shear preserves the ambient form on the tracked open band because the term `τ ds∧det(q′,du)` from `dA(u+τq)` cancels the height cross term. The shear preserves the form since `dt∧dP₁=ds∧dP₁`. In particular the material trace remains `dA+ds∧dᵤF` and its positive-`s` line field remains `X=∂ₛ+J∇ᵤF`. This holds at every intermediate stage. On any fixed material section the symplectic area form is `dA`, including during the shear when the section can have varying `t`. The entire wall is material since the Hamiltonian field of `F` is tangent to `|u|=R`. The maps are identity near the ends of the base interval on the tracked section, and the end maps match by the original deck. Actual constant-`t` cuts at the fold can have multiple sheets.

The original B13 central marked disk has boundary `u=0` at `p=p*+δ⁴` and its positive boundary orientation is increasing `s`. B17 transports this disk as part of the marking. In particular its outer boundary moves as a subset, so literal pointwise fixation of the old disk would be incompatible with the prescribed map. By Stokes and the primitive calculation below, the final signed disk flux is

\[
P-\ell(p_*+\delta^4)-\ell p_*/8-\pi\delta^2 .
\]

## Footprint, high segment and reversal

The fixed-`s` section projects to a disk of area `A=πR²` centered at `q(s)`. Its overlap with the old footprint centered at zero depends only on `d=|q|=2δ sin(θ/2)`. For `0≤d≤2R`, summing the two circular caps gives

\[
L(d)=2R^2\arccos(d/(2R))-(d/2)\sqrt{4R^2-d^2},\qquad L'(d)=-\sqrt{4R^2-d^2}.
\]

It is zero for `d≥2R`. The two projected disks are strictly disjoint for `π/3<θ<5π/3`. Hence the net outgoing area is `A` and the net returning area is `A` in increasing-`s` order, with reversed order in physical time. This computes net transport and permits repeated crossings of individual trajectories. The footprint crossings occur on the moving arcs with `g=0`, at heights within `O(δ²)` of the old range. At the plateau midpoint `q=(2δ,0)`, `q′=0`, `g=p*` and even the section's minimum height exceeds `3p*/2` for small `δ`. The section returns wholly below that level at the ends.

Let `u_i(s)=bδ R_{ωs}Y_i` be the middle critical orbit of the original driven face. At `s₀=7ℓ/16` it has `X P₁=g′(s₀)>0`, because `q` is constant and its original height is constant. Its new height is `p₀=F(s₀,u_i(s₀))+p*/2`. A fixed margin separates this value from all original tracked heights for small `δ`. Choose the support of `B` sufficiently narrow around `p₀` to miss the low arcs and the plateau midpoint. The prescribed derivative then gives `dt(X)=1+B′(p₀)g′(s₀)=-1`, compared with `+1` at the ends. This gives genuine reversal and at least two changes of projection sign along the orbit. It leaves the material field transverse to the sections. A nondegenerate singularity classification of the projection would require further choices of `B`.

The old annular and displaced characteristics through `|u|≤R` are reached by the edit. In the buffered cutoff construction one can also rule out their survival as the same ambient characteristics. Choose an early outgoing slice with `0<|q|<δ/32`, `g=0` and `t=s`. Flatness of `q` at entry permits the slice to be chosen early enough that the old graph over this entire footprint lies in the image of the controlled open band. At a common graph point the difference of normalized projected line velocities is

\[
 q'-\omega Jq+O(\delta^2|q|).
\]

The error follows from the bounded smooth Hessian of the rescaled taper in `F`. Its component along `Jq/|q|` has leading term `(-θ′/2−ω)|q|`, because `det(q,q′)=-θ′|q|²/2`. It is strictly positive for thin resonant `δ`. Thus an old orbit that intersects both boundaries there cannot coincide as a characteristic. All their material images still close in one turn by the deck and the unchanged pulled-back line field.

## Physical clock and signed legs

In the pre-shear coordinates `(s,v)` write `G(s,v)=F(s,v−q)+g−det(q′,v−q)`. At the point `(t,P₁,v)=(s+B(G),G,v)` let `ρ²=x₁²+x₂²` and `Q=ρ²+4z_ax²`. The actual density is

\[
\widehat D
=\frac{\sqrt{Q(1+B'(G)G_s)^2+G_s^2+G_U^2/\rho^2+\rho^2QG_V^2}}{Q}.
\]

The four minors of the tangent immersion into `(t,P₁,U,V)` are, up to signs, `1+B′G_s,G_s,G_U,G_V`. The first is the Jacobian of the projection onto `(t,U,V)`. At the specified reversal point `G_s=g′(s₀)`, so this Jacobian is also negative there. The original diagonal metric has entries `1,1/Q,ρ²,1/(ρ²Q)` in these coordinates. The change `(s,u)↦(s,v)` has unit determinant. The induced oriented volume therefore pulls back as `−D̂ ds∧dA`, by continuity of the outward orientation under the isotopies. The density is positive even at a reversal of the base projection. The physical field is `−X/D̂`, and positive time on either leg is `D̂|ds|` along the trajectory. [Original metric and orientation](../notes/DLP_R13_DRIVEN_FACE_ACTION_20261201.md#oriented-characteristics-and-the-old-leaves)

Pull back the chart primitive `(a-P₁)dt+λ(v)` along the two maps. Its difference from `(a-p)ds+λ(u)` is

\[
\big(-g+\tfrac12\det(q,q')\big)ds+dE,\qquad
E=\tfrac12\det(q,u)+L_B(P_1),\qquad L_B'(p)=(a-p)B'(p).
\]

This follows by expanding `λ(u+q)` and collecting the two mixed terms as `d(det(q,u)/2)`. Take `L_B=0` below the support of `B`. The shear term is globally exact on this chart. The function `E` is deck invariant. The original ambient primitive has the asserted chart representative after a local exact correction, which extends by cutoff from the compact track. The endpoint correction `dE` can be removed by the same method on the changed boundary.

Define

\[
W=F-a-\tfrac12 u\cdot\nabla_u F+g-\tfrac12\det(q,q').
\]

For every material itinerary `u(s)` and interval `[s₋,s₊]`, the signed outward action of the displayed primitive, traversed from `s₊` to `s₋`, is `∫_{s₋}^{s₊}W ds+E(s₋)−E(s₊)`. Its physical time is `∫_{s₋}^{s₊}D̂(s,u(s))ds`. Thus the signed rate in that primitive is `(W−XE)/D̂`, and in the gauge removing `dE` it is `W/D̂`. These formulas also apply to each subarc between actual footprint crossings and across any fold. One may choose the thickness with `δ⁴‖H−Y·∇H/2‖∞+δ²‖θ′‖∞≤p*/2`, taking the norm on `|Y|≤2`. Since `g≤p*` and `−det(q,q′)/2=δ² θ′(1−cos θ)/2`, this gives `W≤(5/2)p*−a<0`. Every nontrivial arc consequently has negative signed integral in this gauge. Individual arc integrals in other gauges include their respective endpoint terms.

For the halves cut at `s=ℓ/2`, each gains in the `W` integral exactly `ℓp*/16+πδ²/2`. Symmetry of the step gives the first term. Integration of `δ²(1−cos θ)dθ/2` over each half-circle gives the second. The endpoint terms of the two halves at `ℓ/2` are opposite, with `E(ℓ/2)=δu₂(ℓ/2)+L_B(P₁(ℓ/2))`, and `E=0` at the outer endpoints. This determines both physical legs without replacing their clocks by the base traversal or assuming equal elapsed times. On an annular one-turn orbit the total new action is `ℓ(p*−a)+ℓp*/8+πδ²`. On each displaced critical orbit add `ℓδ⁴H(Y_i)`. These actions are all negative for thin `δ`, and each actual period is the integral of `D̂` along its own full material turn.

## Section wall and the whole-boundary obstruction

The pre-shear wall `v=q+Rn` gives a second calculation of the signed transverse coefficient. Its height is `G=F_b+g−Rdet(q′,n)`, where `F_b=p*−μR²/δ²` and `n` is the radial unit outward normal centered at `q`. The weight in the wall formula is `v·n=R+q·n`. Since `∫n_i n_j dθ=πδ_{ij}`, its sectional normalized integral is

\[
\frac1{2A}\oint G(v\cdot n)\,d\sigma
=F_b+g+\tfrac12\det(q,q').
\]

The sectional mean of `G` increases by `g`. Consequently twice the mean less the wall integral adds `g−det(q,q′)/2` to the old action numerator, the same sign and coefficient as the primitive computation. As a further check, for `r=|q|/R>1` the wall's normalized negative radial weight is `(√(r²−1)−arccos(1/r))/π`. Integrating the negative weight over the arc centered opposite `q` gives this value. The negative weight vanishes for `r≤1`. The two isotopies transport each entire filled section under the material evolution and preserve its area `A`. The wall moves by `q` in the pre-shear plane and its final embedding is the full shear image of that wall. The pre-shear graph exceeds the B15 low-height premise on the high segment. The wall calculation there is the exact divergence identity. The physical clock used for the final average is the sheared one.

The probability on the returned solid torus in material coordinates is `D̂ |ds dA|/(ℓ A〈D̂〉)`, with brackets denoting the unweighted average over the full section and one base turn. The field `X` preserves `ds dA` and is tangent to the wall. The change to physical time supplies the factor `D̂`. Integrating on all `|Y|≤2` gives `〈H〉=J_ζ/4` with `J_ζ=∫₁^{9/4}ζ(v)(1−v)(1−3v)dv`, and `H=0` on its outer wall. The old quadratic part contributes `p*−a` uniformly. Thus the exact physical mean on this probability is

\[
\frac{p_*-a+\delta^4J_\zeta/2+p_*/8+\pi\delta^2/\ell}{\langle\widehat D\rangle}<0 .
\]

The exact term contributes zero by invariance. The stricter pointwise estimate above also supplies its sign. Each physical mean uses the density on its own embedding. The positive increment of the coordinate-averaged numerator alone determines no ordering of those means.

The inner positive-density normal circle from B16 lies in the unchanged interior-disk part of the marking. The collapsed outer rim circle lies in the open band where the composite change preserves the ambient two-form. In the inherited unit-sphere marking both B16 signed coefficient curves therefore remain the same. Their directional sign test still forces optimized normalized Hopf error one with no finite-scale minimizer in that marking. This argument uses the two curves and imposes no formula on the new whole-ball means. [B16 sign calculation](../notes/DLP_R13_EXTENDED_DISK_AND_MOMENTS_20261201.md)

Every primitive on the changed three-sphere differs from the physical primitive by an exact form. The returned probability annihilates `Kf` and gives a strictly negative upper bound on the least invariant mean, on the minimum time-averaged action at every common positive physical horizon, and on every Appendix E harmonic-gauge optimum. This excludes a strictly positive all-boundary primitive for this marked B17 ball in its true physical clock, including one obtained from a positive reference by a valid strict-sign transfer estimate. The native signed pole still requires its own enclosing input. [Appendix E](../manuscript/quaternionic_boundary_potentials.tex)

## Post-comparison with the production marking

The E50 production marking realizes the same tracked map by separate transverse and height flows. On the enlarged original disk, `|u|≤17δ/32` gives `|F/p*−1|≤(17/32)²/4+1/32<1/8`. The translation holds height fixed and stays at transverse radius at most `81δ/32<4δ`. The height flow holds that translated point fixed and has height increment `g−det(q′,u)`. The bound `5δ‖q′‖∞<p*/16` and `0≤g≤p*` confine its entire path to `13p*/16<p<35p*/16`. Both paths therefore have strict clearance in E50's unit-cutoff plateau, even on the enlarged disk. They give the claimed formula on an open neighborhood of the track. At intermediate times of either flow the form on a fixed material section is still `dA`. The cut-off shear also preserves this section area and has inverse at fixed height and transverse position. The ambient flows preserve orientation and transport the two-sided marking on the entire original ball, including the rounding and attachment in their support. The compact side and the outward orientation thus come from the original ball marking.

At `s=3ℓ/8`, the old heights lie below the shear support and `q′=g=0`. The inverse height step is the identity on this slice. For every old footprint point, the inverse transverse segment `v−τq` lies at radius at most `5δ/2` at that fixed old height and hence stays on the plateau. Its endpoint has radius at least `3δ/2`, beyond the old normal radius `δ`. The negative-axis chart clearance excludes any other sheet at the endpoint. The old footprint therefore misses the entire new boundary on this slice, which removes a segment of each old tracked one-turn orbit as an ambient curve. Their material images retain the closed returns and the signed action computed above. [E50 production marking](../notes/DLP_B17_FOLDED_DISK_20261201.md#the-compact-side-and-the-fold)

E52 non-author post-comparison, 1 December 2026.
