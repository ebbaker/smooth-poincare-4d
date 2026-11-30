# The period and the area left inside a standard cap interface

29 November 2026, America/New_York. For Edward B. Baker III with OpenAI Codex. Selected lead retained, actual serving details unavailable. Working proof on the unaltered marked cap of 373588c, after [E13](E13_PENCIL_BOUNDARY_CARRIER.md). [Frozen comparison](../research-progress/handoffs/REQUEST_DEC_CAP_BUDGET_20261129.md).

Write \(R_c\) for the cut radius in 03's normalized symplectic coordinates, \(a=\pi R_c^2\), and \(s<R_c\) for an interface outside which the actual \(J\) is standard projective. Include the whole intervening shell in this hypothesis. If only a germ along the line is fixed, use an interface in that germ. Put \(A_s=\pi s^2\) and \(K_s\) for the compact inside. In the open projective annulus let \(q=|z|^2\) be the **cut** radial coordinate, and \(\alpha_H=\operatorname{Im}\sum\bar u_jdu_j\) on the Hopf sphere \(u=z/|z|\). Then \(\bar\omega=d(q\alpha_H)/2\). The complex structure is the one in affine coordinates \(v=z/\sqrt{R_c^2-q}\). The radial variable \(q\) increases with \(|v|\), and the complex radial plane and complex horizontal line are invariant. On complex lines \(dq\wedge\alpha_H\) and \(d\alpha_H\) are both nonnegative: the former measures oriented radial and Hopf components, while the latter is the pullback of the positive area form of the Hopf quotient.

For \(\epsilon>0\) sufficiently small choose \(f(q)\) zero up to \(s^2\), with \(0\le f'\le1\), and \(f'=1\) from \(s^2+\epsilon\) onward. Thus \(0\le f\le q\) and \(f=q-c_\epsilon\) near the line with \(s^2\le c_\epsilon\le s^2+\epsilon\). The form \(\eta_\epsilon=d(f\alpha_H)/2\) extends by zero inside. Near \(L\) it equals \(\bar\omega-c_\epsilon\,d\alpha_H/2\), which extends smoothly since projection \([z_1:z_2:w]\mapsto[z_1:z_2]\) is smooth there. Its integral on \(L\) is \(\pi(R_c^2-c_\epsilon)\), using \(\int_{\mathbb{CP}^1}d\alpha_H=2\pi\). It has compact support in the positive line disk bundle and represents this multiple of the compact Thom class, since \(L^2=+1\). The choices give \(0\le\eta_\epsilon\le\bar\omega\) on all \(J\)-complex lines in the cap. Hence for any positive finite-energy normalized curve \(B\) of cap degree one,
\[
 \int_{B\cap \operatorname{int}K_s}\bar\omega
 \ \le\ \int_B\bar\omega-\pi(R_c^2-c_\epsilon).
\]
Use [03's period formula](../../investigations-2/03_lines_and_broken_fibrations/manuscript/marked_caps_and_the_last_zero_circle.tex) and send \(\epsilon\) to zero. For the E13 carrier, which meets the interior on an open set on its way to the zero circle, this gives
\[
 0<\int_{B_v\cap\operatorname{int}K_s}\bar\omega\le A_s+Pn_v,\qquad
                  0\le -n_v < A_s/P .
\]
This replaces the total line area with the area at the *actual* standard interface. At \(P\ge A_s\) the pencil-limit remainder vanishes, and every selected two-mark chamber remainder has exactly one weight-one component of meridian degree one. The positive-degree component still has meridian degree zero and can approach \(Z\). A complex line through the origin in the standard cut has area \(A_s\) on the inside and \(a-A_s\) outside, giving the normalization and an equality control for the shell estimate. The control has no zero circle.

**Comparison with a matched full birth core on the same inside.** For the normalized standard symplectic boundary at radius \(s\), the form on \(K_s\) is exact because the punctured homotopy sphere has \(H^2=0\). Its boundary primitive differs from \(s^2\alpha_H/2\) by an exact form. Stokes gives
\[
 V(K_s)=\frac12\int_{K_s}\bar\omega^2
       =\frac12\int_{\partial K_s}\lambda\wedge d\lambda
       =\frac{A_s^2}{2}.
\]
Equivalently this is the Euclidean ball volume, with outward boundary orientation. The volume density is positive off \(Z\). Thus an actual embedding in this inside of the full round birth core at period \(P\), with the pulled-back form as in [08's volume estimate](../../investigations-2/08_last_circle_proof/manuscript/last_circle_and_smooth_recognition.tex), requires \(8P^2\le A_s^2/2\), or \(4P\le A_s\). This condition concerns that specified volume and support. It separates the high-period incidence test from a full matched-core death at the same radius. It gives neither a universal bound on \(P\) for arbitrary zero germs nor an obstruction to a death on a larger support.

To use the incidence refinement on a particular core, measure its period and the radius of a shell on which its fixed complex structure is projective. Enlarging \(R_c\) alone leaves \(A_s/P\) unchanged. To use another \(J\), form, collar or matching radius for the original chamber or its distinguished curve, specify the transfer or repeat the construction on the changed marked input.
