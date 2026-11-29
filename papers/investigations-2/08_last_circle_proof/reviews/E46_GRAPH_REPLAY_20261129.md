# LCP-E46 · Independent replay of the variable-height toric graph

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen packet][request] (`4fd16f8cf7bf`) specifies bounded independent GPT-6.2 Sol/ultra work. Actual serving model and effort are unavailable. Checkout `7d7a0b949290` with [E44][toric] (`e05374918725`), the [B29 predictions][round] (`d9dff4bd0e14`), and the [E37 primitive estimate][primitive] (`41993fedcd86`). The checked input is E44's separate exact annulus with \(k=5/2\), outward orientation and the stated variable width. The alternative graph was fixed in the E46 assignment after the original candidate was refuted. The certificate below uses exact node evaluations and a second-derivative interpolation remainder.

**Verdict.** The original graph is positive on both axes and has strictly negative action on an intermediate torus. Raising it uniformly by \(1/64\) yields an embedded graph with contact density greater than \(1/200\) in E44's volume convention and with \(1/64\) of outward width to spare. On a genuinely identified collar, arbitrary small smooth closed two-form errors and small nonsymmetric changes in graph height admit an explicit joint tolerance.

## Trace, characteristic, and failure at an intermediate torus

Write \(x=|W|^2\), \(y=1-x\), \(v=\beta_0\wedge d\beta_0\), and \(k=5/2\). The ambient primitive is \(\Lambda=\alpha_k+t\beta_0\) on E44's annulus. For a height graph \(t=h(x)\), set \(s=1+h\). Its pulled-back primitive is \(F\,d\theta+G\,d\phi\), with
\[
 F=y(s-ky/2),\qquad G=x(s+kx/2).
\]
Both expressions extend smoothly at the axes, since the factor of \(y\) or \(x\) cancels the angular coordinate singularity. The graph has orientation \(v\) because the outward transverse direction \(\partial_t\) contracts \(dt\wedge v\) to \(v\). With primes in \(x\), its positive characteristic in that volume convention is
\[
 K=G'\partial_\theta-F'\partial_\phi,\qquad
 \beta_0(K)=yG'-xF'=s>0.
\]
The slope terms cancel in the transversality identity, and the field extends smoothly at both axes. Direct expansion gives the graph contact density in \(v\),
\[
 Q=FG'-GF'=s^2+ks(x-1/2)-\frac{k^2}{2}xy-\frac{k}{2}xyh'(x).
\]
For \(h=a+3y^8/8\) this becomes
\[
 Q_a(y)=s^2+\frac52 s(1/2-y)-\frac{25}{8}(1-y)y
                  +\frac{15}{4}(1-y)y^8,
 \qquad s=1+a+3y^8/8.
\]
At \(x=0\) the positive field is \(s\partial_\theta\) and the density is \(s(s-k/2)\). At \(x=1\) it is \(s\partial_\phi\) and the density is \(s(s+k/2)\). For the original \(a=1/32\) these are \(225/1024\) and \(2409/1024\), respectively, but
\[
 Q_{1/32}(3/4)=-\frac{4881772215}{274877906944}<0.
\]
The torus \(x=1/4\) is invariant and its constant angular coefficients are rational, so its trajectories are positively timed periodic orbits with negative action. Any other primitive of the graph two-form differs by an exact one-form on \(S^3\) and has the same orbit action. More generally the constant-coefficient flow on every torus preserves angular Haar measure, and any invariant probability supported on a level has mean \(Q_a\) there. The proof of the positive bound below applies to all invariant probabilities, including mixtures across levels and measures on either axis.

The available outward ceiling is \(w(x)=1/16+3y^8/8\). Every allowed nonnegative constant graph has \(h\le1/16\), so its \(x=0\) orbit has action \(2\pi(s-5/4)<0\). Strict global positivity at constant level would require \(h>1/4\) on the full toric annulus. The width restriction leaves that level unavailable as a constant graph.

## Exact positive bound for the raised graph

Fix \(a=3/64\). Along \(0\le y\le1\), \(s\le91/64\), \(|s_y|\le3\), and \(|s_{yy}|\le21\). The last term in \(Q_a\) contributes \((15/4)y^6(56-72y)\) to the second derivative, with magnitude at most \(210\). Hence
\[
 |Q_{yy}|\le18+2(91/64)21+\frac52(21/2+6)+\frac{25}4+210<336.
\]
On each interval of length \(1/256\), the difference from linear interpolation of the endpoint values is bounded in magnitude by \(336/(8\cdot256^2)=21/32768\). This follows by comparing the error with the quadratic vanishing at both endpoints whose second derivative is \(\pm336\). The exact finite arithmetic used to check the lower nodal bound is reproducible with the following calculation.

```python
from fractions import Fraction as F

def density(y, offset):
    s = 1 + offset + F(3, 8) * y**8
    return (s*s + F(5, 2)*s*(F(1, 2)-y) - F(25, 8)*(1-y)*y
            + F(15, 4)*(1-y)*y**8)

assert density(F(3, 4), F(1, 32)) == F(-4881772215, 274877906944)
nodes = [density(F(i, 256), F(3, 64)) for i in range(257)]
assert nodes.index(min(nodes)) == 190
assert min(nodes) > F(1, 200) + F(21, 32768)
```

Consequently \(Q_{3/64}>1/200\) everywhere. The new axis densities at \(x=0,1\) are \(1001/4096\) and \(9849/4096\). Every normalized invariant probability has mean at least \(1/200\), and every finite positive-time path segment has action at least its time length in the \(v\)-defined field divided by \(200\). The graph \(h_1=3/64+3y^8/8\) has minimum height \(3/64\) and satisfies \(w-h_1=1/64\). It is smooth over the whole sphere, hence embedded in the actual annulus. In E44's radial embedding it is a smooth positive radial graph, bounding an ordinary ball. In an actual parametrized enclosing ball with this collar, the corresponding outward strip gives the new ball, with the graph isotopy \(t=\ell h_1\), \(0\le\ell\le1\), through the same accessible collar.

## Round trace bound for arbitrary nonsymmetric errors

Suppose a genuine parametrized collar is identified with the model product and its original smooth closed two-form in these coordinates is \(\widetilde\Omega\). Measure two-form errors in the fixed product metric \(dt^2+g\), with \(g\) the unit round metric of the graph domain. Let \(\delta\) bound \(\|\widetilde\Omega-d\Lambda\|_{\mathrm{comass},\infty}\) along the actual graph. Consider a smooth height \(h=h_1+u\) with arbitrary angular dependence, \(a_0=\|u\|_\infty\), and \(a_1=\|du\|_\infty\). If the available ceiling is perturbed to \(\widetilde w\), the graph fits strictly provided \(a_0<3/64\) and \(a_0+\|\widetilde w-w\|_\infty<1/64\).

For \(i_h(x)=(h(x),x)\), the differential has singular values \(\sqrt{1+|dh|^2},1,1\). Thus its trace operator on two-form comass has norm at most \(L_h=\sup\sqrt{1+|dh|^2}\), using the product of the largest two singular values on simple bivectors. Since \(|dx|=2\sqrt{xy}\), the model height satisfies
\[
 |dh_1|^2=36y^{15}(1-y)\le36/16.
\]
The maximum of \(y^{15}(1-y)\) occurs at \(15/16\), giving the stated bound. In particular \(L_h\le\sqrt{1+(3/2+a_1)^2}\). Put \(\mu=i_{h_1}^*\Lambda\). The model trace at \(h\) differs from \(\mu\) by \(u\beta_0\), and \(|\beta_0|=1\), \(\|d\beta_0\|_{\mathrm{comass}}=2\). Hence for the actual graph two-form the difference satisfies
\[
 \tau=i_h^*\widetilde\Omega-d\mu,
 \qquad E:=2a_0+a_1+L_h\delta\ \ge\ \|\tau\|_{\mathrm{comass},\infty} .
\]
This trace estimate uses only sup comass on the ambient two-form error and the round slope of the graph.

In round units \(v=2dV_g\) and \(\mu\wedge d\mu>(1/100)dV_g\). Bounds on the model primitive are \(\|\mu\|_\infty<3\) and \(\|d\mu\|_{\mathrm{comass},\infty}<6\). Indeed writing \(\eta=(x^2d\phi-y^2d\theta)/2\) gives \(|\eta|^2=(x^3+y^3)/4\le1/4\), \(d\eta=dx\wedge\beta_0\), and \(\mu=s\beta_0+k\eta\). Thus \(|\mu|\le91/64+k/2<3\), and \(d\mu=s\,d\beta_0+(k-3y^7)dx\wedge\beta_0\) gives \(|d\mu|\le2(91/64)+k<6\) using \(|dx|\le1\).

The smooth closed form \(\tau\) has a primitive \(b\) on the unit sphere with \(\|b\|_\infty\le cE\), \(c=4/\pi\), by E37. Then \(\mu+b\) is a primitive of the actual graph form. Its contact density differs from that of \(\mu\) in \(dV_g\) by at most
\[
 (3+6c)E+cE^2
\]
by bounding the three wedge errors. In particular, if \(a_0,a_1,\delta\le1/8192\), then \(L_h<2\), \(E\le5/8192\), and
\[
 \frac1{100}-11\frac5{8192}-\frac43\left(\frac5{8192}\right)^2
   >\frac1{320}.
\]
Here \(c<4/3\). This gives an actual positive density greater than \(1/320\) in round volume and greater than \(1/640\) in \(v\); the latter bounds all invariant means for the actual graph field, without torus invariance. There is no required estimate on a chosen gauge of the actual primitive.

The graph argument assumes a symplectic collar near the new boundary. If the same two-form error bound is available throughout the identified slab \(-1/2\le t\le w(x)\), its positivity also follows by a singular-value check. The model has \((d\Lambda)^2/2=2(1+t)dt\wedge dV_g\), so the product of its two skew-block singular values is at least one. Its comass is bounded above by \(1+2(1+t)+k\le51/8\), from \(d\Lambda=dt\wedge\beta_0+(1+t)d\beta_0+k\,d\eta\). Thus the least singular value is at least \(8/51\) on the slab. For graph trace use on a symplectic collar, extend the proved contact primitive to a local primitive of the ambient form by integrating its normal coefficient in a graph tube, as in E37. Its Liouville field points outward by the positive contact volume. A transfer to a prepared input requires the actual embedded enclosing ball, the identified collar with the fixed marks, a width bound and a measured error. The result supplies a positive endpoint in that collar, with no change to the zeros enclosed by the graph motion.

[request]: ../research-progress/handoffs/REQUEST_E45_E46_VARIABLE_GRAPH_20261129.md
[round]: ../research-progress/REGISTER.md
[toric]: E44_TORIC_ENTRY_CHALLENGE_20261129.md
[primitive]: E37_AVERAGED_PRIMITIVE_20261129.md
