# Scalar spherical resolution for the A1 model

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead retained, actual serving settings unavailable. Baseline `fa369bf7490a7ba00ac8cf7dbd36f5c47cc7d561` with the reviewed conformal work. This mathematical derivation gives the scalar supplier used by the conditional Lean theorem. It specializes §2 of [the scientific A1 note](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md). The [B02 decision](../brainstorm/notes/B02_WEIGHTED_GAUGE_OPERATOR_20261129.md) fixes the first-order operator and measure.

Let $u:\mathbb R^4\setminus\{0\}\to\mathbb C$ have harmonic real and imaginary parts. Suppose $u(tx)=t^qu(x)$ for every real $t>0$, nonzero $x$ and fixed $q\in\mathbb C$, and that $u$ has a nonzero value off the origin. Its restriction $v$ to $S^3$ is nonzero. With the nonnegative spherical Laplacian $L=-\Delta_{S^3}$, the polar-coordinate formula gives $Lv=q(q+2)v$. Indeed the two radial terms in the usual Euclidean Laplacian are $\partial_r^2+(3/r)\partial_r$. Applied to $r^q$ they give $q(q+2)r^{q-2}$. Negating the full Euclidean Laplacian preserves its null equation.

The same calculation for a homogeneous harmonic polynomial $H_m$ of degree $m$ gives $LH_m=m(m+2)H_m$ on $S^3$. The restrictions of such polynomials span a dense subspace of $L^2(S^3)$. To see this, decompose any homogeneous polynomial $P_n$ inductively. First decompose $\Delta P_n$ into terms $|x|^{2j}H_m$. Each has a polynomial antiderivative for the Laplacian since
\[
\Delta\bigl(|x|^{2j+2}H_m\bigr)=4(j+1)(m+j+2)|x|^{2j}H_m .
\]
Subtract the resulting polynomial from $P_n$ to leave a homogeneous harmonic polynomial of degree $n$. Constants and linear polynomials start the induction. Upon restriction all radial factors equal one. Coordinate polynomials separate points, contain constants and are closed under conjugation. Stone–Weierstrass gives uniform density on $S^3$, and continuous functions are dense for its finite smooth volume of full support.

A nonzero $v$ therefore pairs nontrivially with some $H_m$. Integration by parts on the closed sphere, taking the pairing linear in $v$, gives
\[
 (q(q+2)-m(m+2))\int_{S^3}v\,\overline{H_m}=0 .
\]
If $m=0$, integration by parts against $v$ gives $\int_{S^3}|\nabla v|^2=0$, so $v$ is constant by connectedness. This gives both clauses of the scalar hypothesis at the tested complex exponent.

Apply the checked first-order implication componentwise to a complex homogeneous null field of $D_0$. In the open strip any nonzero coefficient has $q=-2$ and equals $|x|^{-2}$ times its fixed sphere value. The first row of $D_0$ then forces the whole vector to vanish. Explicit nonzero null fields realize the two endpoints. The open interval is therefore root-free at the mathematical level. The Lean proof takes the scalar result above as a premise. Formal closure requires the polar Laplacian, polynomial restrictions, density and spherical integration by parts for these exact hypotheses. [Lean scalar supplier and strip theorem](../../../SmoothPoincare/MasterTwo/WeightedIndicialStrip.lean)

The end pencil is one input to the global weighted problem. Fredholmness on the completed spaces, adjoint regularity and the two midpoint vanishing arguments are separate obligations. [Lockhart–McOwen, Theorem 6.2 and Lemma 7.1](https://www.numdam.org/item/ASNSP_1985_4_12_3_409_0.pdf#page=27)
