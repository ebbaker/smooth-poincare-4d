# NSV-E15a · Pole-supported seed on the restored background

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The fixed E packet designates `gpt-6.2-sol`/ultra. Actual serving variant and effort were unavailable. The freeze identifies base `fe5ddadc2805` plus the first-horizon work. The checkout was `7d7a0b949290`; the calculation uses the [B04 marked metric](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) (`d87dc4f71886`), [E24 corrected primitive](../../../../master-2/notes/E24_COUPLED_END_20261129.md) (`2647d9e3928d`) and [E11 restored solve](E11_RESTORED_CRADLE.md) (`76ca9452e634`). This is a working derivation for the original oriented smooth Riemannian specimen, with its original pole, unit coefficient \(u_1\) and two belt framings. [Frozen packet](../research-progress/handoffs/REQUEST_R10_R11_20261129.md)

For a seed \(A\), put \(E^2=\|P^-_{h_Y}dA\|^2_{L^2(Y\setminus\{p\},h_Y)}\). With the prescribed B04 step on \(8\le r\le16\), \(E^2<74{,}349\). A wider smooth cutoff inside the original pole ball gives **\(E^2<1{,}280\)**, still with exactly the E24 primitive on \(r\ge16\). The latter controls the squared field energy on the restored cradle \(W_{3/16}\), including the common collar. The same global bound holds for the squared positive-chiral error of this seed on \(Y\).

## Projection and tail in the original chart

Write \(x=y/|y|^2\), \(r=|x|\), \(t=r^{-2}\), and \(v=(x_3^2+x_4^2)/r^2\). Put \(w=tv\), \(\sigma=\sin(\sqrt w)/\sqrt w\), \(J=1/\sigma\). In the compact chart \(|y|<1/4\), the metric before the B04 conformal change is the normal-coordinate product of the flat planar face and the unit round sphere. Inversion pulls it back to \(r^{-4}\widehat g\), where \(\widehat g\) has one short direction of length \(\sigma\) along the sphere's angular axis and length one on its Euclidean orthogonal complement. The reflection in the derivative of inversion fixes this angular axis. The orientation of \(Y\) is opposite to raw Cartesian orientation in \(x\). The two-form star and squared energy are unchanged by the positive conformal factor between \(h_Y\) and \(\widehat g\). This permits the same projection on the whole region \(r>4\), including the B04 transition between \(r=8\) and \(16\).

Let \(U=x_1dx^2-x_2dx^1\), \(V=x_3dx^4-x_4dx^3\), and use the E24 formula
\[
 A_*=(fU+gV)/(2\sqrt2),\qquad f=1+t(1+v)/12,\qquad g=-1+tv/12.
\]
Set \(v=\sin^2\chi\), \(c=\cos\chi\), \(s=\sin\chi\), and let \(\alpha,\psi\) be the two polar angles. The coframe \((dr,r\,d\chi,rc\,d\alpha,\sigma rs\,d\psi)\) is positively oriented. The complementary pairs obey \(*e^{02}=-e^{13}\) and \(*e^{03}=e^{12}\). Differentiating \(U=r^2c^2d\alpha\) and \(V=r^2s^2d\psi\) gives the two coefficients of \(P^-dA_*\) in the respective unit basis elements \((e^{02}+e^{13})/\sqrt2\), \((e^{03}-e^{12})/\sqrt2\):
\[
 \begin{aligned}
 R_1&=\frac c2\,[f+(r/2)f_r+J(g+vg_v)]
     =\frac c2 [1-J(1-w/6)],\\
 R_2&=\frac s2\,[J(g+(r/2)g_r)+f-(1-v)f_v]
     =\frac s2 [1+w/6-J].
 \end{aligned}
\]
The squared norm extends smoothly over the polar axes. Write \(\epsilon_\sigma=\sigma-1+w/6\). The alternating sine series gives \(0\le\epsilon_\sigma\le w^2/120\) and \(J\le96/95\) for \(r\ge4\). Since \(J-1-w/6=J[w^2/36-(1+w/6)\epsilon_\sigma]\), with the bracket in \([0,w^2/36]\), we obtain
\[
 |(R_1,R_2)|\le Jw^2/72\le r^{-4}/70.
\]
The integrated volume after the two angular circles is \(2\pi^2\sigma r^3\,dr\,dv\). Consequently the squared tail at \(r\ge16\) is at most \(\pi^2/(2\cdot70^2\cdot16^4)<1.54\times10^{-8}\).

## Uniform estimate for a supported radial cutoff

Let \(\eta\) be a smooth radial step with \(0\le\eta\le1\), zero through \(r=a\), one from \(r=16\) onward, with \(4<a<16\). Define \(A=\eta A_*\) on the chart and zero off it. Then \(P^-dA=\eta P^-dA_*+P^-(d\eta\wedge A_*)\). The second summand has the two coefficients \(r\eta'(cf,sJg)/4\) in the basis above. Accounting for the volume, its squared norm is at most
\[
 \frac{\pi^2}{8}K(a^{-2})\int_a^{16}r^5\eta'(r)^2\,dr,\qquad
 K(t)=1+\frac{t}{9}+\frac{t^2}{144}\left(\frac{11}{12}+\frac{1}{4(1-t/6)}\right).
\]
Indeed the angular factor before taking the supremum in \(r\) is \(\int_0^1 [\sigma(1-v)f^2+vJg^2],dv\). In its first summand use \(\sigma\le1\). In the second use \(Jg^2\le (1-tv/12)^2/(1-tv/6)=1+(tv)^2/[144(1-tv/6)]\). The integrated upper bound is \(K(t)\), increasing for \(0\le t\le1/16\).

For \(I=\int_a^{16}r^5\eta'^2\) set \(X=(22/7)^2 K(a^{-2})I/8\) and \(Z=(22/7)^2/(2\cdot70^2 a^4)\). The latter bounds the squared norm of \(\eta P^-dA_*\) including the tail. By the Hilbert space inequality with \(\tau=1/10{,}000\),
\[
 E^2\le (1+\tau)X+(1+1/\tau)Z. \tag{1}
\]

For \(a=8\) use the actual [B04 assembly step](../../../../investigations-1/07_positive_subcritical_entry/notes/MARKED_CONNECTION_ASSEMBLY.md#one-whole-smooth-trial), \(H(q)=j(q)/(j(q)+j(1-q))\), where \(j(q)=e^{-1/q}\) for \(q>0\) and zero otherwise. Thus \(I=8^4\int_0^1(1+q)^5H'(q)^2\,dq\). Set \(z=1/q-1/(1-q)\), \(b=z^2\). Since \(q^{-1}+(1-q)^{-1}=2+\sqrt{4+z^2}\),
\[
 H'(q)=\frac{z^2+4+2\sqrt{4+z^2}}{2(1+\cosh z)}
 \le B(b):=\frac{8+3b/2}{4+b+b^2/12+b^3/360}.
\]
Here the numerator uses the tangent bound on the square root and the denominator uses the first four nonzero terms of \(\cosh z\). The derivative of the rational function \(B\) is negative for \(b\ge0\), as seen by multiplying by the squared denominator and collecting powers. In particular \(H'\le2\). By reflection about \(q=1/2\), the weight on the half interval is twice \(M(q)=((1+q)^5+(2-q)^5)/2\), which decreases there. On each \([j/64,(j+1)/64]\) in that half interval, evaluate \(M\) at the left endpoint and \(B\) at the right endpoint, since \(z^2\) is decreasing there. Summing the 32 cell bounds, rounding each integral upward to the nearest \(10^{-8}\), gives \(I\le 8^4(1467426445/10^8)\). Equation (1) then gives \(E^2<74{,}349\).

## A larger pole cut with an explicit smooth near-minimizer

Cauchy–Schwarz gives \(\int_a^{16}r^5\eta'^2\ge1/D\) for \(D=\int_a^{16}r^{-5}\,dr=(a^{-4}-16^{-4})/4\). The unflattened weighted minimizer has derivative \(r^{-5}/D\). To flatten both ends while controlling the loss, choose
\[
 a=4001/1000,\qquad b_0=16,\qquad \varepsilon=10^{-6},\qquad
 G(r)=H((r-a)/\varepsilon)H((b_0-r)/\varepsilon).
\]
Use \(\eta(r)=\int_a^r z^{-5}G(z)\,dz/\int_a^{b_0}z^{-5}G(z)\,dz\) between the endpoints, extending it by its constant values outside. This step is smooth with flat jets. Its denominator is at least \(D_-=D-\varepsilon[a^{-5}+(b_0-\varepsilon)^{-5}]>0\). Since \(G^2\le G\), the weighted energy \(I\) is at most \(1/D_-\). Equation (1) gives \(E^2<1{,}280\). Its support has compact-coordinate radius at most \(1000/4001<1/4\), so it lies in the open pole ball and misses both restored cradles and the band between their boundaries. Both cutoff choices have the same corrected end and residue.

The arithmetic comparisons in (1) and the cell sum use rational operations only:

```python
from fractions import Fraction as Q

def squared_bound(a, integral):
    t = a**-2
    angular = 1 + t/9 + t**2/144 * (Q(11, 12) + 1/(4*(1-t/6)))
    gate = Q(22, 7)**2 * angular * integral / 8
    corrected = Q(22, 7)**2 / (2 * 70**2 * a**4)
    return (1+Q(1, 10000))*gate + 10001*corrected

count = 0
for j in range(32):
    left, right = Q(j, 64), Q(j+1, 64)
    square = (1/right - 1/(1-right))**2
    derivative = (8+Q(3, 2)*square)/(4+square+square**2/12+square**3/360)
    weight = ((1+left)**5 + (2-left)**5)/2
    cell = Q(2, 64)*weight*derivative**2*10**8
    count += -(-cell.numerator//cell.denominator)
assert count == 1467426445
assert squared_bound(Q(8), 8**4*Q(count, 10**8)) < 74349

a, b, eps = Q(4001, 1000), Q(16), Q(1, 10**6)
denominator = (a**-4-b**-4)/4 - eps*(a**-5+(b-eps)**-5)
assert denominator > 0
assert squared_bound(a, 1/denominator) < 1280
assert Q(22, 7)**2/(2*70**2*b**4) < Q(154, 10**10)
```

## Exact Green/Hodge error and controls

On the one restored background of [E17](E17_NESTED_CRADLE_MARKS.md), use the exact E11 field \(\Omega=dA_Y\). The compact Hodge construction there uses \(H^2(Y;\mathbb R)=0\) and a primitive with the E24 end plus \(O_\infty(r^{-3/2})\). For either seed, \(C=A_Y-A\) has that rate on the end and \(dC=O_\infty(r^{-5/2})\). Thus \(dC\in L^2\) and the boundary term in \(\int dC\wedge dC=\lim_{R\to\infty}\int_{r=R}C\wedge dC\) is \(O(R^{-1})\). Stokes yields the exact identity
\[
 \|\Omega-P_{h_Y}^+dA\|_2^2=\|P_{h_Y}^+dC\|_2^2
    =\|P_{h_Y}^-dC\|_2^2=\|P_{h_Y}^-dA\|_2^2.
\]
The argument uses the actual compact Hodge solution on \(Y\). The closed longitude shift is immaterial to \(dC\). Since the improved seed vanishes on \(W_{3/16}\), this gives \(\mathcal F_{3/16}<1{,}280\). On the common collar alone the squared field energy is also bounded by \(1{,}280\). The collar energy adds to \(\mathcal F_{1/8}\) to give \(\mathcal F_{3/16}\). These are energy bounds. The actual boundary trace and the sign of the native ratio comparison are still undetermined by this packet.

For a positive control, use the conformally flat inverted round model with the same reflected orientation. The uncut linear primitive \((U-V)/(2\sqrt2)\) gives the constant unit self-dual form in the flat representative, with zero residual. Cutting that primitive by \(\eta\) gives squared residual exactly \((\pi^2/8)\int r^5\eta'^2\,dr\), confirming the angular factor and the cutoff cost. For a negative control, reverse the physical orientation while holding the same leading Cartesian two-form fixed. It becomes anti-self-dual at infinity and the squared residual diverges. The actual estimate uses the reflected B04 orientation throughout.
