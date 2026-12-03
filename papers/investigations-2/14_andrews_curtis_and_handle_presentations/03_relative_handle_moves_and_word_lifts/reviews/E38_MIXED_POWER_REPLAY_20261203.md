# ACM E38 · Independent replay of all powers of the mixed-sign cord twists

3 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded reader designation was GPT-6.2 Sol with ultra effort. Actual serving variant, effective effort and tier were unavailable. Starting checkout `ca6f0cb2c713ae3720c8c4272a6b0d7b8e0ae1c7`. This is the independent B14 calculation from the native products in E09, E14 and E16, the old twist geometry in E17 and E23, and the prescribed first mixed placement in E32. [Frozen B14 test](../research-progress/handoffs/REQUEST_E31_RETAINED_CORE_20261203.md)

**Result.** For each of the two separately placed native guides, hold the entire guide fixed and apply an inverse integer power of a twist about the disk containing its two feet. The cap comparators give rim words \(P_1 a\) at the first guide and \(aP_3\) at the alternate. Each actual boundary has one outward crossing. For arbitrary integer twist parameter \(k\) and \(A\)-return winding \(j\), the signed meridian equation fails the affine test in both placements. There are no integral exceptions requiring a subsequent equality test in \(Q\).

## The two physical placements and their cap comparators

Use the oriented smooth native four-dimensional middle level. Write \(B=B_3\), \(t=B\cap T\), and \(i=1,3\) for the selected positive foot. The guide goes from \(p_i\) to \(p_2\) on \(B\) and returns on the \(A\)-seam with winding \(j\). Hold the foot germs, Whitney collar, \(t\)-cap product, protected ball and both end maps. In the corresponding E16 picture choose the two-foot disk \(W_{i2}\) as a rounded regular neighborhood of the two feet and their guide through the central tree. Its inner rim contains the entire \(B\)-guide, its small push-off, and the single near-foot station. Its thin cap-side annulus meets only the two parallel sides of the old cap stem. The unused positive foot and the cap are outside. The cap exit lies in sector \((1,t)\) on the first and in sector \((t,3)\) on the alternate, with the order measured positively in \(B\). This keeps the original E16 stem on its cap side of the selected spoke. [Native radial guide](E09_NATIVE_GUIDE_WORDS_20261202.md#physical-basing-corner-orientation-and-winding) · [Separate E16 cap sectors](E16_BASED_CORNER_WINDINGS_20261203.md#the-adjacent-stem-and-the-two-cap-basings)

Make the stem sides radial in the annulus and use the map \((\theta,r)\mapsto(\theta-2\pi k f(r),r)\), with angular coordinate increasing positively and radius increasing outward. Take a smooth profile \(f\) equal to 0 near the inner rim and 1 near the outer rim. For integer \(k\) both rims and their neighborhoods are fixed. Apply this diffeomorphism to the old cord in the punctured sheet and keep the guide held. The cap attachments and the station are in the original products. The support lies off the guide, so one outward crossing persists and no new stations arise. The thickening can be chosen for each finite \(k\), using the embedded image of the old stem and the fixed charts at its ends. [E17 sign convention](E17_TWISTED_NATIVE_CORD_20261203.md#the-planar-cut-and-its-marking) · [E32 local construction](E32_ALTERNATE_CORNER_CLASS_20261203.md#the-disk-and-the-marked-cord)

Use the common E09 radial markings. Put
\[
 \begin{gathered}
 Q=\langle x,y\mid yx^2y^{-1}=x^3\rangle,\qquad a=x^{-1}y^2xy^{-3},\\
 (b_1,b_2,b_3)=(x^{-24}y^2,x^{-24}y^2x^{-9},x^{-24}),\qquad
 L_3L_2L_1L_t=1,\quad L_t=y,\\
 v_i=b_i^{-1}b_2,\qquad P_i=b_i^{-1}L_2b_i=v_i a^{-1}v_i^{-1},\qquad
 c_i=b_i^{-1}L_t b_i .
 \end{gathered}
\]
The letters \(L_i=b_i a^{\epsilon_i}b_i^{-1}\) for \(\epsilon=(+,-,+)\) follow the positive boundary orientations in \(B\). In particular \(v_1=x^{-9}\), \(v_3=y^2x^{-9}\), \(c_1=y^{-1}x^{-8}y^2\), and \(c_3=yx^{-8}\).

At either station the two old cap comparators are the opposite sides of the stem strip. The short end crossbars identify their cap endpoints with the basepoint of the same positive cap circle. Contracting the strip gives the old outgoing path \(C_i=\rho_i^{-1}\rho_t\) in its rounded sector and the return path \(C_i^{-1}\), where \(\rho_i,\rho_t\) start at the central star root. To compute the twist, use the inner rim slit where the outgoing cap comparator meets the annulus. Trace the positive rim of \(W_{i2}\) from this slit, with its two spoke cuts opened. On the first, the positive sweep starts between 1 and \(t\), passes the omitted cap and foot 3, and encounters 2 then 1. On the alternate it starts between \(t\) and 3 and encounters 3 then 2, with foot 1 and the cap omitted. Collapsing the remaining tree segments gives the based rim loops below. The order of the separate foot and cap circuits of the outside face still follows the E16 adjacent blocks, first \(1,t\) and alternate \(t,3\).

| Guide | Inside circuit | Positive rim in the radial marking | Old positive outside circuit |
| --- | --- | --- | --- |
| First, \(i=1\) | \(a\) | \(\Delta_1=b_1^{-1}L_2L_1b_1=P_1a\) | \(a c_1\) |
| Alternate, \(i=3\) | \(a\) | \(\Delta_3=b_3^{-1}L_3L_2b_3=aP_3\) | \(c_3 a\) |

In the angular cover, the lift of the twisted outward comparator has angle change \(-2\pi k\) relative to the old path. Slide those turns to the inner rim. For the return comparator traversed from the cap the turn is reversed. The transported paths are \(\Delta_i^{-k}C_i\) and \(C_i^{-1}\Delta_i^k\), respectively, before inclusion in \(Q\). For the alternate's cyclic cut the longer old cap approach has the extra prefix \(L_3L_2L_1=L_t^{-1}\). The surface diffeomorphism transports that relation, so the new long prefix is the inverse of the transported cap meridian and commutes with it. The radial station uses the short central-disk comparison and the foot loop is based on its original spoke. Thus, in the common marked group,
\[
 c_{i,k}=\Delta_i^{-k}c_i\Delta_i^k,
 \qquad d_{1,k}=a c_{1,k},\qquad d_{3,k}=c_{3,k}a.
\]
As a surface check, in the first radial marking the old relation reads \(U_1\Delta_1 c_1=1\), for the unused-foot loop \(U_1\). In the alternate it reads \(\Delta_3 U_3 c_3=1\). In either case the unused-foot exit is in the exterior sector connected to the cap slit without passing an interior spoke. The twist conjugates both exterior loops \(U_i,c_i\) by \(\Delta_i^{-k}\) and fixes the two interior loops. The transformed surface relation is conjugated by \(\Delta_i^{-k}\), consistently with the endpoint comparison. [E16, open stem comparisons and alternate prefix](E16_BASED_CORNER_WINDINGS_20261203.md#the-adjacent-stem-and-the-two-cap-basings) · [E35, single-turn first guide](E35_OPPOSITE_FOOT_CORD_REPLAY_20261203.md#placement-and-cap-endpoint-paths)

## The one-station word before reduction

The cut follows the native three-dimensional body \(H\) given by the fixed \(T\)-slab and a handle over the changed cord. Its oriented rounded boundary is the embedded sphere \(S_{i,k}\) in the plumbed exterior beyond the held collar. A coorientation of \(H\) and the outward tangent within \(H\) along its boundary frame the sphere. The unchanged cap product supplies a spare punctured \(T\)-parallel beyond the cut offsets and attachment patches. It kills the restored \(B\)-meridian in the cut. Removing the remaining proper cord in the \(A,T\)-exterior has codimension three, so the cut group is identified by inclusion with \(Q\), and the cut is connected. [E14, framed sphere placement](E14_CORNER_SPHERE_AND_MERIDIAN_20261202.md#construction-and-intersections) · [Native cut model](../notes/NATIVE_WHITNEY_GUIDES_AND_CORNER_SPHERES_20261202.md#testing-a-smooth-transverse-sphere-at-the-positive-corner)

Let \(e_i:z_i^-\to z_i^+\) be the actual crossing out of the one-foot region and \(u_i:z_i^+\to z_i^-\) the local return detour. The positive meridian is \(s=e_i u_i\). The outside edge loop on its own face, \(d^+\), is identified in the inside basing as \(u_i^{-1}d^+u_i=d_{i,k}\). The normal comparison gives \(a e_i=e_i d^+\) and hence \(s^{-1}as=d_{i,k}\). In the original \(A,T\)-exterior the short connectors \(e_i\) and \(u_i^{-1}\) agree relative endpoints. The sole cut interval \(f_{i,j}:z_i^+\to z_i^-\) is the remainder of the held guide through \(p_2\) and the \(A\)-return. Its closed factor \(u_i^{-1}f_{i,j}\) reads \(b_i^{-1}b_2a^j=v_i a^j\), with winding at the arrival end. For every \(k,j\) the literal cut word and relation are
\[
 \gamma_{i,k}(j)=s v_i a^j,
 \qquad G_{i,k}=\langle Q,s\mid s^{-1} a s=d_{i,k}\rangle .
\]
There is only the one positive letter, with no pinch to reduce. [E09, physical winding](E09_NATIVE_GUIDE_WORDS_20261202.md#physical-basing-corner-orientation-and-winding) · [E16, short connector and meridian sign](E16_BASED_CORNER_WINDINGS_20261203.md#the-positive-crossing-and-normal-form)

## Signed equation and exact arithmetic

Use \(h(x)=0\) and \(h(y)=1\) on \(Q\). Then \(h(a)=-1\), \(h(P_i)=1\), \(h(c_i)=1\) and \(h(d_{i,k})=0\). The inside edge map injects by height and the outside by its nonzero translation below. The exponent of \(s\) excludes conjugacy to the negative meridian. For the positive meridian the axes of \(s\) and \(sw\), with \(w\in Q\), contain the vertex \(Q\) in the Bass–Serre tree. A conjugator taking \(sw\) to \(s\) can be shifted by a power of \(s\) to give \(q\in Q\). Then \(q^{-1}sq=sw\) and Britton reduction of \(s^{-1}q^{-1}s=wq^{-1}\) imply \(q^{-1}=a^n\), so \(w=d_{i,k}^{n}a^{-n}\). This identity also supplies a conjugator. With \(H_i=h(v_i)\) and \(w=v_i a^j\), height forces \(n=H_i-j\). The resulting equation in \(Q\) is
\[
 v_i a^{H_i}=d_{i,k}^{H_i-j},\qquad H_1=0,\quad H_3=2 .
\]
[E16, length-one condition](E16_BASED_CORNER_WINDINGS_20261203.md#all-integer-windings)

Take \(x(\xi)=\xi+1\), \(y(\xi)=3\xi/2\), with affine multiplication by composition. Then \(a=(2/3,5/4)\) in slope–intercept notation. Both \(P_i,c_i\) have slope \(3/2\). Since \(v_1=(1,-9)\), \(v_3=(9/4,-81/4)\), and \(a^{-1}=(3/2,-15/8)\), the intercepts of \(P_1,P_3\) are \(21/8,189/32\). The rim elements are translations by \(9/2\) and \(83/16\) respectively. The intercepts of \(c_1,c_3\) are \(-16/3,-12\). Conjugating a slope-\(3/2\) map by \(\Delta_i^{-k}\) adds half the translation of \(\Delta_i^k\) to its intercept. Composing with \(a\) on the side prescribed by the cap comparison yields

| Guide | Translation of \(\Delta_i\) | Translation of \(d_{i,k}\) | Translation of \(v_i a^{H_i}\) |
| --- | ---: | ---: | ---: |
| First | \(9/2\) | \((54k-83)/36\) | \(-9\) |
| Alternate | \(83/16\) | \((83k-324)/32\) | \(-249/16\) |

Neither edge translation vanishes for integer \(k\). The old edges at \(k=0\) translate by \(-83/36\) and \(-81/8\), as in the E16 marking. The first \(k=1\) translation is \(-29/36\), as in E35. [E23, old family affine control](E23_TWIST_POWER_AFFINE_20261203.md#exact-affine-formulas) · [E35, single-turn arithmetic](E35_OPPOSITE_FOOT_CORD_REPLAY_20261203.md#exact-obstruction)

On the first guide, the equality in \(Q\) requires \((54k-83)(-j)=-324\). The denominator \(54k-83\) is coprime to 6, so its only possible values as a signed divisor of \(324=2^2 3^4\) are \(\pm1\). Its residue is 25 modulo 54, excluding both. On the alternate, the requirement is \((83k-324)(2-j)=-498\). The signed divisors of \(498=6\cdot83\) have residues \(0,\pm1,\pm2,\pm3,\pm6\) modulo 83. The coefficient \(83k-324\) has residue 8. These contradictions cover all signs and integer values of \(k,j\).

## Relative class and conclusion

Close the cords by the fixed cap-boundary segment on the one-foot side. At the cap the incoming stem twist gives conjugator homology \(k(e_i+e_2)\) in the free rank-three punctured disk. Any two equal based closures have conjugators differing by a centralizer element whose homology lies in \(\mathbb Z e_i\). Modulo that line these mixed powers have distinct classes \(k e_2\). For the old two-positive-foot family the corresponding classes are \(\ell e_u\), with \(u\) the unused positive index. Equality between the two families at fixed \(i\) forces both powers zero. This is a comparison relative to the actual cap endpoints and foot germs in each separately placed sheet. [E35, cap-relative comparison](E35_OPPOSITE_FOOT_CORD_REPLAY_20261203.md#relative-cord-class) · [E23, old two-positive-foot family](E23_TWIST_POWER_AFFINE_20261203.md#repeated-stations-and-words-in-the-original-marking)

Puncture any proper smooth transverse immersed filling at its intersections with \(S_{i,k}\). The stable-letter exponent of its boundary is the sum of local signs, namely \(+1\). A single hit would give the positive meridian conjugacy excluded above, so the count is at least three. This is a lower bound on each of the specified cut spheres with its held guide collar, for every integer \(k,j\). A classification of one-crossing cords and the existence of an embedded framed Whitney disk with multiple sphere intersections are separate questions. [E14, signed meridian criterion](E14_CORNER_SPHERE_AND_MERIDIAN_20261202.md#what-a-positive-meridian-test-would-give)

## Input versions

| Input | Working SHA-256 prefix |
| --- | --- |
| [Frozen B14 test](../research-progress/handoffs/REQUEST_E31_RETAINED_CORE_20261203.md) | `7d8926c7ead989e4` |
| [E09](E09_NATIVE_GUIDE_WORDS_20261202.md) | `59dd561eec03b424` |
| [E14](E14_CORNER_SPHERE_AND_MERIDIAN_20261202.md) | `9fe7c8e33694c0bb` |
| [E16](E16_BASED_CORNER_WINDINGS_20261203.md) | `66e10f40bc0e856e` |
| [E17](E17_TWISTED_NATIVE_CORD_20261203.md) | `d6e264fedd5575a8` |
| [E23](E23_TWIST_POWER_AFFINE_20261203.md) | `db0859b7a3a90907` |
| [E32](E32_ALTERNATE_CORNER_CLASS_20261203.md) | `6d3eb3d3f6905fde` |
| [E35](E35_OPPOSITE_FOOT_CORD_REPLAY_20261203.md) | `9bb6c3e91e997af8` |
| [Native corner construction](../notes/NATIVE_WHITNEY_GUIDES_AND_CORNER_SPHERES_20261202.md) | `d1e904352d883e6f` |
