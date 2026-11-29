# ESD-E22 · A winding-one upper movie with an axis

29 November 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving model and effort unavailable. Bounded geometric construction and exact group calculation on checkout `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8`, using the lead's fixed transport word \(w=ay\). Work in the standard oriented \(S^3\), with oriented knots and embedded oriented bands. Here the axis is held fixed during the movie.

There is an embedded birth-and-fusion movie from the core of a solid torus to a winding-one pattern \(P\). The pattern evaluated on the unknot is unknotted. The pattern is nonlocal in the solid torus, in the sense that it admits no isotopy there to a core with a knot tied into it in a ball. Inserting the movie in an oriented tubular neighborhood of a knot supplies a ribbon upper movie \(K\to P(K)\) and a disjoint reverse cap.

## The marked band

Take an oriented positive Hopf link \(A\cup X\) and set \(V=S^3\setminus\operatorname{int}\nu A\), with \(X\) the core. Take a small ball in \(\operatorname{int}V\) at an arc of \(X\). In it, a split little unknot \(Y\) bounds a disk \(D_Y\) disjoint from \(X\). Choose a reference band \(b_0\) along a disk in this ball, from \(Y\) to \(X\), so that \(D_Y\) and the band together give the disk for sliding the local fusion arc back to \(X\). In local coordinates this is the planar fusion of a small circle and a straight arc by a rectangular strip, with no twists. Fix the orientation on \(Y\) by the desired oriented fusion. Denote the positive meridians of \(A,X,Y\) by \(a,x,y\).

Choose a based point on a small push-off of the initial reference core, near its departure from \(Y\). Use whiskers to the meridian points of \(Y\) and \(X\) along this reference core with the feet pushed off radially. This makes the reference transport word the identity. The \(A\)-whisker and the \(X\)-whisker run together to the Hopf side of the sphere splitting \(Y\) off. They then run in the Hopf exterior, where choice of additional path changes no meridian class because its group is abelian. Thus the based group is \(\langle a,x,y\mid [a,x]\rangle\) with \(a,x\) in the common Hopf factor.

First insert a \(y\) turn made by an ambient isotopy. Use a short tubular chart about the \(Y\) foot, disjoint from \(A,X\), with cylindrical coordinates \((r,\theta,z)\) where \(z\) points along \(Y\). The core of \(b_0\) leaves radially at \(z=0\). Apply the isotopy that sends

\[
(r,\theta,z)\longmapsto (r,\theta-2\pi u f(r)\chi(z),z),\qquad 0\leq u\leq1 ,
\]

where the smooth cutoffs equal one near the foot and vanish at the outside of the chart. Take \(f\) constant near zero and \(\chi=1\) near the whole foot and its short initial radial strip. The chart map is smooth across \(r=0\) and fixes \(Y\) pointwise. Its terminal map is the identity near the foot, so it preserves the chosen radial push-off there. The angular lift of the transported core from that push-off to the chart exit increases by \(2\pi\), giving a positive \(y\) in its based transport. This gives a band \(b_y\) with a straight initial subinterval before that turn. The strip's framing is transported by the isotopy.

Insert the \(a\) turn on a short subinterval of that straight part, beyond the fixed push-off and before the \(y\) turn. Take a small normal meridian disk to \(A\), disjoint from \(X,Y\) and the band core, and join a short interval of its boundary to the chosen core subinterval by a thin embedded strip. Its connecting path runs in a close parallel of the reference whisker through the splitting sphere into the Hopf side. On the \(Y\) side one may separate this path from the turn by a small displacement in the local \(z\)-direction before following the reference whisker. Choose the connecting path off the rest of the core and the link by general position for curves in a three-manifold, and then take the joining strip sufficiently thin. The resulting joined disk has boundary consisting of the original short subinterval and a replacement arc. Arrange its orientation so the replacement arc followed by the reverse of the subinterval represents the positive \(a\)-meridian. The disk interior meets \(A\) once and misses \(X,Y\) and the rest of the core. Smooth the replacement arc. Extend the slide across the disk to an ambient isotopy fixing \(X,Y\), and use it to transport the framing of a sufficiently thin ribbon. This transport takes place in the ambient space that ignores \(A\). The final core and ribbon miss \(A\) and can be chosen in \(\operatorname{int}V\). The two actual windings occur in the order \(a\), then \(y\), as the core is followed from \(Y\) to \(X\). The axis detour lies before any \(y\) winding and its connecting whisker was fixed in the Hopf factor, so the expression is \(ay\) with the fixed foot push-offs.

The resulting framed rectangle \(b\) has exactly the two oriented feet. Birth the circle \(Y\) in its small ball and then use \(b\) for an oriented fusion in a later slab, leaving the axis and the core stationary before their interaction with the band. This produces an annulus from \(X\) to \(P\) in \(V\times I\), and its two product collars are disjoint from the axis cylinder. The class of \(P\) in \(H_1(V)\) is \([X]+[Y]=[X]\) because the oriented saddle gives the corresponding homology relation. For any oriented tubular embedding taking the core to \(K\), the same construction yields \(K\to P(K)\). In reverse time, the split circle \(Y\) has its cap disk in the original small ball, disjoint from the stationary core. Use the ordinary single-level Morse maximum above the dual saddle and keep the events in separate slabs.

To compute \(P(U)\), forget \(A\) and use its detour disk to slide the replacement arc and the transported strip back to their original subinterval, fixing \(X,Y\). This recovers \(b_y\). The inverse local rotation recovers \(b_0\) as a framed attached rectangle. The reference surgery is isotopic to \(X\) using \(D_Y\) and the planar strip, so \(P(U)=U\).

## Trace exterior and nonlocality

Let \(E\) be the exterior in \(S^3\times I\) of the pattern annulus and the axis cylinder. From the lower exterior the birth adds the meridian generator \(y\), and the fusion attaches the complementary index-two handle equating the two transported positive meridians along the band. From the path from \(Y\) to \(X\), the relation is \(y=w x w^{-1}\), with \(w=ay\). Thus

\[
\pi_1(E)=\langle a,x,y\mid [a,x],\;y w x^{-1}w^{-1}\rangle .
\]

From the upper exterior of \(A\cup P\), the complementary handles have indices two and three by reversal. The upper exterior inclusion therefore surjects onto \(\pi_1(E)\). This uses the complementary handle argument with the product axis cylinder disjoint from all local handles. [Gordon, *Ribbon concordance of knots in the 3-sphere*, pp. 157–170](https://doi.org/10.1007/BF01458281)

The abelian deck ring is \(\Lambda=\mathbb Z[s^{\pm1},t^{\pm1}]\), where \(a\mapsto s\) and \(x,y\mapsto t\). In the corresponding Alexander chain complex the degree-one boundary has entries \((s-1,t-1,t-1)\). The two relator rows under the Fox derivative are

\[
(1-t,s-1,0),\qquad(t-1,-st,1+s(t-1)).
\]

The kernel of the degree-one boundary is freely generated by the first row and \(v=(0,-1,1)\), using the coprimality of \(s-1\) and \(t-1\). If \(d=1+s(t-1)\), the second row is the negative of the first plus \(dv\). The trace Alexander module is therefore \(\Lambda/(d)\). It is nonzero, and no nonzero Laurent polynomial in \(t\) alone annihilates it. Evaluation at \(s=-1/(t-1)\) maps \(\Lambda/(d)\) to \(\mathbb Q(t)\) and sends any such polynomial to itself. [Fox, *Free Differential Calculus I*, pp. 547–560](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/fox1.pdf)

For a local tie on the core by some knot \(L\), its value on the unknot is \(L\) with its prescribed orientation. Here this would force \(L=U\), so \(A\cup P\) would be isotopic to the Hopf link. Its exterior group \(\mathbb Z^2\) cannot surject onto \(\pi_1(E)\), whose commutator subgroup has the nonzero abelianization \(\Lambda/(d)\). Thus this pattern is nonlocal. This comparison establishes winding, nonlocality and the upper movie. The knot type and primeness of \(P(K)\) for a nontrivial companion require separate checks.
