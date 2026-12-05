# CET-E08a r1 · Round transfer on a signed two-merge face

5 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Bounded E reader configured `gpt-6.2-sol` / `ultra`. Independent serving telemetry is unavailable. The two project source passages are at baseline `909f3d2226d1af1aeb615a6ca3e47133a654603e`. The frozen issue is a working-tree input with Git blob `927970b7b2cdccc5acfe61f1662064ba5bed9916`. This is a written check of one face and one cube argument. [Frozen issue](28_OPERATOR_COHOMOLOGY_FREEZE.md) · [Sole register](../REGISTER.md)

**Result.** Two disjointly supported smooth probes give a nonzero square for the direction-constant coefficient maps on the standard round sphere. The two unsigned paths already differ on vertex cohomology. Flat invertible coefficient maps on a single cube are equivalent by vertex isomorphisms to constant coefficients.

## The round probes

Work on the oriented Riemannian round \(S^4\) with a point removed, in the orientation-corrected stereographic chart and the constant orthonormal Euclidean chiral frames of ZERO. The real Hilbert spaces \(H_-=L^2(\Lambda^-)\) and \(H_+=L^2(\Lambda^+)\) identify with the flat spaces because the star and \(L^2\) pairing on two-forms are conformally invariant in dimension four. POLE gives the surjective isometry \(T:H_-\to H_+\) in the convention \(T(d^-a)=d^+a\). The off-diagonal kernel in ZERO is \(K(z)=-2T(z)/(\pi^2|z|^4)\), with \(T(z)\) the orthogonal matrix obtained by evaluating the displayed multiplier at \(z\ne0\). In particular \(K(z)\) is smooth and invertible away from zero. [POLE §2](../../../../investigations-2/01_chiral_transfer_and_pole_forms/manuscript/chiral_transfer_and_pole_forms.tex#L97) · [ZERO §3](../../../../investigations-2/02_zero_circles/manuscript/zero_circles_of_self_dual_pole_forms.tex#L173)

Choose centers \(y_0\ne x_0\), a constant unit negative-chiral coefficient \(a\), and \(b=K(x_0-y_0)a/|K(x_0-y_0)a|\) in the positive frame. On sufficiently small disjoint balls \(U\ni y_0\) and \(V\ni x_0\), \(\langle b,K(x-y)a\rangle>0\) whenever \(x\in V\) and \(y\in U\). Take nonnegative \(L^2\)-unit smooth bump functions \(f,g\) compactly supported in \(U,V\) and set \(u=fa\), \(v=gb\). For \(w=T^*v\) the off-support integral gives

\[
c=\langle u,w\rangle=\langle Tu,v\rangle
 =\int_V\int_U g(x)f(y)\langle b,K(x-y)a\rangle\,dy\,dx>0.
\]

The kernel norm has a common finite upper bound \(M\) as the balls shrink about the two fixed centers. By Cauchy–Schwarz, \(c\le M|U|^{1/2}|V|^{1/2}<1\) for small enough balls. Surjectivity gives \(\|w\|=1\) and \(T^*p_vT=p_w\).

Write \(P=p_u\), \(Q=p_w\), \(A=I+P\) and \(B=I+Q\). The two coefficient maps are invertible, with inverses \(I-P/2\) and \(I-Q/2\). With \([A,B]=AB-BA\),

\[
[A,B]h=[P,Q]h=c\bigl(\langle w,h\rangle u-\langle u,h\rangle w\bigr).
\]

In the plane spanned by \(u,w\), put \(s=\sqrt{1-c^2}\) and \(e=(w-cu)/s\). The commutator takes \(u\mapsto-cs e\) and \(e\mapsto csu\) and vanishes on the orthogonal complement. It has rank two and norm \(cs>0\).

## The signed face and its homotopy obstruction

Use the ordinary even Khovanov Frobenius algebra \(\mathcal A=\mathbb R[X]/(X^2)\) with \(\deg 1=1\) and \(\deg X=-1\). Begin at three circles and choose two disjoint saddle disks, one joining the first and second circles and one joining the second and third. Each route merges to one circle. With the usual cube shifts and \(H_-\) in quantum degree zero, the common unsigned Frobenius composite is the grading-preserving map \(m^{(3)}\) given by triple multiplication. In particular \(m^{(3)}(1\otimes 1\otimes 1)=1\). [Khovanov, arXiv:math/9908171v2, §§3.3–3.4, 4.2 and 7.1](https://projecteuclid.org/journals/duke-mathematical-journal/volume-101/issue-3/A-categorification-of-the-Jones-polynomial/10.1215/S0012-7094-00-10131-7.pdf)

Use \(A\) for the coefficient map on both edges in direction 1 and \(B\) on both in direction 2. At \(x=(x_1,x_2)\), take signs \(+1\) for a direction-1 edge and \((-1)^{x_1}\) for a direction-2 edge. The path through \(10\) contributes \(-m^{(3)}\otimes BA\) and the path through \(01\) contributes \(m^{(3)}\otimes AB\). The square of their signed edge sum is therefore

\[
(d^2)_{00,11}=m^{(3)}\otimes[A,B],\qquad
(d^2)_{00,11}(1^{\otimes3}\otimes u)=-cs\,1\otimes e\ne0.
\]

For the first homotopy-coherence condition, view the fixed vertex spaces as cochain complexes in internal degree zero with zero differential. A face filler \(h\) of internal degree \(-1\) would have to satisfy \(F_{01}-F_{10}=d_{11}h+h d_{00}\), where \(F_{01}\) and \(F_{10}\) are the unsigned path maps and \(d_x\) is the internal vertex differential. Their difference induces the same displayed nonzero map on vertex cohomology. This violates the necessary condition for a chain homotopy with the edge maps and vertex complexes fixed.

## Flat invertible coefficients on one cube

Suppose each unsigned coefficient edge \(L_{x,i}:H_x\to H_{x+e_i}\) is an isomorphism and all elementary squares commute. For each vertex \(x\), let \(G_x:H_0\to H_x\) be the composite along a monotone path from the minimum \(0\) to \(x\). Any two such paths are orderings of the same coordinates. Adjacent swaps relate the orderings, and each interchange leaves the composite equal by a square relation. Hence \(G_x\) is well defined. Appending an edge gives \(L_{x,i}G_x=G_{x+e_i}\), so

\[
G_{x+e_i}^{-1}L_{x,i}G_x=I_{H_0}.
\]

The vertex identifications on the tensor product carry a flatly repaired cube to the ordinary signed cube tensored with \(H_0\). On the tested face, replacing the direction-2 coefficient \(B\) at \(10\) by \(ABA^{-1}\) is one invertible repair, since both paths then carry \(AB\). The original defect is preserved up to invertible left and right factors under changes of basis, so such changes alone cannot repair the original face.

**Disposition.** Return to CET-B09 at the nonzero round square. The calculation uses the common POLE and ZERO transfer and ordinary signed Frobenius maps. It independently checks probe selection, the commutator, the witness and the cube argument. The failure concerns this fixed rank-one prescription with zero internal vertex differentials. The trivialization assumes invertibility, strict unsigned commuting squares and unrestricted vertex coefficient identifications on a single cube. Compatibility among cubes or with additional marking data would require separate hypotheses. The packet generated no numerical run, external message, child activation or named classification.
