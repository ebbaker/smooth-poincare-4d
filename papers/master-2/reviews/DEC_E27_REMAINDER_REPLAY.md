# DEC E27 · Replay of the pointed remainder excess

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E replay by a reader independent of the producer. The launch requested `gpt-6.2-sol` at ultra effort. Actual serving model and effort are unavailable. Base `11a908aed71c3aba96fe299eae1ff10991d3ddf7`. Reconstructed from [E13], [E19], [E20], [LCP E03] and [LCP E07] before comparison with [E26] at SHA-256 prefix `9c6f57bf4a5c2c88d`. The read E19, E20, density and LCP inputs match the [frozen manifest]. The E13 prefix is `f2669a6b06648cc1`. This is a scoped project replay. [Issued request].

**Verdict.** The degree-one collar criterion applies to the actual remainder \(R\) of the fixed determinant-\(5h\) current \(T=B+R\). The carrier contributes positively to the unsubtracted excess. At every contact of this actual \(B\), its normalized density exceeds \(1/50\), which defeats the unsubtracted test at every admissible pair of scales, including when \(R\) has a collar. The proof uses the local lower density estimate at an actual contact and allows mixed tangents. A certified lower exterior pairing for \(R\) with a strict margin is still required.

## Geometric hypotheses and the subtraction

Fix the axial-selected prepared smooth, closed, oriented Riemannian \(Y=M\#\mathbb{CP}^2\), its closed self-dual form \(\bar\omega\), positive adapted \(J\), marked line \(L\), pole and residue, and retained exact twisted tube of \(Z\). Keep the selected boundary direction \(v\), two cap marks and one actual convergent determinant-\(5h\) subsequence, with \(h=\operatorname{PD}[L]\). On \(Y^\circ=Y\setminus Z\) the proper boundaryless positive currents \(B,R\) are disjoint, distinct, weight-one irreducible images. The cap/meridian degrees are \((1,0)\) for \(B\) and \((0,1)\) for \(R\). Their form areas are \(a\) and \(P>0\). The contact set \(\overline B\cap Z\) is finite and nonempty for this \(B\). The fixed original pencil subsequence of area \(a\) has current limit exactly \(B\). [E13] · [E19] · [E20].

Write \(N^2=x^2+y^2+z^2\), \(\rho^2=x^2+y^2\) and \(\bar\omega=dt\wedge d(\rho^2/2-z^2)+d\phi\wedge d(z\rho^2)\) in the positive orientation \(dt\wedge dx\wedge dy\wedge dz\) of the double cover. The deck map is \((t,x,y,z)\mapsto(t+\ell,x,-y,-z)\), where \(\ell\) is the downstairs length. Let \(r<r_0\), with \(r_0\) the retained exact normal radius, and \(w_r\) be smooth, radial, in \([0,1]\), one through \(r/2\) and zero from \(r\) onward. Set \(\psi_r=(1-w_r)\bar\omega\) and \(I_r=\ell\int_0^r w_r(N)N\,dN\). Take \(0<s\le r/4\) and \(2s<\ell/2\). With the master's smooth decreasing cutoff \(\chi\), one through 1 and zero from 2 onward, set \(b_\chi=3\int\chi(u)u^2\,du\) and \(H_s=b_\chi s^3/50\). [Taubes, (1.1)–(1.4), §1(c)][Structure] · [Master density].

The tube projection \(\pi=(t\bmod\ell,N)\) is proper over compact pieces of the open cylinder after composition with the normalization. Its top-dimensional pushforward of \(R\) is closed by Stokes, and thus equals a constant times integration. A regular transverse meridian measures the constant as \(+1\) in the orientation \(dt\wedge dN\) followed by the oriented meridian. A single lifted meridian computes this same degree. The comass in the flat model is \(\lambda=(N^2+3z^2)^{1/2}\), attained on the positive tangent bivector \(\xi\) of \(R\). Thus \(\lambda-N(dt\wedge dN)(\xi)\ge0\) pointwise, including rank-deficient or negatively oriented projected planes. The difference defines a positive measure after pushforward, with integrability from \(N\le\lambda\) and finite form area. Its weighted mass at \(w_r\) is

\[
\begin{aligned}
E_r(R)&=P-R(\psi_r)-I_r\\
      &=P-T(\psi_r)+B(\psi_r)-I_r\\
      &=(a+P)-T(\psi_r)-I_r-B(w_r\bar\omega)\ge0.
\end{aligned}
\]

For a center \(u\in Z\), let \(d_u\) be the flat radius from one lift, and \(D_s^C(u)=C(\chi(d_u/s)\bar\omega)/(b_\chi s^3)\) for a positive current \(C\). The test factors through the cylinder and is bounded by \(w_r\). Its pairing with the degree-one baseline \(N\,dt\,dN\) is \((2/3)b_\chi s^3\), by polar integration on the base half-plane. Thus \(0\le b_\chi s^3(D_s^R(u)-2/3)\le E_r(R)\) for every center. The master monotonicity and tangent gap give the full embedded weight-one collar if \(E_r(R)<H_s\). For a full collar the local analytic equatorial graph has \(z=O(N^2)\) and projected form density \(N+O(N^3)\), uniformly on the fixed circle. This gives \(E_r(R)=O_R(r^4)\) and the strict test at all sufficiently small \(r\) with \(s=r/4\). These inputs concern the tube geometry and meridian of \(R\). The determinant label enters the construction of \(T\), while the collar estimate uses the stated geometric hypotheses. [LCP E03] · [LCP E07] · [Master density] · [Taubes, Propositions 2.1, 3.2, 4.1 and 7.1][Structure].

## Compact selection and finite signs

For the fixed \(r\), \(K_r=\operatorname{supp}\psi_r\) is compact in \(Y^\circ\). The closed subset \(K_r\cap\operatorname{spt}R\) is compact and lies in \(Y\setminus (Z\cup\overline B)\) by properness and disjointness. A relatively compact neighborhood there and a finite smooth bump construction give \(0\le\eta_r\le1\), compactly supported away from \(Z\cup\overline B\), equal to one on a neighborhood of this subset. If the subset is empty, use \(\eta_r=0\). Then \(T(\eta_r\psi_r)=R(\psi_r)\). This proves existence for a fixed test. An effective construction would require information locating the supports and verifying the separation. [E20].

For arbitrary measured values \(q_T,q_B\) with certified \(T(\psi_r)\ge q_T-e_T\), \(B(\psi_r)\le q_B+e_B\), \(e_T,e_B\ge0\), the upper bound is

\[
E_r(R)\le P-q_T+q_B+e_T+e_B-I_r.
\]

When \(q_T\) is computed from \(F_n(\eta)=\frac{i}{4\pi}\int (F_{A_n}-F_{A^0})\wedge\eta\) on the defining subsequence, charge its possible overshoot of \(T\). When \(q_B\) is computed from a pencil sphere, charge its possible undershoot of \(B\). Each error must include the corresponding quadrature or numerical solution error and limit error. A certified direct lower bound for \(T(\psi_r)-B(\psi_r)\) can replace the two bounds. With the selector, use \(T(\eta_r\psi_r)\ge q_{\rm sel}-e_{\rm sel}\), giving the upper bound \(P-q_{\rm sel}+e_{\rm sel}-I_r\). For interval inputs take the upper bounds for \(P,q_B,e_T,e_B\) and the lower bounds for \(q_T,I_r,H_s\), and validate admissibility before comparison. Every listed strict upper test is sufficient. The limiting current is positive, and the finite curvature pairing is signed. Where \(w'_r\ne0\), \(d\psi_r=-w'_r dN\wedge\bar\omega\ne0\) by symplectic nondegeneracy, so its value is a geometric exterior measurement beyond the closed cohomological data. Weak convergence gives access to the indicated limits for the fixed compact tests. [Taubes, §7(a), (7.1)–(7.3) and §7(d–f)][Weak] · [LCP E07].

## The local cone and the actual carrier contacts

The extreme local weight-one cone \(t=t_u\), \(\rho^2=2z^2\), \(z>0\) has rank-one projection and meridian degree zero. On it \(h_{\mathrm{loc}}=z\rho^2=2N^3/(3\sqrt3)\), and \(d\phi\wedge dh_{\mathrm{loc}}\) has the positive orientation \(d\phi\wedge dN\). Integration in one physical chart gives sharp energy \(A b^3\) up to \(N=b\), with \(A=4\pi/(3\sqrt3)\), and tapered energy \(3A\int_0^r w_r(N)N^2\,dN\). The exact coefficient for \(w_r(N)=W(N/r)\) is \(3A\int_0^1 W(u)u^2\,du\). In general the energy lies between \(A(r/2)^3\) and \(Ar^3\), and the centered normalized ball density is \(A\). The deck copy gives the same calculation in the other lift. An equatorial half-sheet with this added cone has zero equatorial remainder excess and an unsubtracted excess greater than \(H_s\), since \(b_\chi\le8\) and \(s\le r/4\). This example is verified on the local model. [Taubes, Example 1.5][Structure] · [LCP E07].

For any actual contact \(u\in\overline B\cap Z\), take points \(p_j\in B\) tending to \(u\) with axis projections \(u_j\) and \(d_j=N(p_j)>0\). Translate to \(u_j\) and dilate by \(1/d_j\) in one exact chart. The image of \(p_j\) lies on the compact unit normal sphere at time zero, a positive distance from the axis. The rescaled structure is the same local model. On a fixed punctured rescaled ball of radius four, the rescaled form areas are bounded by Proposition 2.1(1) on \(B\), uniformly in the original center, and cubic scaling. The local off-axis lower bound of Lemma 3.4 therefore gives a fixed positive rescaled form area in a small ball about each rescaled point, within the axis-centered ball of radius two. With \(\sigma_B(s,u)=B(\chi(d_u/s)\bar\omega)\), this gives \(\sigma_B(2d_j,u_j)\ge c d_j^3\) for one \(c>0\). For every fixed sufficiently small \(s>0\), eventually \(2d_j<s\), and monotonicity of \(s^{-3}\sigma_B(s,u_j)\) gives \(\sigma_B(s,u_j)\ge c s^3/8\). Continuity in the center for this fixed smooth bounded test and finite form area gives the same inequality at \(u\). Hence \(D_0^B(u)\ge c/(8b_\chi)>0\). The lower bound precedes use of the tangent classification. The exact-scale monotonicity for \(B\) follows by radial Stokes on its closed zero extension from E20, or by the master's cutoff on the proper normalization. [Taubes, Proposition 2.1 and Lemma 3.4][Structure] · [E20] · [Master density].

For this weight-one degree-zero current, the tangent formula uses \(p=q_++q_-=q\). The equatorial and axial contributions are \(2p/3\) and \(4q/3\), and the other contributions are the positive sharp energies \(\delta_j\) of Example 1.5 cones, counted with multiplicities. The usual passage from off-axis current convergence to the weighted pairing uses the rescaled flat area bound and the \(O(N)\) comass in the thin axis strip. Thus \(D_0^B(u)=2q+\sum_j\delta_j\). The master's explicit bound \(\delta_j>1/50\) holds in this normalization. In the unit-link formula, the angular factor gives \(\delta_j\ge2\pi/300\) when \(c\ge1/100\). For smaller \(c\), on a periodic interval of length \(1/2\) centered at a maximum the turning-point and derivative bounds give \(u>2/5\), hence link speed greater than \(1/5\) and comass factor greater than \(4/5\). Their integral divided by three gives \(\delta_j>2/75\). Consequently positive density forces \(D_0^B(u)>1/50\), even if the tangent is mixed or has repeated cone terms. [Taubes, Lemma 1.10 and Propositions 3.2 and 4.1, Step 1][Structure] · [Master density] · [Master E15].

At every admissible \((r,s)\), the weighted tube energy of \(B\) dominates the ball test at each such contact. Therefore

\[
 (a+P)-T(\psi_r)-I_r
   =E_r(R)+B(w_r\bar\omega)
   \ge b_\chi s^3D_s^B(u)
   \ge b_\chi s^3D_0^B(u)>H_s.
\]

One contact suffices for the full-current obstruction, and at \(s=r/4\) the carrier term cannot be \(o(r^3)\). If the whole tangent at a contact is a single embedded Example 1.5 cone of weight one, E20's physical link and slice argument selects the extreme cone. This then gives the centered ball energy \(A b_\chi s^3+o(s^3)\). The exact tapered whole-tube coefficient computed above is the cone model's value. The link conclusion uses the whole single-cone hypothesis, while the all-scale obstruction holds for any actual contact of the frozen carrier. [E20] · [E26].

## Remaining datum and transport

Agreement with E26 holds for the fixed geometric input, subtraction, selector, and both carrier tests. The next quantitative datum is one certified \(L_r\le R(\psi_r)\) with \(L_r>P-I_r-H_s\) at an admissible pair. For a changed marked preparation, the geometric argument would require its own proper positive degree-one current in a retained exact tube with the validated scales and orientation. To transport this certificate as a statement about the original \(R\), identify the cap, line, pole, residue, form, exact tube, current and marked direction, and transport the tests and periods with them. To transport estimates from a finite subsequence also identify or compare the chamber solutions, canonical reference connection and both measured pairings with certified errors. E24/E25 can retain an old holomorphic curve under a compatible change, which leaves its status as a selected Seiberg–Witten limit unresolved. The collar criterion concerns the boundary end of \(R\). [E24] · [E25].

[Issued request]: ../research-progress/handoffs/REQUEST_DEC_REMAINDER_SUBTRACTION_20261129.md
[frozen manifest]: ../research-progress/handoffs/INPUTS_DEC_RESTART_20261129.json
[E13]: ../notes/E13_PENCIL_BOUNDARY_CARRIER.md
[E19]: ../notes/E19_AXIAL_SELECTION.md
[E20]: DEC_E20_AXIAL_REPLAY.md
[E24]: ../notes/E24_PENCIL_DIRECTION_REPAIR.md
[E25]: DEC_E25_DIRECTION_REPLAY.md
[E26]: ../notes/E26_POINTED_REMAINDER_EXCESS.md
[Master density]: ../notes/TWISTED_CIRCLE_DENSITY_20261127.md
[Master E15]: E15_DENSITY_TEST_20261127.md
[LCP E03]: ../../investigations-2/08_last_circle_proof/notes/E03_PROJECTED_EXCESS_20261129.md
[LCP E07]: ../../investigations-2/08_last_circle_proof/reviews/E07_EXTERIOR_REPLAY_20261129.md
[Structure]: https://msp.org/gt/1998/2-1/gt-v2-n1-p10-p.pdf
[Weak]: https://arxiv.org/pdf/math/9907199#page=36
