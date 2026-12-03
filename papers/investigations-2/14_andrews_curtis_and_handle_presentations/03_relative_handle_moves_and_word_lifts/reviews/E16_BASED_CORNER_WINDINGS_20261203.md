# ACM E16 · The signed edge words and all windings of the original corners

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The lead selection was GPT-6.2 Astra/ultra. This bounded E launch explicitly specified gpt-6.2-sol and ultra effort. Actual serving variant, effort and tier were unavailable. Baseline `fd274ac32958007de87788c1a8a3aaa609b6adc0`. Working SHA-256 prefixes were `f1205a9ad0c2` for the [frozen request](../research-progress/handoffs/REQUEST_E15_E19_CAP_AND_CORD_20261203.md), `69935d81f710` for the [three-point construction](../notes/THREE_INTERSECTIONS_ON_THE_NATIVE_TRACE_20261202.md), `59dd561eec03` for [E09](E09_NATIVE_GUIDE_WORDS_20261202.md), `d2b3949fbd56` for [E10](E10_NATIVE_DISK_TRANSPORT_20261202.md), `9fe7c8e33694` for [E14](E14_CORNER_SPHERE_AND_MERIDIAN_20261202.md) and `f9e40e8b3c30` for [SHC E23](../../../08_last_circle_proof/03_smooth_handle_cancellation/notes/E23_UPPER.md).

For each original guide, the adjacent once-crossed cord specified below gives an outward positive crossing and a one-foot edge image \(m\) in the guide's E09 basing. The other edge image has cyclic \(y\)-length eight on the first guide and zero on the alternate. For every integer winding on the \(A\)-return, the proper boundary fails the signed meridian equation for its corresponding sphere. This excludes even a smooth immersed disk with exactly one intersection with that sphere.

## The adjacent stem and the two cap basings

Use the oriented smooth native middle level, with \(B=B_3\), the marked puncture, both end maps, the unused positive crossing, and the respective E10 Whitney collar and normal corner germs held. Write \(t=B\cap T\). Orient small circuits of the feet and of \(t\) as positive boundary circles of their disks in the oriented \(B\). Use path multiplication in traversal order. In the common native group
\[
 Q=\langle x,y\mid yx^2y^{-1}=x^3\rangle,\qquad
 m=x^{-1}y^2xy^{-3},
\]
the positive meridians of \(A,T\) are \(m,y\). Set
\[
 (b_1,b_2,b_3)=(x^{-24}y^2,\ x^{-24}y^2x^{-9},\ x^{-24}),
 \qquad L_k=b_k m^{\epsilon_k} b_k^{-1},\quad
 (\epsilon_1,\epsilon_2,\epsilon_3)=(1,-1,1).
\]
The star's oriented punctured disk has the literal positive circuit \(L_3 L_2 L_1=y^{-1}\). Cap that outside circuit in the native reversing seam. Reading all four positive loops in the resulting four-punctured \(B\) gives
\[
 L_3 L_2 L_1 L_t=1,\qquad L_t=y.
\]
Here \(L_t\) uses the path from the star root to the cap through its outer boundary basing. The sign at \(t\) is \(+1\). [Three-point factorization](../notes/THREE_INTERSECTIONS_ON_THE_NATIVE_TRACE_20261202.md#the-three-factor-identity) · [E09 physical paths](E09_NATIVE_GUIDE_WORDS_20261202.md#physical-basing-corner-orientation-and-winding) · [SHC E23 cap transport](../../../08_last_circle_proof/03_smooth_handle_cancellation/notes/E23_UPPER.md)

Use a planar cut with the positive traversal ordered \(3,2,1,t\). The stem approaches \(p_i\) parallel to its radial spoke in the sector joining that spoke to the cap side of the cut. Separate the stem from the spoke so that the guide exits the small disk at \(p_i\) across the foot circuit. Complete the circuit along the short diameter through the positive \(T\)-point. In the planar cut the inner push-off bounds just the foot disk, and the outer push-off follows the boundary of the neighborhood of the foot and cap disks joined by the stem. Collapse the two sides of the strip to that stem. The foot-side starting point on the spoke is the cut point for both contours. For the first guide the cap branch follows the foot branch in the positive traversal. For the alternate it precedes the foot branch. Use the corresponding adjacent blocks of the positive traversal.

| Positive foot | Cut order for the outside contour | Selected block at the star root | Complementary block |
| --- | --- | --- | --- |
| \(p_1\) | \(3,2,\underline{1,t}\) | \(L_1L_t\) | \(L_3L_2\) |
| \(p_3\) | \(\underline{t,3},2,1\) | \(L_tL_3\) | \(L_2L_1\) |

The alternate uses the cyclic cut immediately before \(t\). In the original root letters its full relation is \(L_t(L_3L_2L_1L_t)L_t^{-1}=1\). If a second root is put along the outer contour before \(t\), its short connection to the original root is through the central disk. The long approach along the old contour differs by the prefix \(P=L_3L_2L_1=L_t^{-1}\). Transport with that long path conjugates all letters by \(P\), so recovering the old-root letters requires conjugation by \(P^{-1}\). The cap meridian commutes with that prefix. The \(p_3\) loop uses its old spoke from the original root.

Write \(\rho_i\) for the spoke path from the old root to the radial station, and \(\rho_t\) for the outer path from the same root to the cap circle. The connector in either block is the rounded path represented by \(\rho_i^{-1}\rho_t\) in its specified sector. For example the first block, based back at the radial station, is \(\mu_i(\rho_i^{-1}\rho_t)\mu_t(\rho_t^{-1}\rho_i)\), where \(\mu_i,\mu_t\) are the unwhiskered positive circles. This is the boundary of the two disks joined by the stem, read from the spoke after contraction of the strip sides. The alternate begins with \((\rho_i^{-1}\rho_t)\mu_t(\rho_t^{-1}\rho_i)\) and completes \(\mu_i\) last. Both open connectors are read separately at their respective radial stations.

At the crossing, extend the E09 seam reference \(\tau_i\) by the small radial segment. In the filled view of the cut this is the basing of the crossing station. The star-to-station path is represented by \(b_i\) times that reference. Thus the two paths from the radial station to the cap side read, as based positive meridians, \(c_i=b_i^{-1}L_t b_i\). This specifies the loop even if the open path used in the free boundary-circle isotopy is supplied only as a connector. More explicitly, if \(\sigma_t\) is any independent reference path ending at the same cap meridian basepoint and representing \(y\) as its based meridian, the actual outer path has the form \(\kappa\,\sigma_t\), with \(\kappa y\kappa^{-1}=y\). No open equality \(\kappa=1\) is needed. In \(Q\) such a \(\kappa\) is a power of \(y\). It preserves the oriented \(y\)-axis and, after removal of its integer shift along that axis, belongs to the vertex group \(\langle x\rangle\). The affine action \(x(z)=z+1,\ y(z)=3z/2\) shows that only its zero power commutes with \(y\) in that vertex group. A stem through a different region of the cut would require its own endpoint path calculation.

In particular, the two included edge words, oriented positively in \(B\) and based by the radial station, are
\[
\begin{array}{c|c|c|c}
i & c_i & a_i\ \text{(inside)} & d_i\ \text{(outside)}\\ \hline
1 & y^{-1}x^{-8}y^2 & m & m c_1=x^{-1}y^2xy^{-4}x^{-8}y^2\\
3 & yx^{-8} & m & c_3m=y^3x^{-3}y^{-3}.
\end{array}
\]
The \(c_i\) simplifications use \(x^{24}yx^{-24}=yx^{-8}\). The last equality uses \(y^2x^4=x^9y^2\). The complementary words are \(d_1=b_1^{-1}(L_3L_2)^{-1}b_1\) and \(d_3=b_3^{-1}(L_2L_1)^{-1}b_3\). In the first basing \(d_1 a_1^{-1}=m c_1 m^{-1}\), and in the alternate \(d_3 a_3^{-1}=c_3\).

## The positive crossing and normal form

Use the cut along the three-dimensional spanning handlebody in the \(A\)-exterior. The spare parallel of \(T\) kills the \(B\)-meridian when restoring \(B\) away from the corner sphere, as in the native construction. After restoration the cut group is \(Q\), identified by inclusion into the \(A,T\)-exterior after shrinking the cut slab and drilling its proper cord. The proper cord has codimension three and its tube removal induces an isomorphism on \(\pi_1\) by relative general position for maps of dimensions one and two. The two positive circuits above are the inside and outside lifts of the generator of the spanning handlebody. Use a sufficiently small product so the pushed-off guide has a single crossing along the radial spoke, off the reserved foot disk. Extra winding can be supported on the \(A\)-return, away from that product. [Native cord model](../notes/NATIVE_WHITNEY_GUIDES_AND_CORNER_SPHERES_20261202.md#testing-a-smooth-transverse-sphere-at-the-positive-corner) · [E14 group via cap carves](E14_CORNER_SPHERE_AND_MERIDIAN_20261202.md#the-group-with-the-corner-sphere-drilled)

Choose the coorientation of the handlebody pointing out of the one-foot region at the crossing. Give the sphere the resulting boundary orientation. A positive meridian crosses the handlebody in the coorientation direction. Indeed, in the oriented normal plane to its boundary, take the coorientation followed by the outward tangent of the handlebody as the positive basis. A positive circle crosses the inward radial half-line along the coorientation. The primary follows \(B\) from \(p_i\) toward \(p_2\), so its actual crossing is positive in this convention.

At the inside station let \(e\) be the short crossing path to the outside station, and let \(u\) be the small return detour in the cut from outside to inside, on a transverse disk of the cord handle. Then \(s=e u\) is the positive sphere meridian. An outside loop \(d^+\) at the outside station reads \(d=u^{-1}d^+u\) at the inside station. Transport along the handle gives \(a e=e d^+\), hence \(a s=s d\). In the \(A,T\)-exterior \(eu\) is trivial in its small disk. Thus the two actual edge inclusions and the winding words share the radial marking, with no extra element inserted by \(u\). With \(a=a_i,\ d=d_i\), the drilled group and guide are
\[
 G_i=\langle Q,s\mid s^{-1}a s=d\rangle,\qquad
 \gamma_i(j)=s w_i(j),\qquad
 w_i(j)=v_i m^j,\qquad
 (v_1,v_3)=(x^{-9},y^2x^{-9}).
\]
In fact if the remainder of the cut guide after \(e\) is \(f_j\), the \(Q\)-factor is \(u^{-1}f_j\). In the native \(Q\) marking it is exactly the E09 word, since the small crossing and its detour agree there. The \(m^j\) is appended as the \(A\)-return arrives at the inside station. Changing the common reference path conjugates the three \(Q\)-elements together. In the convention \(\tilde s a\tilde s^{-1}=d\) used by E14, \(\tilde s=s^{-1}\) and the guide crosses with exponent \(-1\) in \(\tilde s\). Reversing the oriented guide gives the inverse word. [E09 return and winding](E09_NATIVE_GUIDE_WORDS_20261202.md#physical-basing-corner-orientation-and-winding)

Both edge maps are injective. The height \(h(x)=0,\ h(y)=1\) gives \(h(a)=-1\). The alternate \(d_3\) is conjugate to \(x^{-3}\), of infinite order. The first \(d_1\) is hyperbolic in the native \(Q\)-tree, as the cyclic reduction below checks.

## All integer windings

Conjugacy of \(s w\) to the positive \(s\) is equivalent to \(w=d^{-n}a^n\) for some \(n\in\mathbb Z\). In the tree of \(G_i\), the vertex \(Q\) lies on the axes of \(s w\) and \(s\), both of length one. A conjugator sending the first axis to the second can be shifted by a power of \(s\) to fix \(Q\), since this power acts transitively on vertices of the second axis. Thus write \(q^{-1}s q=s w\) with \(q\in Q\). Reduction of \(s^{-1}q^{-1}s\) forces \(q=a^n\), and the relation gives the stated equation and its converse. The exponent homomorphism of the added stable letter excludes conjugacy to \(s^{-1}\).

Since \(h(d)=0\), write \(h_i=h(v_i)\) with \(h_1=0,\ h_3=2\). Height forces \(n=j-h_i\). The common right-hand placement of \(m^j\) and \(a^n=m^n\) reduces the exact meridian equation to
\[
 v_i m^{h_i}=d_i^{\,h_i-j}.
\]

On the first guide \(d_1\) has cyclic representative \(y^2x^{-1}y^2xy^{-4}x^{-8}\). The two opposite turns have exponents \(1,-8\), so neither pinches in \(Q\). Its cyclic \(y\)-length is eight. Each nonzero power has positive length, whereas \(v_1=x^{-9}\) fixes the vertex of \(\langle x\rangle\). The zero power is also excluded because \(x^{-9}\ne1\).

On the alternate every power of \(d_3\) fixes a vertex in the native tree. The left side \(v_3m^2\) has a cyclic representative
\[
 x^{-10}y^2xy^{-3}x^{-1}y^2xy^{-1}.
\]
Its positive-to-negative turns have base exponent \(1\), twice. Its negative-to-positive turns have exponents \(-1,-10\), including the cyclic closing turn. The required divisibilities by \(2\) and \(3\), respectively, all fail. The cyclic \(y\)-length is eight, excluding equality. [Clay–Forester–Louwsma, Definition 2.5 and Remark 2.6](https://math.ou.edu/~forester/papers/sclbs.pdf#page=7)

A geometric singleton on the specified corner sphere would give an annulus from the proper boundary to the signed meridian after puncturing the disk. The failed equation excludes this for the original once-crossed cord on each guide for all the stated windings. The exclusions use these two adjacent planar placements and their smooth native group. A multi-crossing cord gives a different normal form. The existence of a smooth Whitney disk with several corner-sphere intersections remains open. [E14, disk criterion](E14_CORNER_SPHERE_AND_MERIDIAN_20261202.md#what-a-positive-meridian-test-would-give)
