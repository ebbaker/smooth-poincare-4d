# LCP-E07 · Independent replay of the exterior test

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E07 request][e07] specifies `gpt-6.2-sol` at ultra effort for a non-author reader. Actual serving model and effort are unavailable to this return. Working base `fe5ddadc2805`. Inputs are the [working E03 statement][e03], the [master density proof][density] and its [independent replay][e15], and the [marked current and orientation replay][e13]. Primary passages checked in Taubes's 1998 structure and 1999 existence papers are cited below.

**Verdict.** Replayed for one fixed marked degree-one current in its retained exact twisted tube, with a cutoff taking values in \([0,1]\). At \(s=R/4\), an admissible radius with exterior excess strictly less than \(b_\chi s^3/50\) exists if and only if the full current has one smooth weight-one collar along the same circle. Every sufficiently small radius works when the full collar exists. The estimate supplies a test on the same current. Current selection across marked preparations remains open.

## Projection and degree

Use the prepared closed, oriented Riemannian capped homotopy sphere \(Y=M\#\mathbb{CP}^2\), its self-dual form \(\bar\omega\), and a positive current \(C\) disjoint from the marked line, with total energy \(P>0\), signed meridional degree \(+1\), and boundaryless normalization proper off the zero circle \(Z\). Write \(R_0\) for the retained normal radius. On the oriented normal double cover, \(t\) has period \(2\ell\), \(N=(x^2+y^2+z^2)^{1/2}\), \(\rho^2=x^2+y^2\), \(f=\rho^2/2-z^2\), \(h=z\rho^2\) and \(\phi=\arg(x+iy)\). Here \(\ell\) is the downstairs circle length. The flat model has \(\bar\omega=dt\wedge df+d\phi\wedge dh\) and comass \(\lambda=(N^2+3z^2)^{1/2}\). The deck action is \((t,x,y,z)\mapsto(t+\ell,x,-y,-z)\). The ambient orientation orders \(dt\) before \(dx\wedge dy\wedge dz\). [Taubes 1998, (1.1)–(1.4), §1(c)][structure] · [Taubes 1999, Definition 1.1, Lemma 2.1 and §7(f)][existence] · [Marked cap, energy and signs][e13]

Let \(U=\{0<N<R_0\}\) downstairs and \(B=(\mathbb R/\ell\mathbb Z)\times(0,R_0)\) with orientation \(dt\wedge dN\). The projection \(\pi=(t\bmod\ell,N):U\to B\) is smooth. The inverse image of each compact subset of \(B\) is compact in \(U\), since the normal radii stay bounded away from both endpoints and the meridian spheres are compact. On the normalization the composed map over \(U\) is therefore proper over compact subsets of \(B\). For each compactly supported one-form on \(B\), Stokes on the normalization shows that \(\pi_\#(C|_U)\) has zero boundary in \(B\). This uses only the open tube, so no boundary terms at \(N=0\) or \(R_0\) enter.

The top-dimensional pushforward on a connected oriented cylinder is a constant multiple of its integration current. Equivalently the coefficient is the signed number of inverse images at a regular value, with the holomorphic multiplicities. At a transverse fiber, the ambient orientation is \(dt\wedge dN\) followed by the positive meridian orientation, so the sign of \((dt\wedge dN)|_{TC}\) is precisely the sign of the intersection with that oriented meridian. An equatorial sheet has positive orientation \(dt\wedge dN\) and contributes \(+1\). The full current has signed meridional degree \(+1\), hence \(\pi_\#(C|_U)=[B]\). The pushforward on the double cover gives one copy of the **length \(2\ell\)** base cylinder. The downstairs formula uses length \(\ell\); one lifted meridian maps diffeomorphically to its downstairs meridian. This orientation also agrees with the exterior truncation, whose outward normal in the domain of the current points towards decreasing \(N\) at the inner boundary. [Taubes 1998, Proposition 4.1, proof Step 1][structure] · [Exterior boundary sign][e13]

## The positive excess and its size

Orient the almost-everywhere tangent two-plane by \(\bar\omega\) and write its unit simple bivector as \(\xi\). If \(dA_C\) is flat area with multiplicity, the energy measure is \(\mu=\lambda\,dA_C\) on \(U\). Because \(dt,dN\) are orthonormal there,
\[
\lambda-N(dt\wedge dN)(\xi)\ \ge\ \lambda-N\ \ge\ 0.
\]
This yields the finite positive measure
\[
\nu=\pi_*(\mu|_U)-N\,dt\,dN
   =\pi_*\bigl[(\lambda-N(dt\wedge dN)(\xi))\,dA_C\bigr]
\]
on \(B\). The equality follows from the signed degree for compactly supported smooth scalar tests, then extends as a measure identity. The density bound \(N\le\lambda\) also controls integrability to \(N=0\), where the integration on \(B\) uses the open interval. Folds, negatively oriented projection pieces and rank-deficient projection pieces preserve the inequality. No smoothness at points of \(Z\) is needed for this measure identity.

Choose \(0<R<R_0\), a smooth \(0\le w_R(N)\le1\) equal to one for \(N\le R/2\) and zero for \(N\ge R\), and set \(s=R/4\) with \(2s<\ell/2\). Extend \(w_R\) by zero beyond the retained tube. Put
\[
B_R=\ell\int_0^R w_R(N)N\,dN,\qquad
E_R=C((1-w_R)\bar\omega),\qquad
\Delta_R=P-E_R-B_R=\int_B w_R\,d\nu.
\]
The baseline is weighted by the same \(w_R\) as the tube energy. With \(r_v(t,N)=\sqrt{d_{S^1_\ell}(t,v)^2+N^2}\), the master weight \(\chi(r_v/s)\) is defined in a single projected model ball on its support. On the base, its integral against \(N\,dt\,dN\) is computed on the Euclidean half-plane. Polar integration gives \(2s^3\int_0^\infty \chi(a)a^2\,da=(2/3)b_\chi s^3\). Since \(0\le\chi(r_v/s)\le w_R(N)\), for every \(v\in Z\) one has
\[
0\le b_\chi s^3\bigl(D_s^C(v)-2/3\bigr)=\int_B\chi(r_v/s)\,d\nu\le\Delta_R.
\]
In particular the normalized test is \(\Delta_R/(b_\chi s^3)<1/50\). One has \(1\le b_\chi\le8\), and the threshold in unnormalized units is \(b_\chi R^3/3200\). The normalization uses homogeneity of degree three and has no factor from the double cover or the number of centers. A uniform dilation of the exact tube scales \(\Delta_R\) and \(s^3\) by the same factor. [Weighted density and exact admissible scales][density]

The master monotonicity gives \(D_s^C(v)\ge D_0^C(v)\) at this admissible scale. With the meridional sign, the tangent formula is \(D_0^C=2/3+2(q_++q_-)+\sum_i\delta_i\), where each isolated cone has \(\delta_i>1/50\). Thus a strict exterior bound excludes every axial contribution and isolated cone at each center. The remaining equatorial multiplicity is one everywhere. Taubes's local-minimum criterion and regularity identify the full current near each point as one real-analytic equatorial half-sheet. The germs glue and descend on a common narrow tube to an embedded annulus along \(Z\). Conversely any exceptional point with a nontrivial tangent contribution costs at least \(b_\chi s^3(D_0^C(v)-2/3)\) in \(\Delta_R\). [Taubes 1998, Propositions 2.1, 3.2, 4.1 and 7.1][structure] · [Master gap, monopole normalization and admissible-scale monotonicity][density] · [Independent density and gap replay][e15]

## Converse for a full smooth collar

If the full current has the smooth single collar of signed degree \(+1\), its tangent along the circle is an equatorial weight-one half-plane. In a local angular chart on the lifted collar, write it as a smooth graph over \((t,\rho)\) with \(z(t,0)=z_\rho(t,0)=0\), as in Taubes's regularity statement. The angular function is smooth to \(\rho=0\) and can vary with \(t\); derivatives are bounded on a finite cover. Since \(N=\rho(1+O(\rho^2))\) and \(\partial_\rho N=1+O(\rho^2)\), use \((t,N)\) as parameters near the circle. Then \(z=O(N^2)\), \(z_N=O(N)\), \(z_t=O(N^2)\), \(h_N=O(N^3)\), and \(h_t=O(N^4)\). Along the collar
\[
\bar\omega=\bigl(N-3zz_N+\phi_t h_N-\phi_N h_t\bigr)\,dt\wedge dN
           =\bigl(N+O(N^3)\bigr)\,dt\wedge dN.
\]
The sign is positive near the circle. The estimate includes a tilted sheet and uses bounded derivatives on the fixed current. Compactness of \(Z\) and the full collar condition give a common radius in which the collar accounts for all of \(C\). Integrating the error across the full circle and the radial interval of the cutoff yields \(0\le\Delta_R=O_C(R^4)\). Dividing by \(b_\chi (R/4)^3\) tends to zero as \(R\downarrow0\). [Taubes 1998, Proposition 7.1(3), including (7.1)][structure]

## Singular and exterior contributions

For the master equatorial ray plus cone \(t=t_0,\ \rho^2=2z^2,\ z>0\), with deck image upstairs, the cone projection has rank at most one. Its full positive energy enters \(\nu\). For \(A=4\pi/(3\sqrt3)\) the energy of the cone inside normal radius \(r\) is \(Ar^3\). Therefore \(\Delta_R\ge A(R/2)^3\), exceeding \(b_\chi R^3/3200\) at every admissible \(R\) on this local example. At its apex \(D_0^C-2/3=A\). This calculation requires only the tube restriction. A global separate degree-zero component is excluded by the period identity. [Taubes 1998, Example 1.5][structure] · [Master exceptional model][density]

A local contribution entering from the exterior is the cylinder \(t=t_0,\ f=f_*>0\), with its deck image upstairs. The tangent space is spanned by \(\partial_\phi\) and \(\nabla h\), since \(df(\nabla h)=0\). The two orthogonal blocks \(\operatorname{span}(\partial_t,\nabla f)\) and \(\operatorname{span}(\partial_\phi,\nabla h)\) are preserved by the exact almost complex structure. Hence the cylinder is holomorphic and is oriented by the positive form \(d\phi\wedge dh\). It has \(\rho^2=2(z^2+f_*)\), \(N^2=3z^2+2f_*\) and \(h=2z(z^2+f_*)\), and meets the outer boundary of an exact tube on both ends if the tube radius exceeds \(\sqrt{2f_*}\). Its constant \(t\) gives zero signed pushforward. If it is added to the equatorial ray and \(f_*=R^2/32\), then \(N\le R/2\) on \(|z|\le R/4\). The contribution there is \(2\pi[h(R/4)-h(-R/4)]=3\pi R^3/16\), again greater than the threshold. This local union has a full collar below \(R/4\), so failure at the larger radius is compatible with the existential-radius statement. For a component approaching \(Z\), the measure argument still has the same positive sign, and an actual exceptional tangent requires the concentration bound above. The cylinder example addresses fixed-radius necessity locally. Its occurrence in an actual marked current is unspecified. [Taubes 1998, (1.4), (4.2) and §6][structure]

## Exterior support and finite approximation

The form \(\gamma_R=(1-w_R)\bar\omega\) is globally smooth on \(Y\), identically zero for \(N\le R/2\), and compactly supported in \(Y\setminus Z\). It requires neither excision of the axis nor a net of sample centers. A cutoff near the line can also be used if it equals one near the compact closure of the fixed current in the cap complement. Where that equality is unavailable, a multiplier in \([0,1]\) still gives a lower bound for \(E_R\), which is the direction the certificate uses. Taubes's curvature-current normalization gives, on the subsequence for the fixed \(C\),
\[
E_R=\lim_n A_{n,R},\qquad
A_{n,R}=\frac{i}{4\pi}\int_Y(F_{A_n}-F_{A^0})\wedge\gamma_R.
\]
The positive sign of \(E_R\) comes from the limiting current. For a specified finite approximation, a certified one-sided error \(E_R\ge A_{n,R}-e_R\) with \(e_R\ge0\) gives the sufficient bound \(P-A_{n,R}+e_R-B_R<b_\chi s^3/50\). Any additional integration error must be included with the same sign, so an upper period bound and lower exterior and baseline bounds are safe. Weak convergence gives existence of sufficiently accurate indices for a fixed strict margin. It gives no error bound at a named index. The cutoff is generally nonclosed, so a cohomological pairing alone cannot determine this exterior energy. [Taubes 1999, §7(a), (7.1)–(7.3), §7(d–f)][existence] · [Master signed approximation discussion][density]

[e07]: ../research-progress/handoffs/REQUEST_E07_EXTERIOR_REPLAY_20261129.md
[e03]: ../research-progress/handoffs/REQUEST_E03_E04_E05_20261129.md
[density]: ../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md
[e15]: ../../../master-2/reviews/E15_DENSITY_TEST_20261127.md
[e13]: ../../../master-2/reviews/E13_CURRENT_AND_SIGNS_20261127.md
[structure]: https://msp.org/gt/1998/2-1/gt-v2-n1-p10-p.pdf
[existence]: https://arxiv.org/pdf/math/9907199
