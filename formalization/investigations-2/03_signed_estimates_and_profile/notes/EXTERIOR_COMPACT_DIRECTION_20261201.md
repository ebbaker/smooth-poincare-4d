# An exterior test direction on the original B08 trial

1 December 2026, UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance on `6945e9e9c890f5326ae83daf277f01591caeb7c4`. Actual serving model and effort are unavailable. This written calculation uses the original smooth oriented Riemannian minus Miller–Schupp puncture $X$, the marked metric $h$, the unit negative-chiral input $u_1=(dy^{12}-dy^{34})/\sqrt2$ in the compact frame, the original trial $A$, and the same weighted correction $b_0$ at $-3/2$. [Original trial and exterior patch](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md) · [First-cap observation](LOCALIZED_OBSERVATION_20261201.md)

## A signed physical pairing on a fixed exterior patch

Use the original exterior patch $J$ where $A$ is the chordal primitive and the planar cutoff is one. The two angles $\theta,\psi$ have period $2\pi$, and the patch has $3/32<\rho<1/8$ and $1/12<\phi<1/8$. It avoids the attaching tubes and the pole blend. The disk-first product metric is $g=d\rho^2+\rho^2d\theta^2+d\phi^2+\sin^2\!\phi\,d\psi^2$. Put $s=\rho^2$, $z=1-\cos\phi$, and $\Delta=s+2z$. The trial there is

$$
A=\frac{s\,d\theta-\sin^2\!\phi\,d\psi}{2\sqrt2\,\Delta^2}.
$$

Take the codifferential to be the formal adjoint of $d$. For $F=dA$, the formula $(\delta_gF)_j=-g_{jk}(\det g)^{-1/2}\partial_i((\det g)^{1/2}F^{ik})$ gives

$$
(\delta_g dA)(\partial_\theta)
 =-\bigl(\partial_\rho^2-\rho^{-1}\partial_\rho+\partial_\phi^2+\cot\phi\,\partial_\phi\bigr)A_\theta.
$$

In $(s,z)$ the two operators are $4s\partial_s^2$ and $(2z-z^2)\partial_z^2+2(1-z)\partial_z$. For $s\Delta^{-2}$, the second $s$ derivative is $-4\Delta^{-3}+6s\Delta^{-4}$, the second $z$ derivative is $24s\Delta^{-4}$, and the first $z$ derivative is $-4s\Delta^{-3}$. Thus

$$
(\delta_gdA)(\partial_\theta)=-2\sqrt2\,\frac{sz(s-z)}{\Delta^4}<0.
$$

In fact $0<z\le\phi^2/2\le1/128$ and $s\ge9/1024$. From $h=e^{2u}g$ on $J$ we have $\delta_hdA=e^{-2u}\delta_gdA$. In dimension four the star on two-forms is conformally invariant and the star on three-forms scales by $e^{-2u}$. [Original exterior data and metric](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md#allowing-arbitrary-changes-inside-the-outer-trace)

Put $\jmath(x)=e^{-1/x}$ for $x>0$ and zero otherwise. Use the bump and potential

$$
\chi(\rho,\phi)=\jmath\bigl((\rho-7/64)(15/128-\rho)\bigr)
                 \jmath\bigl((\phi-3/32)(7/64-\phi)\bigr),\qquad D=-\chi\,d\theta.
$$

The support lies strictly inside $J$ and away from the angular axes. The invariant $d\theta$ times this bump extends by zero to a smooth compactly supported potential. Set $r=P_h^-dA$ and $v_D^\pm=P_h^\pm dD$. Since $d(dA)=0$, we have $\delta_h(*_h dA)=0$ and $\delta_h r=\tfrac12\delta_hdA$. Compact integration by parts gives

$$
\begin{aligned}
I_D&=\langle r,v_D^-\rangle_{L^2(h)}
 =\tfrac12\int_X\langle\delta_hdA,D\rangle_h\,dV_h
 =\tfrac12\int_J\langle\delta_gdA,D\rangle_g\,dV_g\\
 &=4\sqrt2\pi^2\int \chi(\rho,\phi)
       \frac{z(s-z)}{\Delta^4}\rho\sin\phi\,d\rho\,d\phi>0.
\end{aligned}
$$

The inverse metric on one-forms contributes another factor $e^{-2u}$, canceled with the first factor by $dV_h=e^{4u}dV_g$. The same sign follows for $D=\chi\delta_hdA$ by integrating $\tfrac12\chi|\delta_hdA|_h^2$. These integrations by parts use a compact test. The original $r$ has finite physical norm $E$. The positive pairing gives $N_D=\|v_D^-\|_2=\|v_D^+\|_2>0$, where equality uses compact Stokes for $D\wedge dD$. [Finite residual norm on the actual end](../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md#a-finite-energy-comparison-on-the-actual-end) · [Compact physical polarization](../../../SmoothPoincare/MasterTwo/FirstCapLocalizedObservation.lean)

The weighted correction supplies a coordinate-independent existence check. If $\delta_hdA=0$, compact integration by parts would give $\langle r,d(\chi_Tb_0)\rangle=0$ for the original radial cutoff $\chi_T$, one through $T$ and zero after $2T$. The original decay makes $db_0$ square integrable. The annular volume $O(T^4)$, $d\chi_T=O(T^{-1})$, and $b_0=O(T^{-3/2})$ give $\|d\chi_T\wedge b_0\|_2=O(T^{-1/2})$. Thus $d(\chi_Tb_0)\to db_0$ in physical $L^2$ and the limiting pairing is $-E^2$, since $P_h^-db_0=-r$. This contradicts the positive original energy. [Original weighted decay and compact cutoff](../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md#a-finite-energy-comparison-on-the-actual-end)

## Joint projection and the sign of its centre

Let $C$ be the prior cap-supported potential, $v_C^\pm=P_h^\pm dC$, and $N_C=\|v_C^+\|_2$. For the original trial $B=0$, $R=Lu_1-P_h^+dA=P_h^+db_0$. At any centre $(\zeta,n)$ of either closed first-cap face, write $K$ for its retained two-form kernel in physical $L^2$ with norm $C_*$. Polarized Stokes and the disjoint supports give

$$
\langle v_C^+,R\rangle=0,\quad
\langle v_D^+,R\rangle=-I_D,\quad
\langle v_C^+,K\rangle=q,\quad
\langle v_D^+,K\rangle=0,\quad
\langle v_C^+,v_D^+\rangle=0,
$$

where $q=\sqrt2 e^{\sqrt2\zeta_1}(p_0\cdot n)>0$ on both closed faces and their shared corner. Projection onto their span leaves centre zero and radius

$$
\sqrt{E^2-I_D^2/N_D^2}\,\sqrt{C_*^2-q^2/N_C^2}.
$$

The part of $J$ with $\rho<7/64$ is disjoint from the exterior test. The original B08 diagonal coefficient has magnitude at least $12/25$ there in the product metric. Conformal invariance of the squared two-form norm times volume and $\sin\phi\ge9\phi/10$ give the explicit lower energy

$$
\epsilon=\left(\frac{12}{25}\right)^2\frac{9\pi^2}{10}
 \left[\left(\frac7{64}\right)^2-\left(\frac3{32}\right)^2\right]
 \left[\left(\frac18\right)^2-\left(\frac1{12}\right)^2\right]>0.
$$

Consequently $I_D^2\le(E^2-\epsilon)N_D^2$. The second projected factor is strictly positive as well. For each centre $K$ vanishes outside its base support disk on an open subset of the flat cap where $v_C^+$ has nonzero scalar projection. Since $q>0$, $K$ is nonzero and cannot be a multiple of $v_C^+$. The joint radius is strictly smaller at every point of both closed faces than the radius using $C$ alone. [B08 exterior diagonal coefficient](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md#allowing-arbitrary-changes-inside-the-outer-trace) · [Cap direction, both faces, and tail](LOCALIZED_OBSERVATION_20261201.md)

For the changed trial $A+tC+aD$ the trial observation is $tq$, and the residual pairings with $v_C^+,v_D^+$ are $-tN_C^2$ and $-I_D-aN_D^2$. Projection onto both cancels $tq$ and leaves the same complementary components. The physical negative residual squared is $E^2+t^2N_C^2+2aI_D+a^2N_D^2$. For $t=0$ and $a=-I_D/N_D^2$ the squared global defect decreases by $I_D^2/N_D^2$. The cap centre is zero and is evaluated exactly across both closed faces and their corner. The discarded-mode bound uses the original $E<1.5\cdot10^9$ for the fixed true field and retains the strict $1/256$ allowance. [Interpolation, physical trial, and tail](FIRST_CAP_RESIDUAL_MEASUREMENT_20261130.md)

For a single mixed direction $v=u v_C^++t v_D^+$ with $N=\|v\|>0$ and $B=0$, its pairings are $p=-tI_D$ and $q_v=u q$. The projected centre is $m=pq_v/N^2$ and the projected radius is $d=(E^2-p^2/N^2)^{1/2}(C_*^2-q_v^2/N^2)^{1/2}$. The energy off the exterior support gives

$$
d^2-m^2
 =E^2 C_*^2-\frac{C_*^2p^2+E^2 q_v^2}{N^2}
 \ge \frac{C_*^2\epsilon\,t^2N_D^2}{N^2}.
$$

If $t\ne0$, this is strictly positive on both closed faces and their corner. For $t=0$ the centre is zero and the strictly positive cap projection factor gives the same strict crossing of zero.

## Arbitrary mixtures of separated directions

The obstruction extends to a finite span $S=S_C\oplus S_D$ of such compact directions. Take cap directions supported where $A=0$, with disjoint support from the exterior directions, and take exterior directions supported outside the first-cap observation region. For the original trial $R\perp S_C$ and $K\perp S_D$. For a trial change within the span of these potentials, write $R_B$ for the new residual and $T_B$ for the trial observation. Then $T_B+\langle P_SK,P_SR_B\rangle=0$ at every centre. For any subspace $W\subset S$, put $U=S\cap W^\perp$ and $m=T_B+\langle P_WK,P_WR_B\rangle$. Orthogonality gives $\langle P_UK,P_UR_B\rangle=-m$. The projected Cauchy–Schwarz radius for $W$ satisfies

$$
\begin{aligned}
\|P_{W^\perp}K\|\,\|P_{W^\perp}R_B\|
&\ge \|P_UK\|\,\|P_UR_B\|+\|P_{S^\perp}K\|\,\|P_{S^\perp}R_B\|\\
&\ge |m|+\|P_{S^\perp}K\|\,\|P_{S^\perp}R_B\|.
\end{aligned}
$$

The first inequality is Cauchy–Schwarz on the pairs of norms of the orthogonal components. Any computed centre from a partial projection is covered by the unresolved component inside $S$. The full separated projection gives the tightest bound from this estimate. The actual retained scalar sign and clearance at its zeros remain open.
