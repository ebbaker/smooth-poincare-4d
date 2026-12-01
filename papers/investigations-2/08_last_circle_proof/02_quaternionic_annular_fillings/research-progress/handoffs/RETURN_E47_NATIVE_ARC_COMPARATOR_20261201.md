# QAF-E47 · A filled comparator along an actual native arc

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E47 under B21, designated GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. Base and checkout \(\texttt{d3fa7e63d60a}\), [request](REQUEST_E47_NATIVE_ARC_COMPARATOR_20261201.md) blob \(\texttt{a9431a068729e}\), [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) blob \(\texttt{472a0bb38806}\), [E42](RETURN_E42_NATIVE_PASSAGE_20261201.md) blob \(\texttt{c72af5d27a31}\).

For the frozen native \(A'\), a genuine filled ball can match the full native primitive near one actual traversing arc, including an open family of nearby transverse crossings. The comparison can retain E38's entire held sector and restore the exact Hopf flux. The construction also works for any finite selection of distinct regular inward labels with the same support geometry.

## Actual entry and protected geometry

Use the original minus Miller–Schupp marking and E38's cut \(I=I_0=s^2/2\), where \(s=1/128\). In its literal Cartesian prism, \(\widehat A=\lambda=I\,dt+\eta\), \(\eta=(x\,dy-y\,dx)/2\), and \(d\lambda=dI\wedge dt+\omega\), \(\omega=dx\wedge dy\). The direction on the cut is given by \(\iota_X(dt\wedge\omega)=j_s^*dA'\). Use this positive direction for all actions. It equals \(\partial_t\) wherever the full primitive germ is standard.

For a round angular disk of radius \(\theta\le\theta_0\) in this marking, each label \(|W|<s\sin\theta\) meets its boundary on two sheets
\[
 t=\pm\ell_\theta(W),\qquad
 \ell_\theta(W)=\arccos\!\left(\frac{\cos\theta}{\sqrt{1-|W|^2/s^2}}\right).
\]
On a literal standard boundary collar, the lower sheet is inward and the upper sheet outward. The defining function \(\sqrt{1-|W|^2/s^2}\cos t-\cos\theta\) has strictly positive derivative along \(\partial_t\) on the lower sheet and strictly negative derivative on the upper. Its equator \(|W|=s\sin\theta,\ t=0\) belongs to a vertical invariant cylinder when the exterior of that disk is standard in the box. On both sheets the transverse area pulled back by the label is \(\omega\). For \(\theta=\theta_0\), E42 transports the box entry labels to the lower sheet along straight trajectories. Almost every inward label then exits the box, and therefore leaves the actual disk by a transverse upper-sheet crossing. From that upper sheet the trajectory is vertical up to the box exit. The converse arrival measure statement follows in the reversed direction.

The rounded held ball \(C=\{\mathcal P\le c_0\}\) of E38 has, at the cut, angular complement \(D_{\theta_C}\), where
\[
 \theta_C=\pi-L_+c_0^{1/(2m)},\qquad \theta_0/2<\theta_C<\theta_0 .
\]
Indeed the angular exponential coordinate about \(-n_c\) has norm \(\pi-d(n,n_c)\). The full native primitive agrees with \(\widehat A\) on an open neighborhood of \(C\), so in the prism the same two-sheet analysis applies to \(D_{\theta_C}\). Choose a through label with \(|W|<\frac12s\sin(\theta_0/4)\), a positive-area subset of the central half of the aperture projection. Its reference vertical ray enters the central relocation gate \(G=D_{\theta_0/4}\). Its actual trajectory is guaranteed vertical through the literal incoming collar of \(D_{\theta_C}\). The free jet farther into the disk determines its subsequent course.

The chosen trajectory has one transverse ingress and one transverse egress at the inner boundary. It remains in \(D_{\theta_C}\) between them. After egress it follows the positive vertical direction in the standard exterior of this disk, so it cannot reenter. Trim both ends just inside this disk in the literal collars, retaining an interval \(\gamma\) with distinct endpoints and nonempty common standard end segments. The full segment between the crossings of \(D_0\) consists of this interval and the two tails with literal agreement. The smooth finite trajectory is embedded by uniqueness of the autonomous flow, since a repeat would make it periodic. Its compact trimmed image is away from \(C\), from the whole thick complement of \(D_0\), and from the side and faces of the physical prism. A thin open four-dimensional neighborhood of the trimmed arc in the literal comparator prism has all these clearances. The projection of this prism is disjoint from the protected \(T_b\), including \(T_{a/8}\). The supports below may be placed in arbitrarily small neighborhoods of \(\gamma\) so the common tail segments past its endpoints are fixed. [E38 held-set construction and clearances](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) · [E42 marked flow](RETURN_E42_NATIVE_PASSAGE_20261201.md)

## A compact helical action adjustment

Let \(J_{\rm n}=\int_\gamma A'\) and \(J_{\rm c}=\int_\gamma \widehat A\), with both integrals on the same trimmed, positively oriented arc and its fixed endpoints. In a short standard entry segment strictly inside \(D_{\theta_C}\), the curve has \(I=I_0,\ W=W_0\) and increasing \(t\). Choose a tiny coordinate cylinder meeting the embedded arc only in this local branch, away from the endpoints and the held sets. Replace \(W_0\) there by
\[
 W(t)=W_0+\rho(t)e^{ikt},
\]
where \(\rho\) is a nonzero smooth real bump supported in the short \(t\)-interval. Take its amplitude as small as needed for the cylinder. The target \(\widetilde\gamma\) equals \(\gamma\) off that segment. It is embedded, with monotone \(t\) on the modified branch and the same end parametrizations. Its \(\lambda\)-action increment over the original branch is
\[
 \frac12\int\operatorname{Im}\!\left(\overline{W_0}\,(\rho e^{ikt})'
        +\overline{\rho e^{ikt}}(\rho e^{ikt})'\right)dt
 =\frac{k}{2}\int\rho^2\,dt .
\]
The constant-\(W_0\) term integrates to zero and \(I_0dt\) is unchanged. Set \(k=2(J_{\rm n}-J_{\rm c})/\int\rho^2\,dt\). Any signed action difference is achieved at arbitrarily small amplitude. The rapid rotation changes derivatives, while the curve and its isotopy remain in the chosen cylinder.

Precisely, in the prism use a compact smooth velocity in the \(W\) directions only, equal to \(\rho(t)e^{ikt}\) on a neighborhood of the track \(W=W_0+v\rho(t)e^{ikt}\), \(0\le v\le1\), at \(I=I_0\), and cut it off in the cylinder. Its ambient flow \(H_v\) takes the original subarc through this track by uniqueness and fixes the rest of the arc and the full protected germs. This explicitly isotopes the arc and its tubular neighborhood in dimension four. \(H_v\) preserves the coordinate \(I\) there and is identity outside its compact support, so it preserves the original ball as a set. Accordingly \(\int_\gamma H_1^*\widehat A=J_{\rm n}\). Knottedness of the given curve on the three-dimensional cut does not affect this construction.

## Full tensor matching and normal parity

Write \(B_{\rm c}=d(H_1^*\widehat A)\), \(B_{\rm n}=dA'\), and let \(T=\dot\gamma\) in a fixed parameter of the trimmed interval. Along \(\gamma\), complete \(T\) to a symplectic frame \((T,N_j,E_j,F_j)\) for each \(B_j\), \(j={\rm c,n}\), with \(B_j(T,N_j)=B_j(E_j,F_j)=1\). Choose \(N_j\) smoothly by normalizing the metric dual of \(B_j(T,\cdot)\). The remaining pair lies in the symplectic orthogonal plane to \((T,N_j)\). On the interval these oriented symplectic plane frames can be chosen common near both ends, since the tensors agree there and the space of frames of a symplectic plane is connected. Let \(M\) take the native frame to the comparator frame. Then \(M^*B_{\rm c}=B_{\rm n}\), \(MT=T\), and \(M=\mathrm{Id}\) on the end segments.

In oriented tubular coordinates the linear stabilizer of \(T\) has the block form \(\bigl(\begin{smallmatrix}1&\ell\\0&D\end{smallmatrix}\bigr)\), \(D\in GL^+(3,\mathbb R)\). Its relative loop class is the parity in \(\pi_1(GL^+(3,\mathbb R))=\pi_1(SO(3))=\mathbb Z/2\). If \(M\) has odd parity, compose it on the left with the \(B_{\rm c}\)-symplectic rotation through \(2\pi\) of the \((E_{\rm c},F_{\rm c})\) plane, with a smooth angular ramp constant near both ends. This fixes \(T,N_{\rm c}\) and equals identity in both endpoint germs. Modulo \(T\) it is a full rotation of a two-plane fixing the remaining normal direction, whose lift from the identity in the unit-quaternion cover of \(SO(3)\) ends at \(-1\). In a varying frame this loop is conjugate pointwise to the usual rotation. Contracting the conjugating path to a constant while the rotation at the ends is identity leaves its parity unchanged. The adjusted map still pulls \(B_{\rm c}\) back to \(B_{\rm n}\) and is even. The freedom to choose this interior symplectic normal twist therefore removes the relative parity constraint while preserving both endpoint frames.

Take a smooth homotopy \(M_v\) in the stabilizer from identity to the even \(M\), equal to identity near both ends throughout. The shear factor of the stabilizer contracts. Polar decomposition of the normal block and the quaternion lift give a contraction of its even loop, which may be smoothed with the fixed end segments held. In tubular coordinates \((z,w)\) about \(\gamma\), with \(w\) the three normal coordinates, cut off the velocity
\[
  \big(\partial_v M_v(z)\big)M_v(z)^{-1}(0,w)
\]
in an arbitrarily thin tube. Its restriction to the arc vanishes, and its normal derivative there is the indicated matrix. It vanishes on the common endpoint neighborhoods. Its flow \(L_v\) fixes \(\gamma\) pointwise with derivative \(M_v\) there. The new primitive \(A_0=(H_1\circ L_1)^*\widehat A\) has positive square, full tensor \(dA_0=dA'\) at each point of \(\gamma\), and \(\int_\gamma A_0=J_{\rm n}\).

## Relative Moser and the two endpoint constants

In a small tubular coordinate neighborhood let \(\Delta B=dA'-dA_0\). The normal-fiber contraction to the arc gives a homotopy primitive \(\beta\) with \(d\beta=\Delta B\). The pullback of the two-form to the one-dimensional zero section vanishes, which gives this identity by the homotopy formula. The formula makes \(\beta=0\) on \(\gamma\) and near both ends, where the forms agree on open neighborhoods. The convex path \(B_v=dA_0+v\Delta B\) stays positive on a common smaller tube by full tensor equality along the compact arc. Solve \(\iota_{Y_v}B_v=-\beta\) there, and cut \(Y_v\) off in that tube. The cutoff flow \(m_v\) fixes the arc pointwise and is identity near its ends. On a still smaller tube trajectories remain in the cutoff plateau through time one by continuous dependence on the fixed arc. Differentiating the pullback there gives \(m_1^*dA'=dA_0\). Thus \(A_2=(m_1^{-1})^*A_0\) has the native curvature near \(\gamma\), both literal end germs, and the same action along \(\gamma\).

On a contractible tube the closed difference \(A'-A_2\) is \(df\). Normalize \(f=0\) in the common entry germ. In the common exit germ the potential is constant, with value
\[
 f(\gamma(1))-f(\gamma(0))
   =\int_\gamma (A'-A_2)=0 .
\]
A single compact cutoff of \(f\), equal to \(f\) on a smaller tube, is supported in the free region and is zero near both ends. Adding its exact differential gives \(A_{\rm a}=A'\) on a full four-dimensional neighborhood of \(\gamma\). The identical tail germs give equality on a neighborhood of the entire native boundary-to-boundary segment. The two equal endpoint constants use the fixed primitive action, beyond the equality of the full curvature. The ambient diffeomorphisms and the final exact gauge have support in the literal free region, so the original radial pole, both native Cartesian caps, original marking, thick agreements and negative tube remain as prescribed. [E38 relative collar direction](RETURN_E38_MATCHED_COMPLEMENT_20261201.md#relative-collar-and-remaining-measurement)

The selected segment has finite duration and transverse end hits. The actual characteristic field for nearby radial cuts and nearby labels is smooth on this neighborhood. Compactness of the segment, continuous dependence and the implicit function theorem at the hits give an open label patch, also for a small radial interval after shrinking, whose crossing segments lie in the same full primitive agreement. This supplies a genuine patch of the native marked scattering and action. For finitely many distinct regular through labels the compact segments are disjoint by flow uniqueness. Disjoint thin tubes and separate action normalizations therefore give the same comparison on each selected neighborhood.

## Exact signed flux on the original cut

The local tensor adjustment and Moser flow may cross the physical cut. Exact Hopf flux can be restored independently. Before selecting the small supports, reserve a closed physical coordinate patch in the literal free prism with positive distance from the selected finite union of cut arcs and their tails. This is possible because that compact union of curves has empty interior in the open cut disk, even inside \(D_{\theta_C}\). Choose the patch away from \(C\) and the rest of the held region. On that patch \(A_{\rm a}=\widehat A=\lambda\).

Let \(N\) be a neighborhood of the trimmed arc or finite union of trimmed arcs, disjoint from the reserved patch. The helical amplitude, framing corrections, Moser field and exact gauge may all be supported in \(N\). Its \((d\widehat A)^2\)-volume can be arbitrarily small. The curvature is that of \(D^*\widehat A\) for the resulting orientation-preserving diffeomorphism \(D\) supported in \(N\). Since \(D(B_s)\) and \(B_s\) can differ only in \(N\), Stokes on the fixed ball gives
\[
 \left|\int_{S_s}A_{\rm a}\wedge dA_{\rm a}-\pi^2s^4\right|
 \le \int_N(d\widehat A)^2 .
\]
The bound uses the original comparator density because the change of variables moves the integration region. The gauge does not affect the boundary integral.

In the reserved patch take a nonnegative smooth transverse bump \(q(t,W)\) supported away from its boundary, with positive \(dt\wedge\omega\) integral. For \(|\varepsilon|\) below a fixed positive bound, a compactly supported radial flow in the patch at fixed \((t,W)\) takes \(I_0\) to \(I_0+\varepsilon q(t,W)\). Use the velocity \(\varepsilon q(t,W)\partial_I\) multiplied by a radial cutoff equal to one along those short motions. Pulling \(A_{\rm a}\) back by this diffeomorphism adds \(\varepsilon q\,dt\) on the cut patch. By Stokes for the compactly supported cross term, the signed cut integral changes by
\[
       2\varepsilon\int q\,dt\wedge\omega .
\]
The quadratic term vanishes because both factors contain \(dt\). The available positive and negative changes depend only on the reserved patch. Choose the tube supports small enough first and then choose \(\varepsilon\) to cancel the signed error exactly. This yields a positive comparator on the original \(B_s\) with its two-sided collar, full native primitive on the crossing neighborhood, full prior held germs, and exact Hopf flux on \(S_s\). The auxiliary radial shift is entirely inside the free patch. [E38 graph flux sign](RETURN_E38_MATCHED_COMPLEMENT_20261201.md#conditional-comparison-in-the-specified-filled-ball)

The construction supplies local equality along a regular crossing and its nearby trajectories on the fixed \(A'\). Its supports, action adjustments and scalar retuning are for that patch or a specified finite collection. A comparison of the whole gate, including dynamics away from those neighborhoods, remains the missing E40 input.
