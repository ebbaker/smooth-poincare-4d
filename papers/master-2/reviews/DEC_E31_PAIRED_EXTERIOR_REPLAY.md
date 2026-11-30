# DEC E31 · Replay of the paired exterior certificate

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Independent bounded E reader. The launch requested `gpt-6.2-sol` at ultra effort. Actual serving model and effort are unavailable. Base `11a908aed71c3aba96fe299eae1ff10991d3ddf7`. Read [the request] at SHA-256 prefix `3e9e74fc45de1430` and reconstructed from [E13], [E19], [E20], [LCP E03] and [LCP E07]. Compared the reconstruction with [E26] at prefix `9c6f57bf4a5c2c88d` and [E30] at `79655eaaf4a329df`; [E27] replays the geometric premise and carrier obstruction. This is a scoped project replay. [Frozen input manifest].

**Verdict.** One fixed-radius pair of certified exterior measurements, with the Seiberg–Witten overshoot and pencil undershoot both charged, can certify the collar of the actual frozen remainder. The independent limits yield an eventual uniform margin exactly when the limiting excess is strictly below threshold at that radius. The convergence gives no effective error at a specified pair of indices and no normalized control along an arbitrary shrinking radius.

## Same carrier and joint limit

Use the frozen smooth, closed, oriented Riemannian capped pair, the same self-dual \(\bar\omega\), exact twisted tube, axial-selected adapted \(J\), marked line \(L\), pole and residue. The chosen boundary pencil direction \(v\) and pointed cap marks select the actual weight-one cap degree-one, meridian-zero carrier \(B\). Let \(Q_i\) be its defining fixed-\(J\) pencil subsequence. It converges to \(B\) on compact current tests in \(Y\setminus Z\), with \(Q_i(\bar\omega)=B(\bar\omega)=a\). The two-point determinant-\(5h\) solutions for these marks, with \(h=\operatorname{PD}[L]\), give normalized curvature currents \(F_n\) along the one subsequence converging to \(T=B+R\) there. This uses \(F_n(\eta)=\tfrac{i}{4\pi}\int_Y (F_{A_n}-F_{A^0})\wedge\eta\), with the canonical connection on \(K^{-1}\) off \(Z\) for this input. Direction uniqueness and convergence identify the subtracted current. The approximating \(Q_i\) need only have the prescribed limiting direction and carrier, and may miss the second pointed mark. \(R\) is the cap-free proper weight-one component of degree \(+1\) and form area \(P\) on this determinant-\(5h\) input. [E13] · [E19] · [E20] · [Taubes, structure, Definition 3.1 and Proposition 3.3][Structure] · [Taubes, existence, §7(a), (7.1)–(7.3) and §7(d–f)][Weak].

Fix \(0<r<r_0\) in the retained exact tube, a smooth \([0,1]\)-valued taper \(w_r\) equal to one through normal radius \(r/2\) and zero from \(r\) onward, and \(s=r/4\) with \(2s<\ell/2\). Set \(\psi_r=(1-w_r)\bar\omega\), \(I_r=\ell\int_0^r w_r(N)N\,dN\), and \(H_s=b_\chi s^3/50\) in the master normalization. Define

\[
\begin{aligned}
 S_{n,i}(r)&=P-I_r-F_n(\psi_r)+Q_i(\psi_r),\\
 E_r(R)&=P-I_r-T(\psi_r)+B(\psi_r),\\
 E_r(R)-S_{n,i}(r)&=(F_n-T)(\psi_r)+(B-Q_i)(\psi_r).
\end{aligned}
\]

The smooth support of \(\psi_r\) is compact off \(Z\). For each \(\varepsilon>0\), fix \(r\) and take \(n_0,i_0\) so that the absolute errors of the two respective pairings are each below \(\varepsilon/2\) beyond their own index. Then \(|S_{n,i}(r)-E_r(R)|<\varepsilon\) for every \(n\ge n_0\) and \(i\ge i_0\). This is the joint limit, including any cofinal choice of the two indices with the radius held fixed. The fixed total area of \(Q_i\) also gives \(S_{n,i}=(a+P)-I_r-F_n(\psi_r)-Q_i(w_r\bar\omega)\), an algebraic expression using the same exterior test for the curvature current. The nonnegative limit is the projected excess, while the two-index approximations are signed. The geometric criterion at any admissible radius is sufficient for a full smooth weight-one collar. Conversely an actual full collar gives the strict test at all sufficiently small radii, since \(E_r(R)=O_R(r^4)\). [E27] · [LCP E03] · [LCP E07].

## Finite error and the eventual-margin statement

At a specified pair \((n,i)\), the two sufficient one-sided bounds on the exact pairings are

\[
 (F_n-T)(\psi_r)\le e_T,\qquad (B-Q_i)(\psi_r)\le e_Q,
 \qquad e_T,e_Q\ge0.
\]

For reported pairings \(f,q\), with \(f-F_n(\psi_r)\le d_T\) and \(Q_i(\psi_r)-q\le d_Q\), one has

\[
 E_r(R)\le P-I_r-f+q+e_T+e_Q+d_T+d_Q.
\]

Absolute errors can be used for all four terms. A certified upper error on their signed sum also suffices. When using intervals, upper-bound \(P,q\) and the errors, lower-bound \(I_r,f,H_s\), and check the exact-tube radius conditions. The upper bound must be strictly below the lower threshold. An integration estimate at a finite index addresses the \(d\) terms, and the \(e\) terms require separate limit control. These tests are nonclosed exterior pairings, with \(d\psi_r=-w'_r dN\wedge\bar\omega\) nonzero in the nonconstant taper. [E26] · [E30] · [Taubes, §7(a), (7.1)–(7.3)][Weak].

At this fixed radius the exact two-index statement is

\[
 E_r(R)<H_s\quad\Longleftrightarrow\quad
 \exists\delta>0\ \exists n_0,i_0\ \forall n\ge n_0\ \forall i\ge i_0,
 \qquad S_{n,i}(r)\le H_s-\delta .
\]

For the forward direction use half of \(H_s-E_r(R)\) in the joint bound. For the reverse direction take the joint limit. Eventual strict comparison without a uniform margin allows equality in the limit, as in the scalar example \(S_{n,i}=H_s-1/n-1/i\). A finite pair with certified one-sided errors small enough is sufficient. A strict limiting margin guarantees existence of sufficiently late pairs with small true errors, while certification of their numerical size is additional data. For this fixed current the existence of an admissible \(r\) with the strict limiting margin is equivalent to the boundary collar. [E27] · [E30].

## Varying radius and transport

On the scalar interval \([0,2]\), with \(x\) representing normal radius, choose \(r_j\downarrow0\), \(r_j<1\), \(m_j=r_j^3\), and let \(\mu=\delta_1\), \(\mu_j=(1-m_j)\delta_1+m_j\delta_{r_j/4}\). These positive probability measures converge weakly to \(\mu\), including against all fixed continuous tests on the compact interval. Their masses agree exactly. Yet \((\mu_j-\mu)(1-w_{r_j})=-r_j^3\), since the moving mass is in the region where the taper is one. This gives a normalized pencil-side error \(+1\) at the cubic scale when the exterior cutoff is used. Substituting \(m_j=r_j^2\) even makes that normalized error diverge. The example concerns the analytic inference from weak convergence alone and uses scalar measures. For shrinking radii with \(s=r/4\), a quantitative paired upper error at scale \(r^3\) is required to compare a normalized observed margin with the threshold. An \(o(r^3)\) bound is sufficient when the normalized margin stays positive. For any prescribed sequence of admissible radii \(r_j\) and tolerances \(\varepsilon_j r_j^3\) with \(\varepsilon_j>0\) tending to zero, fixed-radius convergence does give existence of increasing indices \(n_j,i_j\) whose errors meet those tolerances, by applying it separately at each \(r_j\). This supplies no computable indices or guarantee for a preassigned diagonal. [E30].

For comparison, if radii range over a compact subset of admissible positive radii and the taper depends continuously on \(r\) in the supremum norm, the tests are a compact family in that norm with one common support away from \(Z\). The curvature norm bound on that support in (7.2), the finite current masses for the other pairings there, and a finite test net give uniform convergence on the family. This argument leaves the rate unspecified and does not cover supports approaching \(Z\). [Taubes, §7(a), (7.2)][Weak].

A different boundary direction can select a different carrier even with \(a\) fixed. A different pointed subsequence, even with the same carrier, can change the remainder. A compatible change can preserve a geometric holomorphic remainder without making it the limit of the changed Seiberg–Witten problem. Applying the same measurement to the original remainder through a marked isomorphism requires identifying the positive cap, line, pole, residue, exact tube, form and cutoff scale, \(T\), \(R\), and the original pencil carrier. Finite error transport also requires transporting or comparing the normalized curvature tests, canonical reference connection, pencil pairings, and numerical bounds. Any nonzero comparison error must be charged inside the strict margin. The paired theorem supplies a way to measure the original \(R\) without choosing a separator. Its remaining input is a certified strict upper bound at one admissible radius, equivalently a certified lower bound on \(R(\psi_r)\) greater than \(P-I_r-H_s\). The theorem concerns the fixed boundary collar. [E24] · [E25] · [E27] · [E30].

[the request]: ../research-progress/handoffs/REQUEST_DEC_PAIRED_EXTERIOR_20261129.md
[Frozen input manifest]: ../research-progress/handoffs/INPUTS_DEC_RESTART_20261129.json
[E13]: ../notes/E13_PENCIL_BOUNDARY_CARRIER.md
[E19]: ../notes/E19_AXIAL_SELECTION.md
[E20]: DEC_E20_AXIAL_REPLAY.md
[E24]: ../notes/E24_PENCIL_DIRECTION_REPAIR.md
[E25]: DEC_E25_DIRECTION_REPLAY.md
[E26]: ../notes/E26_POINTED_REMAINDER_EXCESS.md
[E27]: DEC_E27_REMAINDER_REPLAY.md
[E30]: ../notes/E30_PAIRED_EXTERIOR_CERTIFICATE.md
[LCP E03]: ../../investigations-2/08_last_circle_proof/notes/E03_PROJECTED_EXCESS_20261129.md
[LCP E07]: ../../investigations-2/08_last_circle_proof/reviews/E07_EXTERIOR_REPLAY_20261129.md
[Structure]: https://msp.org/gt/1998/2-1/gt-v2-n1-p10-p.pdf
[Weak]: https://arxiv.org/pdf/math/9907199#page=36
