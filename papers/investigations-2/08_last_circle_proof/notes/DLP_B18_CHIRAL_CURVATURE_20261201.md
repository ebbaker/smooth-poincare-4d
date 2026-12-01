# DLP-E34 · Positive spin curvature on the translated Gerig collar

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving model variant and effort unavailable. Base revision `d59b9740a3b5`. This is the producer's local calculation for the working-tree [R17 issuance](../research-progress/02_DIRAC_LIOUVILLE_PRIMITIVES.md#r17--b18-curvature-test-issued-1-december-2026) and [B18 handoff](../continuation-notes/02_DIRAC_LIOUVILLE_B18_QUATERNIONIC_20261201.md) (`bc499de603d4`). Inputs are the [R01 request](../research-progress/handoffs/DLP_R01_REQUEST_20261201.md) (`ff42afbf4ef3`), [marked Gerig pair](TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres) (`e6edd1af3b87`), and [E01b bracket calculation](DLP_CORE_BRACKETS_20261201.md) (`e6ee37b5afc1`). Hashes are SHA-256 prefixes for the input files.

The Levi-Civita connection on \(S^+\) has nonzero exterior \((0,2)\) curvature on an open part of the actual exterior \(H_+\) collar where the Nijenhuis image has growth \((2,3,4)\). On the unchanged plateau this curvature is determined by scalar curvature. The scalar curvature is strictly negative on the real \(W\) axis, including the lower boundary point, and its nonzero locus is open and dense in the connected zero-free plateau.

## Marking and conventions

Write \(Z=x+iy,\ W=u+iv\), \(Q=x^2+y^2+u^2+v^2\), with the complex coordinate orientation and Euclidean metric \(g_0\) in these scaled coordinates. On \(Q<2\) the marked radial cutoff and all its derivatives vanish. The physical form on this plateau is
\[
\begin{gathered}
 \omega=P\bigl[f(dx\wedge dy+du\wedge dv)+r(dx\wedge du-dy\wedge dv)
                 -s(dx\wedge dv+dy\wedge du)\bigr],\\
 f=|Z|^2-|W|^2-1,\qquad
 r+is=i(\lambda W-\bar Z\bar W),\qquad
 \lambda=2^{80},\qquad P=\kappa\epsilon^2=2^{-200}.
\end{gathered}
\]
The original form, outward orientation and physical clock are the R01 data. The underlying birth model and start of the matching are those of [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938v3#page=3) and [Taubes, §2, (2.5)–(2.7)](https://doi.org/10.4310/MRL.2006.V13.N4.A6).

Put \(S=f^2+r^2+s^2\) and \(U=\{Q<2,\ S>0\}\). For \(A\) defined by \(g_0(A\,\cdot,\cdot)=\omega/P\) one has \(J=A/\sqrt S\) and
\[
\widehat g=e^{2\phi}g_0,\qquad
e^{2\phi}=P\sqrt S,\qquad \phi=\tfrac12\log P+\tfrac14\log S .
\]
The conformal coordinate frame \(E_i=e^{-\phi}e_i\), with \(e_i\) in the order \(x,y,u,v\), determines the prescribed spin frame on \(S^+\) up to a constant sign. Take \(c(E_i)^2=-1\) and the positive chirality on which self-dual two-forms act, so \(c(E_0)c(E_1)c(E_2)c(E_3)=-I\) on \(S^+\). Let \(c_+\) be Clifford multiplication on that block, extended complex linearly from two-forms, with \(c(E^i\wedge E^j)=c(E_i)c(E_j)\) for \(i<j\). The flat end retains its prescribed parallel frame and \(F_B=0\) there. The frame transition acts by conjugation on curvature and preserves its vanishing locus. [Atiyah–Hitchin–Singer, §1, pp. 427–429](https://doi.org/10.1098/rspa.1978.0143)

## Exterior type projection of the spin curvature

Use \(R(X,Y)=[\nabla_X,\nabla_Y]-\nabla_{[X,Y]}\) and the curvature operator with
\[
\langle\mathcal R((X\wedge Y)^\flat),(Z_1\wedge Z_2)^\flat\rangle
  =\langle R(X,Y)Z_2,Z_1\rangle_{\widehat g}.
\]
The flats and pairings use \(\widehat g\), extended complex bilinearly. The operator is \(K I\) in constant sectional curvature \(K\). The skew generator taking \(E_i\) to \(E_j\) and \(E_j\) to \(-E_i\) acts on spinors by \(\tfrac12 c(E_i)c(E_j)\). Thus
\[
F_B(X,Y)
 =\tfrac12\sum_{i<j}\langle R(X,Y)E_i,E_j\rangle_{\widehat g}
                \left.c(E_i)c(E_j)\right|_{S^+}
 =-\tfrac12 c_+\bigl(\pi_+\mathcal R((X\wedge Y)^\flat)\bigr).
\tag{1}
\]
Here \(\pi_+\) acts on the value of the curvature operator, and anti-self-dual forms act trivially on \(S^+\). The three self-dual generators \(E^{01}+E^{23}, E^{02}-E^{13}, E^{03}+E^{12}\) act by \(2c(E_0)c(E_j)\) for \(j=1,2,3\), respectively, where \(E^{ij}=E^i\wedge E^j\). These give a basis of the imaginary quaternion action. In particular \(c_+\) is injective on the complexification of \(\Lambda^+\). [Atiyah–Hitchin–Singer, §1, (1.1) and the half-spin identification](https://doi.org/10.1098/rspa.1978.0143)

For \(V,W\in T^{0,1}_J\) the two-form \((V\wedge W)^\flat\) is self-dual. To see the relevant sign, take an oriented \(J\)-unitary real frame \(X,JX,Y,JY\) and the \((0,1)\) vectors \(X+iJX,Y+iJY\). Their wedge has real and imaginary parts in the two self-dual mixed planes \(E^{02}-E^{13}\) and \(E^{03}+E^{12}\) in that frame. Therefore the only curvature block entering (1) is \(\pi_+\mathcal R|_{\Lambda^+}\). The Weyl tensor vanishes for this conformal metric and the block equals \(\mathrm{Scal}_{\widehat g} I/12\). Equivalently, inserting the conformal Christoffel symbols \(\Gamma^k{}_{ij}=\delta^k_i\phi_j+\delta^k_j\phi_i-\delta_{ij}\phi^k\) gives the Euclidean Schouten matrix
\[
 C=-\mathrm{Hess}_0\phi+d\phi\otimes d\phi-\tfrac12|d\phi|_0^2 g_0 .
\]
In an oriented orthonormal frame obtained from a Euclidean eigenframe of \(C\) by the conformal scaling, the curvature operator has eigenvalues \(e^{-2\phi}(C_i+C_j)\) on the coordinate two-planes. Pairing complementary planes in each self-dual basis vector gives \(e^{-2\phi}\operatorname{tr}_0 C/2\) on the self-dual block. The scalar curvature is \(6e^{-2\phi}\operatorname{tr}_0 C\). This also identifies where the trace-free Ricci terms drop out of (1) for the specified exterior type. [Atiyah–Hitchin–Singer, §1, (1.1), p. 427](https://doi.org/10.1098/rspa.1978.0143)

The resulting formula on all of \(U\) is
\[
\boxed{\quad F_B^{0,2}(V,W)
  =-\frac{\mathrm{Scal}_{\widehat g}}{24}\,
     c_+\bigl((V\wedge W)^{\flat_{\widehat g}}\bigr),
 \qquad V,W\in T^{0,1}_J.\quad}
\tag{2}
\]
The sign of the central curvature is fixed by the R01 line connection \(d-i\alpha\). The combined curvature is \(F_{\mathbb A}=F_B-i\omega I_2\), with \(\tfrac i2\operatorname{tr}F_{\mathbb A}=\omega\). Its exterior \((0,2)\) component is (2) because \(\omega=\widehat g(J\,\cdot,\cdot)\) has type \((1,1)\). [Central line convention](../brainstorm/notes/QUATERNIONIC_CONNECTION_AND_POLE_TRIPLE_20261201.md#one-prescribed-real-form-and-a-rotating-spinor-direction)

## Exact scalar witness and the collar overlap

With \(\Delta_0=\sum_i\partial_i^2\), equation (3) below follows by taking the trace of the conformal Schouten matrix
\[
\mathrm{Scal}_{\widehat g}
 =-6e^{-2\phi}(\Delta_0\phi+|d\phi|_0^2)
 =-\frac{3}{2P S^{5/2}}
          \left(S\Delta_0 S-\tfrac34|dS|_0^2\right).
\tag{3}
\]
For the exact axis calculation put \(a_0=x^2+y^2,\ b_0=u^2+v^2,\ L=\lambda^2\). Expanding the polynomials gives
\[
 S=(a_0-b_0-1)^2+(L+a_0)b_0+2\lambda[x(v^2-u^2)+2yuv],
 \qquad \Delta_0S=4L+12Q.
\]
The term in square brackets is harmonic. At \(Z=0,\ W=u\in\mathbb R\) with \(t=u^2<2\) the full ambient jet used in (3) has
\[
 S=t^2+(L+2)t+1,\qquad
 dS=-2\lambda t\,dx+2u(L+2+2t)\,du .
\]
Here the \(dx\) derivative is taken before restriction to the axis. Substituting gives the exact identity
\[
\begin{split}
 S\Delta_0 S-\tfrac34|dS|_0^2
 &=4(L+3t)\bigl[t^2+(L+2)t+1\bigr]
     -3\bigl[Lt^2+t(L+2+2t)^2\bigr]\\
 &=L\bigl[(t-2)^2+Lt\bigr]>0 .
\end{split}
\tag{4}
\]
Thus \(\mathrm{Scal}_{\widehat g}<0\) at each such axis point. At the origin \(S=1\), and (3)–(4) give \(\mathrm{Scal}_{\widehat g}=-6\lambda^2/P\), an exact witness in \(U\). For example \(J(0)=-J_{\mathbb C^2}\), so the pair \(V=E_0-iE_1,\ W=E_2-iE_3\) there gives
\[
 F_B^{0,2}(V,W)
   =\frac{\lambda^2}{4P}\,c_+\bigl(E^{02}-E^{13}-i(E^{03}+E^{12})\bigr)
   \ne0.
\]

For the physical boundary write \(\rho_+=\sqrt{2+h_+}\). The frozen displacement satisfies \(0<d<1/256\) and \(0<h_+<2d^2\). The actual lower point \(q=(0,d-\rho_+)\) in complex coordinates has \(W\ne0\) and
\[
 Q(q)=2+h_++d^2-2d\rho_+<2+3d^2-2\sqrt 2\,d<2 .
\]
Equation (4) is therefore an exact witness at \(q\), evaluated with the physical scaling. By continuity a neighborhood of \(q\) in \(U\) has strictly negative scalar curvature. Every exterior open collar of \(H_+\) near \(q\) contains an ambient-open subset of this neighborhood. E01b gives a polynomial determinant \(D\) nonzero at \((0,0,1,0)\), so its nonzero locus meets this subset in a nonempty open set. On that set (2) is nonzero and the Nijenhuis image has growth \((2,3,4)\). This conclusion requires no numerical value of the frozen dyadic displacement. [Marked spheres](TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres) · [E01b determinant and collar overlap](DLP_CORE_BRACKETS_20261201.md#where-the-actual-collars-meet-the-obstruction)

There is also an analytic route from the origin witness. The excluded set in \(Q<2\) is \(W=0,\ |Z|=1\), so \(U\) is connected. For \(W\ne0\) one can first shrink \(Z\) to zero and then move in the punctured \(W\) disk, while an allowed point with \(W=0\) can first move a short distance off that plane. Equation (3) is real analytic on \(U\). Its nonzero value at the origin ensures that its nonzero set is dense as well as open, and by (2) it is precisely the nonzero locus of the exterior curvature tensor under study. Its intersection with \(D\ne0\) is therefore dense and open in every ambient-open plateau overlap of the collar. The calculation is confined to the zero-free plateau and the separately calibrated flat end.
