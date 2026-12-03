# ACM E23 · The signed meridian test for all powers of the native cord twist

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The selected lead was GPT-6.2 Astra/ultra. The E17 reader launched as gpt-6.2-sol with ultra effort and continued in that role for E23. Actual serving variant, effort and tier were unavailable. Baseline `fd274ac32958007de87788c1a8a3aaa609b6adc0`. Working SHA-256 prefixes are `877f87975f3b` for the [frozen request](../research-progress/handoffs/REQUEST_E15_E19_CAP_AND_CORD_20261203.md), `d6e264fedd55` for [E17](E17_TWISTED_NATIVE_CORD_20261203.md), `66e10f40bc0e` for [E16](E16_BASED_CORNER_WINDINGS_20261203.md) and `59dd561eec03` for [E09](E09_NATIVE_GUIDE_WORDS_20261202.md). Work in the oriented smooth native level. Hold the guide collars, all foot germs, the marked puncture and both end maps.

For either adjacent native cord, apply the inverse \(k\)-th power of the same two-foot twist, for any integer \(k\ne0\). The physical guide is fixed. Its \(2|k|+1\) crossings reduce to a one-letter word, which fails the signed meridian equation for every integer \(A\)-return winding. The exclusion follows from two rational functions and divisibility, with no bound on \(|k|\).

## Repeated stations and words in the original marking

Use the \(z_1\) radial root and the two separate planar placements of E17. Write \(a=m\), \(U=U_i=b_i^{-1}L_u b_i\) for the based unused positive foot, \(c_i=b_i^{-1}L_t b_i\) for the cap, and \(Q\) for the fixed native vertex group. Put \(r=|k|\), \(\epsilon=\operatorname{sign}(k)\) and \(h_i=h(v_i)\), so \(h_1=0\), \(h_3=2\), \(v_1=x^{-9}\), \(v_3=y^2x^{-9}\). Write \(z_0\) for the first station at the original spoke. The direct physical cut has the inverse-twisted cord. For the intersection diagram use the equivalent planar picture with the old cord and the \(k\)-times twisted guide. A positive turn of this auxiliary guide is counterclockwise on the outward traverse of the annulus. Literal loops from that picture are carried back by the inverse surface twist before evaluation in \(Q\). [E17 marking and orientation](E17_TWISTED_NATIVE_CORD_20261203.md#the-planar-cut-and-its-marking)

On the guide the order is \(z_0,I_1,O_1,\ldots,I_r,O_r\), with \(I_\ell\) inward and \(O_\ell\) outward. The first crossing at \(z_0\) is outward. Along the positive cord the order for \(k>0\) is \(z_0,I_1,\ldots,I_r,t,O_r,\ldots,O_1\), with the \(I\) and \(O\) blocks interchanged for \(k<0\). This follows by taking the annulus profile strictly monotone across the crossing region and keeping the two stem sides parallel. Each turn meets the two sides in sequence, and each successive turn is farther out in the annulus. For each fixed finite \(k\), choose the cord product small enough to separate the stations and retain the prescribed collar as in E17. Use parallel face paths along the new cord with \(t\) removed, all based at \(z_0\), and take the normal connectors of E17. The \(A\)-return winding is supported away from the product.

The interval \(I_\ell\) to \(O_\ell\) crosses the inside of the stem. Closing along the face paths through \(z_0\) encloses the chosen foot with sign \(\epsilon\), so it reads \(a^\epsilon\). The outside interval \(O_\ell\) to \(I_{\ell+1}\) goes around the annulus except for the stem sector. The closing path on the outside face goes through \(z_0\) and leaves the one-foot disk outside that interval's swept sector. The loop encloses precisely the unused positive foot, with a spoke to it through the central tree and sign \(\epsilon\). Its word is \(U^\epsilon\). Both kinds of closed loop retract to the inner two-spoke disk, where the inverse twist fixes the representatives. The initial outside interval to \(I_1\) is the E17 sector, with word \(q=U^\epsilon\) in the cases \((i,\epsilon)=(1,-1),(3,+1)\) and \(q=1\) otherwise. The final outside interval contains the \(A\)-return. In the \(A,T\)-exterior the paired station paths cancel after restoring the short crossing connectors, and the calibration detour at \(z_0\) agrees there with the short connector. Thus the cut factors in traversal order multiply in \(Q\) to the unchanged word \(v_i a^j\). In particular, with
\[
 M_\eta=q(\eta^\epsilon U^\epsilon)^{r-1}\eta^\epsilon,
\]
the final factor is \(q_f=M_a^{-1}v_i a^j\). [E17 common face paths](E17_TWISTED_NATIVE_CORD_20261203.md#the-three-cut-factors)

The inside edge generator is \(a\). The outer contour reads \(a c'_1\) on the first guide and \(c'_3 a\) on the alternate, with \(c'_i=\Delta_{S,i}^{-k}c_i\Delta_{S,i}^{k}\), \(\Delta_{S,1}=Ua\) and \(\Delta_{S,3}=aU\). This is transport of the literal south cap approach. Its signed extra path goes \(-k\) times around the two-foot disk in the south basing. The rooted edge relation is \(s^{-1}a s=d\) for the resulting outside generator \(d\). In the cut group the actual boundary is
\[
 s q(s^{-1}a^\epsilon s U^\epsilon)^{r-1}s^{-1}a^\epsilon s q_f .
\]
Each \(s^{-1}a^\epsilon s\) pinches to \(d^\epsilon\). Intermediate exterior intervals \(U^\epsilon\) cannot support an opposite pinch since \(h(U^\epsilon)=-\epsilon\) and \(h(d)=0\). The same height test applies to \(q\) when it is nontrivial. When \(q=1\) the first outer pair can also pinch, with the same subsequent word by \(a^\epsilon s=s d^\epsilon\). The cyclic closing pair has equal positive signs. The resulting word is \(sK v_i a^j\) with \(K=M_d M_a^{-1}\).

The same product formulas hold for both signs of \(k\).
\[
 K=
 \begin{cases}
 (dU)^k(aU)^{-k}, & i=1,\\
 (Ud)^k(Ua)^{-k}, & i=3 .
 \end{cases}
\]
On the first, \(M_\eta=(\eta U)^k U^{-1}\) for \(k>0\) and \((\eta U)^k\) for \(k<0\). On the alternate the respective forms are \((U\eta)^k\) and \((U\eta)^k U\). Thus \(h(K)=k\). The affine calculation below gives \(d\) infinite order, while \(h(a)=-1\) gives the same for \(a\). The signed length-one test in this orientation requires \(K v_i a^j=d^n a^{-n}\), where height forces \(n=h_i+k-j\). The necessary equality is therefore
\[
 K v_i a^{h_i+k}=d^{h_i+k-j}.
\]
The opposite signed meridian has the opposite stable-letter exponent. [E17 signed meridian criterion](E17_TWISTED_NATIVE_CORD_20261203.md#pinches-and-the-signed-meridian-equation)

## Exact affine formulas

Use \(x(\xi)=\xi+1\), \(y(\xi)=3\xi/2\) with affine composition \(fg=f\circ g\), and set \(z=(3/2)^k\). For this paragraph write \(A_0=15/4\) for the affine fixed point of \(a\) and \(B_i,C_i,L_i,F_i\) for the fixed points in the table. Both \(a,U\) have slope \(2/3\) and \(c_i\) has slope \(3/2\). The conjugate \(c'_i\) has fixed point \(L_i+z^2(C_i-L_i)\) because \(\Delta_{S,i}^{-k}\) has slope \(z^2\). Hence the translation of \(d\) is
\[
 D_1=\frac{A_0-L_1-z^2(C_1-L_1)}3=\frac{15-98 z^2}{36},
 \qquad
 D_3=\frac{A_0-L_3-z^2(C_3-L_3)}2=-\frac{15+147 z^2}{16}.
\]

| Guide | \(B_i\) for \(U\) | \(C_i\) for \(c_i\) | \(L_i\) for \(\Delta_{S,i}\) | \(F_i\) for \(aU\) or \(Ua\) |
| --- | ---: | ---: | ---: | ---: |
| First | \(5/3\) | \(32/3\) | \(5/2\) | \(35/12\) |
| Alternate | \(135/16\) | \(24\) | \(45/8\) | \(105/16\) |

The fixed point of \(dU\) on the first guide is \(B_1+3D_1\), and that of \(Ud\) on the alternate is \(B_3+2D_3\). Their \(k\)-th powers have slope \(1/z\). The \((-k)\)-th power of \(aU\) or \(Ua\) has slope \(z^2\) and fixed point \(F_i\). The final factor \(v_i a^{h_i+k}\) takes \(0\) to \((3/2)^{h_i}(A_0-9)-A_0/z\) and has slope \(1/z\). Consequently \(K v_i a^{h_i+k}\) is a translation. With \(\beta_1=3\), \(\beta_3=2\) its intercept is
\[
 N_i=z(3/2)^{h_i}(A_0-9)-A_0+(z^{-1}-z)F_i
       +(1-z^{-1})(B_i+\beta_i D_i).
\]
Substitution cancels the \(z\) and \(z^{-1}\) terms and leaves
\[
 N_1=-\frac{5+49 z^2}{6},\qquad N_3=\frac{45-294 z^2}{16}.
\]
The affine equation would require \(R_i(z)=h_i+k-j\).
\[
 R_1(z)=\frac{N_1}{D_1}=3+\frac{75}{98z^2-15},
 \qquad
 R_3(z)=\frac{N_3}{D_3}=2-\frac{75}{15+147z^2}.
\]
At \(k=\pm1\) these recover all four E17 ratios.

## Integrality over all twist powers

For \(k\ge0\), \(z^2\ge1\). The first denominator \(98z^2-15\) is at least \(83\), and the alternate denominator \(15+147z^2\) is at least \(162\). Thus \(3<R_1<4\) and \(1<R_3<2\). The row \(k=0\) also agrees with the one-crossing control.

For \(k=-r<0\), put \(p=4^r\) and \(q_0=9^r\). The first correction is
\[
 R_1-3=\frac{75q_0}{98p-15q_0}.
\]
Its denominator is coprime to \(3\) and \(5\), by reduction modulo each of these primes, and in particular is nonzero. Integrality would force it to be \(1\) or \(-1\). Since \(r\ge1\), the denominator is \(1\bmod 8\), leaving only \(1\). Reduction modulo \(7\) would now give \(-2^r=1\bmod 7\). The powers of \(2\) modulo \(7\) cycle through \(1,2,4\), so this is impossible. On the alternate,
\[
 2-R_3=\frac{25q_0}{5q_0+49p}.
\]
The denominator is again coprime to \(3\) and \(5\), and is greater than \(1\). It cannot divide \(25q_0\). These checks also ensure the two edge translations \(D_i\) are nonzero for all the tested powers, giving the claimed infinite-order outside inclusions.

The fixed proper boundary consequently fails the singleton test against the sphere from this cord for every stated \(k,j\) on each guide. The algebraic intersection remains \(+1\), so at least three intersections are required for any transverse immersion on these placements. The calculation leaves other cord families and a smooth clean Whitney disk with several auxiliary-sphere intersections open. [E14 smooth singleton criterion](E14_CORNER_SPHERE_AND_MERIDIAN_20261202.md#what-a-positive-meridian-test-would-give)
