# ACM E17 · Three crossings of the inverse-twisted native cord

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The selected lead was GPT-6.2 Astra/ultra. The bounded E17 launch explicitly specified gpt-6.2-sol and ultra effort. Actual serving variant, effort and tier were unavailable. Baseline `fd274ac32958007de87788c1a8a3aaa609b6adc0`. Working SHA-256 prefixes are `f1205a9ad0c2` for the [frozen request](../research-progress/handoffs/REQUEST_E15_E19_CAP_AND_CORD_20261203.md), `59dd561eec03` for [E09](E09_NATIVE_GUIDE_WORDS_20261202.md), `d2b3949fbd56` for [E10](E10_NATIVE_DISK_TRANSPORT_20261202.md), `9fe7c8e33694` for [E14](E14_CORNER_SPHERE_AND_MERIDIAN_20261202.md) and `afe07dd9cf20` for [E16](E16_BASED_CORNER_WINDINGS_20261203.md). Work in the oriented smooth native four-level with the respective achieved collar, both end maps, marked puncture and all foot disk germs held.

**Result.** In each frozen adjacent placement the unchanged guide crosses the inverse-twisted cord in order \(+,-,+\). The inner pinch always applies. The outside edge word changes with the twist, and the surviving one-letter word fails the signed meridian equation for every integer return winding. Both twist senses give the exclusion.

## The planar cut and its marking

Use \(B=B_3\), \(t=B\cap T\), and the positive foot \(p_i\) with \(i=1\) or \(3\). Use \(u\) for the other positive index and \(p_2\) for the negative foot. Let \(E_i\) be the old circuit around \(p_i\) whose stem closes through \(t\). Let \(W\) be the two-spoke disk containing \(p_1,p_3\) with \(p_2,t\) outside. An oriented planar picture has \(p_3,p_2,p_1,t\) in that counterclockwise order about the central tree, with \(p_2\) above and \(t\) below. The stem runs on the cap side of the chosen spoke and the guide exits the one-foot region before leaving \(W\). This uses the two separately rooted E16 placements. [E16 cut and cap paths](E16_BASED_CORNER_WINDINGS_20261203.md#the-adjacent-stem-and-the-two-cap-basings)

Use \(\kappa=+1\) for a counterclockwise turn as a radial arc leaves \(W\) across the annulus, and \(\kappa=-1\) for a clockwise turn. Let \(\Phi_\kappa\) be this twist and put \(E'_i=\Phi_\kappa^{-1}(E_i)\). For the right twist in the convention of Farb and Margalit the outward traverse has \(\kappa=+1\). In positively oriented annulus coordinates \((\theta,\lambda)\), with \(\lambda\) increasing inward, the right twist subtracts \(2\pi\lambda\). Use monotone profiles constant near the annulus ends. The actual guide \(\alpha_i\) stays fixed throughout. The pair \((E_i,\Phi_\kappa(\alpha_i))\) gives an auxiliary planar picture. To read a based loop from that picture, apply \(\Phi_\kappa^{-1}\) to the loop in the punctured surface and then evaluate it in the original exterior. [Farb–Margalit, §3.1.1, p. 68](https://pagine.dm.unipi.it/~a019210/Farb%20Magalit_Primer%20on%20Teichmuller%20theory.pdf)

The outward arc through the annulus in the auxiliary picture meets both parallel sides of the old stem during its single angular turn. Besides the original station \(z_1\) near \(p_i\), it meets the first stem side at \(z_2\) and the second at \(z_3\). In the physical cut name their inverse images by the same station labels. Along the guide the crossings are outward, inward, outward. Along the positively oriented circuit the order from \(z_1\) is \(z_2,t,z_3\) for \(\kappa=+1\) and \(z_3,t,z_2\) for \(\kappa=-1\). Indeed for increasing angular coordinate the arc meets the side of the stem that leads toward \(t\) on a positive circuit before meeting the side along which that circuit comes back. The cut near \(z_1\), all three \(A\)-foot disks and the \(t\) product are off the twist support.

Make the spanning three-dimensional handlebody by using the old \(T\)-slab and the cord handle over \(E'_i\) completed through the normal interval at \(t\). Its rounded boundary is the auxiliary framed sphere. The model of the cut is the \(A,T\)-exterior with the proper cord drilled. Its group is identified with \(Q=\langle x,y\mid yx^2y^{-1}=x^3\rangle\) by inclusion in the native \(A,T\)-exterior. Drilling the cord leaves this group because the cord has codimension three. With \(B\) still removed, restoring \(B\) in the cut also preserves the group, since a spare parallel of \(T\) outside the slab, punctured at its one \(B\)-point, caps the \(B\)-meridian. That parallel is chosen beyond the offsets of the cord ends. Take the normal products sufficiently small and the sphere inward from the held Whitney collar, as in E14. Base at the inside face of \(z_1\). Identify the other face using the small return detour around the cord handle. Together with the positive transverse crossing it gives the actual positive meridian \(s\), and in the native \(A,T\)-exterior the short crossing and inverse return detour are homotopic relative to endpoints in a small product off \(A,T\). This fixes the E09 radial marking for both faces. [Native cord model](../notes/NATIVE_WHITNEY_GUIDES_AND_CORNER_SPHERES_20261202.md#testing-a-smooth-transverse-sphere-at-the-positive-corner) · [E14 collar placement](E14_CORNER_SPHERE_AND_MERIDIAN_20261202.md#construction-and-intersections) · [E16 sign and detour](E16_BASED_CORNER_WINDINGS_20261203.md#the-positive-crossing-and-normal-form)

## The transported edge generators

In the star marking write \(L_k=b_k m^{\epsilon_k}b_k^{-1}\), with \(\epsilon=(+,-,+)\), \(L_t=y\), \(m=x^{-1}y^2xy^{-3}\) and
\[
 (b_1,b_2,b_3)=(x^{-24}y^2,\ x^{-24}y^2x^{-9},\ x^{-24}).
\]
The literal positive puncture relation is \(L_3L_2L_1L_t=1\). In the \(z_1\) marking put
\[
 a=m,\qquad U_i=b_i^{-1}L_u b_i,\qquad
 P_i=b_i^{-1}L_2 b_i,\qquad c_i=b_i^{-1}L_t b_i .
\]
Here \(P_i\) and \(c_i\) use the actual paths from \(z_1\) back to the tree and along the negative-foot spoke and E16 cap approach respectively. For the cyclic cut at the alternate's cap, the extra prefix around all three \(A\)-feet reads \(L_t^{-1}\) by the literal puncture relation. After twisting it still reads the inverse of the transported cap loop. Thus it commutes in the cap basing both times. The calculation uses the E16 cap approach, including the chosen cap side of the outer circuit.

The inside circuit continues to read \(a\). The old outside circuit, based on the guide spoke, reads \(a c_1\) on the first and \(c_3 a\) on the alternate. To transport the cap loop use the positive boundary of \(W\) approached along the cap stem, denoted \(\Delta_{S,i}\). Use \(\Delta_{N,i}\) for the boundary approached along the guide toward the negative foot. Cut the disk \(W\) along its two spokes. Beginning at the southern exit one sweeps the eastern \(p_3\) spoke before the western \(p_1\) spoke. Beginning at the northern exit the order is reversed. In the radial \(z_1\) marking this gives

| Guide | \(\Delta_{S,i}\) | \(\Delta_{N,i}\) | Relation at \(z_1\) |
| --- | --- | --- | --- |
| First | \(U_1a\) | \(aU_1\) | \(U_1P_1a c_1=1\) |
| Alternate | \(aU_3\) | \(U_3a\) | \(aP_3U_3 c_3=1\) |

The actual inverse-twisted approach to \(t\) prepends \(\Delta_{S,i}^{-\kappa}\) to the old southern access path, while the same change on the negative-foot access path prepends \(\Delta_{N,i}^{-\kappa}\). These are path identities in the punctured \(B\) obtained by contracting the annular track onto the respective based boundary. Thus the transported letters are
\[
 c'_i=\Delta_{S,i}^{-\kappa}c_i\Delta_{S,i}^{\kappa},
 \qquad
 P'_i=\Delta_{N,i}^{-\kappa}P_i\Delta_{N,i}^{\kappa}.
\]
The paths for \(a,U_i\) stay inside \(W\) and keep their readings. As a combinatorial check, either full relation in the table is conjugated by \(\Delta_{S,i}^{-\kappa}\) after these substitutions. For instance, \(U_1\Delta_{N,1}^n=\Delta_{S,1}^n U_1\) and \(\Delta_{N,1}^n a=a\Delta_{S,1}^n\). On the alternate use \(a\Delta_{N,3}^n=\Delta_{S,3}^n a\) and \(\Delta_{N,3}^n U_3=U_3\Delta_{S,3}^n\). This reads the changed paths in the fixed native \(Q\). It applies the inverse twist to the surface representatives before inclusion.

In the actual cut the outside edge word and the drilled presentation are
\[
 d_{1,\kappa}=a c'_1,\qquad d_{3,\kappa}=c'_3 a,\qquad
 G_{i,\kappa}=\langle Q,s\mid s^{-1}a s=d_{i,\kappa}\rangle.
\]
The direction of the crossing at \(z_1\) gives \(a s=s d_{i,\kappa}\). The height \(h(x)=0,\ h(y)=1\) gives \(h(a)=-1\), \(h(d_{i,\kappa})=0\). Each outside element has infinite order by its nonzero affine translation in the table below. Thus both included cyclic edge groups inject.

## The three cut factors

On each face use the paths from \(z_1\) to \(z_2,z_3\) along \(E'_i-\{t\}\) in a fixed parallel section. At a station the two face paths are joined by the same product-normal crossing connector. The connectors can be slid along the cord between these stations clear of all punctures and \(t\). The outward crossings give \(s\), and the inward crossing gives \(s^{-1}\), in the common basing. Closing the guide segments using these face paths gives, in order, \(q_1\) on the outside, \(q_2\) on the inside, and \(q_3\) on the outside with the \(A\)-return and the fixed detour at the first station. The based boundary is
\[
 \gamma_i(j)=s q_1 s^{-1}q_2 s q_3.
\]

For the first segment, start at the original guide exit and close from \(z_2\) along the stem opposite the \(t\) interval. In the annular picture the segment from the northern exit to the first stem side sweeps the western sector for \(\kappa=+1\) and the eastern sector for \(\kappa=-1\). The closing path skirts the one-foot disk, so the sector loop encloses just the unused foot if that foot is on that side, and encloses no punctures otherwise. When it encloses the unused foot, a path inside the sector to that foot retracts to the original unused spoke approached from \(z_1\) along the guide toward the tree. The sign follows the angular sweep. For the second segment, the short arc across the stem from \(z_2\) to \(z_3\) follows the inside contour through the cap-side turn on the inside of \(t\). Closing along the paths avoiding \(t\) runs once around the chosen foot with direction \(\kappa\). Both closed loops retract into \(W\) across its annulus and have representatives in the inner disk with the two feet deleted. The inverse twist fixes those representatives relative to \(z_1\).

For \(q_3\), include each literal cut segment in the \(A,T\)-exterior. The coherent face paths cancel when the short connectors are restored. Each small meridian around the side of the cord bounds in this larger exterior. The product of the three elements in \(Q\) is therefore the original guide word \(w_i(j)=v_i a^j\), where \(v_1=x^{-9}\) and \(v_3=y^2x^{-9}\). This argument uses the fixed physical guide and E09 seam return. The equality is a calculation of the individual cut factors in \(Q\) before gluing the cut.

| Guide | \(\kappa\) | \(q_1\) | \(q_2\) | \(q_3\) |
| --- | ---: | --- | --- | --- |
| First | \(+1\) | \(1\) | \(a\) | \(a^{-1}v_1a^j\) |
| First | \(-1\) | \(U_1^{-1}\) | \(a^{-1}\) | \(a U_1v_1a^j\) |
| Alternate | \(+1\) | \(U_3\) | \(a\) | \(a^{-1}U_3^{-1}v_3a^j\) |
| Alternate | \(-1\) | \(1\) | \(a^{-1}\) | \(a v_3a^j\) |

## Pinches and the signed meridian equation

Write \(d=d_{i,\kappa}\). The first pair \(s q_1 s^{-1}\) pinches exactly in the two rows with \(q_1=1\). In the other rows \(h(q_1)=\pm1\) excludes membership in \(\langle d\rangle\). The second pair \(s^{-1}q_2s\) always pinches to \(d^\kappa\). When either pair can be reduced first, the relation \(a^\kappa s=s d^\kappa\) gives the same result. At the cyclic closing pair the two letters both have sign \(+\). After the pinch, one positive stable letter remains in the cyclically reduced word
\[
 sK_i v_i a^j,\qquad K_i=q_1d^\kappa a^{-\kappa}q_1^{-1}.
\]

For a one-letter word \(s w\), a conjugator to \(s\) can be taken in \(Q\). The vertex \(Q\) lies on both axes in the Bass–Serre tree, since powers of these two words and of their inverses are reduced. A conjugator can be multiplied by a power of \(s\) to fix that vertex. Writing \(g^{-1}s g=s w\) for \(g\in Q\), the reduction of \(s^{-1}g^{-1}s\) then requires \(g^{-1}=a^n\), giving \(w=d^n a^{-n}\). Conversely this equation supplies that conjugator. The stable-letter exponent excludes \(s^{-1}\). For \(w=K_i v_i a^j\), height forces \(n=H-j\) with \(H=h(v_i)+\kappa\). The signed equation is therefore equivalent to
\[
 K_i v_i a^H=d^{H-j}.
\]
[E16, length-one criterion in the same orientation](E16_BASED_CORNER_WINDINGS_20261203.md#all-integer-windings)

Apply the homomorphism \(x(z)=z+1,\ y(z)=3z/2\). Use composition \(fg(z)=f(g(z))\) on these affine images. The images of \(a,U_1,U_3\) have slope \(2/3\) and intercepts \(5/4,5/9,45/16\), respectively. The images of \(c_1,c_3\) have slope \(3/2\) and intercepts \(-16/3,-12\). The transported edge words and the left side of the last equation are translations. In the following table the intercept ratio would have to be the integer \(H-j\).

| Guide | \(\kappa\) | \(H\) | Translation of \(d\) | Translation of \(K_i v_i a^H\) | Ratio |
| --- | ---: | ---: | ---: | ---: | ---: |
| First | \(+1\) | \(1\) | \(-137/24\) | \(-461/24\) | \(461/137\) |
| First | \(-1\) | \(-1\) | \(-257/324\) | \(-241/54\) | \(1446/257\) |
| Alternate | \(+1\) | \(3\) | \(-1383/64\) | \(-1233/32\) | \(822/461\) |
| Alternate | \(-1\) | \(1\) | \(-241/48\) | \(-257/48\) | \(257/241\) |

A geometric singleton on the specified sphere would give the signed meridian conjugacy by puncturing the disk. The four noninteger ratios exclude such a singleton even for a smooth immersed filling with the fixed boundary. The algebraic intersection is \(+1\) in the chosen coorientation, so any transverse filling has at least three sphere intersections. A smooth embedded framed Whitney disk with several auxiliary-sphere intersections remains open on the original marked level. [E14, meridian criterion and its geometric scope](E14_CORNER_SPHERE_AND_MERIDIAN_20261202.md#what-a-positive-meridian-test-would-give)
