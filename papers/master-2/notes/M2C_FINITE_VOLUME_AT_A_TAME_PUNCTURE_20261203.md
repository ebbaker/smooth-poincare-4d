# Finite symplectic volume at a tame puncture

3 December 2026. Written for Edward B. Baker III with OpenAI Codex assistance, master-2 lead selected Astra/ultra. The runtime identifies the GPT-6 family. Independently observed serving variant and effective effort are unavailable. Checkout `e245e5423dde`. [Register R04](../research-progress/02_PROGRESS.md) and [TAM E30](../../investigations-2/10_tame_structures_and_punctures/reviews/E30_FINITE_ENERGY_ACTION_20261202.md). This derivation concerns a smooth real four-ball with its complex orientation and an auxiliary positive-definite metric. No integrability of the almost complex structure is assumed.

The [2 December master note](../brainstorm/notes/04_TAME_PUNCTURES_FINITE_VOLUME_AND_THE_NATIVE_GERM_20261202.md) already proves the equivalence below, includes an unbounded-gauge example and analyzes the signed radial construction. R04 supplies a separate cutoff proof and routes that earlier result to the TAM owner.

## Local statement

Fix a smooth positive almost complex structure \(J\) across the centre of a coordinate ball. On a punctured neighborhood including the wall let \(A\) be a smooth real one-form and let \(F=dA\) strictly tame this same \(J\). Orient the spheres as boundaries of the balls, and write \(h(r)=\int_{S_r} A\wedge F\), without a factor of one half. If \(\inf_{0<r<R}h(r)>-\infty\), the positive Hermitian part of \(F\) has integrable trace, its anti-invariant part is square integrable, and its locally integrable coefficient extension is distributionally closed. Thus for every sufficiently small prescribed neighborhood of the centre there is a smooth strictly taming exact replacement whose primitive agrees with \(A\) outside that neighborhood, by TAM E30.

In fact the following three conditions are equivalent on this fixed germ: finite \(\int_{B_R^*} F\wedge F\), bounded-below \(h\) near zero, and such relative repairs in arbitrarily small neighborhoods. The first two are equivalent by Stokes. For necessity of the second from repairs, at every sufficiently small \(s\) use a repair inside a smaller ball. Its smooth positive square integrates over \(B_s\) to \(h(s)>0\). A different repair may be used at each radius. In particular a single observed nonpositive outward helicity at a radius in the fixed tame ball forces infinite volume toward the centre. This statement allows relative replacement of the original singular form.

## The trace estimate

Take linear coordinates adapted to \(J(0)\), set \(s=|x|^2\), and define \(d^c_Js=-ds\circ J\). Choose a smooth \(J\)-Hermitian metric Euclidean at zero. Write \(F=H+B\) in its invariant and anti-invariant parts. In a unitary basis \(H\) has two positive eigenvalues \(\lambda_1,\lambda_2\), and set \(\tau=\lambda_1+\lambda_2\). In the complex orientation
\[
 F^2=(2\lambda_1\lambda_2+|B|^2)\,dV.
\]
The assumed volume bound gives \(B\in L^2\), hence \(L^1\) on the ball. This identity and its sign are also checked in [TAM E29](../../investigations-2/10_tame_structures_and_punctures/reviews/E29_SPARSE_SHELL_ENERGY_20261202.md).

Shrink to a fixed \(B_a\). The invariant part of \(D=dd^c_Js\) is uniformly positive there: at zero \(ds=0\) and \(D=4\omega_0\), where \(\omega_0(v,w)=\langle J(0)v,w\rangle\). Smoothness gives a uniform lower bound \(c>0\) relative to the metric and a uniform norm bound on all of \(D\). In a unitary frame diagonalizing \(H\), wedging with this invariant part gives \(H\wedge D\ge c\tau\,dV\). Also \(ds\wedge d^c_Js\) is semipositive and invariant, since its evaluation on \((v,Jv)\) is \(ds(v)^2+ds(Jv)^2\). Hence its wedge with \(H\) is nonnegative and its wedge with \(B\) vanishes.

Take a smooth nondecreasing \(u_\epsilon(s)\) which is zero for \(s\le\epsilon^2\), one for \(s\ge4\epsilon^2\) and has values in \([0,1]\). The smooth test one-form \(u_\epsilon d^c_Js\) is identically zero near the inner boundary. Its derivative is \(u_\epsilon D+u'_\epsilon ds\wedge d^c_Js\). Since \(dF=0\) off zero, Stokes and the two pointwise estimates give
\[
 c\!\int_{B_a\setminus B_{2\epsilon}}\!\tau\,dV
 \le \int_{S_a} F\wedge d^c_Js
        + C\!\int_{B_a^*}|B|\,dV .
\]
The right side is independent of \(\epsilon\). No estimate on a derivative of the inner cutoff is needed because its term has the favorable sign. Letting \(\epsilon\) tend to zero proves the trace bound. Only compact smooth annuli remain between this small coordinate ball and the prescribed wall.

## The point derivative

For every smooth compactly supported test one-form \(\alpha\) choose a smooth compactly supported scalar \(f\) with \(df(0)=\alpha(0)\) by multiplying a linear function by a cutoff equal to one near zero. Set \(\beta=\alpha-df\). Then \(d\beta=d\alpha\) and \(|\beta(x)|\le C_\alpha |x|\). Let \(\chi_\epsilon\) vanish on \(B_\epsilon\) and equal one off \(B_{2\epsilon}\), with \(|d\chi_\epsilon|\le C/\epsilon\). Integrating \(d(\chi_\epsilon\beta)\) against \(F\) off the point gives zero. The term with \(d\chi_\epsilon\) has absolute integral at most \(C_\alpha\int_{B_{2\epsilon}\setminus B_\epsilon}|F|\), tending to zero. The other term tends to \(\int F\wedge d\alpha\) by dominated convergence. Thus \(dF=0\) in distributions across the point. This argument uses the freedom to subtract an exact one-form from a test.

The preceding argument supplies exactly the coefficient hypotheses in E30. That result uses relative positive-current separation with a uniform positive wall action for this same \(J\), retains the old primitive on the collar, and gives a smooth taming replacement. The trace estimate alone makes no claim that mollification preserves pointwise strict taming at the centre. The singular input can, for instance, have positive limiting helicity.

## Global bearing

The proof runs on coordinate balls of the spin of the Poincaré homology sphere and of the Higman-group homology four-sphere. A smooth globally marked twice-punctured member with this finite-volume germ and an extending tamed \(J\) would repair relative to the exterior. With the prescribed standard end, the existing recognition theorem would yield a standard sphere, contradicting the nontrivial fundamental group on each control. No argument above constructs that member on any unknown smooth type. The existing signed minus residual measurements are on proper subsets of their core. Neither its symplectic volume nor a common extending tamed \(J\) has been inferred from those measurements. [Marked recognition and inputs](../research-overview/02_OVERVIEW.md) · [Signed residual data](../continuation-notes/SIGNED_N2_RESIDUAL_DISK_20261202.md) · [Local owner decision](../../investigations-2/10_tame_structures_and_punctures/continuation-notes/AFTER_ISOLATED_SHELLS_R09_20261202.md)
