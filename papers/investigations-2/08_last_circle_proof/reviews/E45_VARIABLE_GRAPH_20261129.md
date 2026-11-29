# LCP-E45 · Exact certificate for a variable-width toric graph

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E45 request][request] (`5d199bf02ad9`) specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Checkout `7d7a0b949290` with [round 25][round] and the [E44 exact toric annulus][toric] (`c2318b11ed80`). The alternate raises the first graph's constant height by \(1/64\) and leaves its slope fixed.

**Verdict.** The proposed graph \(t=1/32+3(1-x)^8/8\) has negative mean action on the invariant torus \(x=1/4\). The alternate \(t=3/64+3(1-x)^8/8\) lies \(1/64\) below the same ceiling at every point and yields a uniformly positive contact primitive. Its evaluation is bounded below by \(9/2048\) for the positive characteristic in the specified boundary volume. Every admissible constant level in this width retains negative axial action.

## Graph characteristic and contact inequality

Take the toric exact annulus \(\Omega=d(\alpha_k+t\beta_0)\) with \(k=5/2\), where \(x=|W|^2\), \(\theta=\arg Z\), and \(\phi=\arg W\) on the unit sphere. Use \(v=\beta_0\wedge d\beta_0=d\theta\wedge dx\wedge d\phi\) on the regular tori, with the outward orientation. Write
\[
 \beta_0=(1-x)d\theta+x\,d\phi,\qquad
 \alpha_k=f\,d\theta+g\,d\phi,\qquad
 f=(1-x)(1-\tfrac{k}{2}(1-x)),\quad
 g=x(1+\tfrac{k}{2}x).
\]
All heights here lie below \(7/16\), where the primitive is in the untapered portion of E44's annulus. For a smooth height \(t=t(x)\) the embedded graph has the transported outward orientation since the positive vertical field is transverse to it and \(\Omega^2/2=(1+t)dt\wedge v\). The primitive pulled back to the original \(S^3\) is
\[
 \ell = Fd\theta+Gd\phi,\qquad F=f+(1-x)t,\qquad G=g+xt.
\]
Both coefficients retain the factors \(1-x\) and \(x\) needed for smoothness at the corresponding collapsed angles. The graph field defined by \(\iota_Xv=d\ell\) is \(X=G'\partial_\theta-F'\partial_\phi\) on \(0<x<1\) and extends smoothly to the axes. Thus contact positivity in the outward orientation is equivalent to \(E_t(x)=FG'-GF'>0\) for every \(x\in[0,1]\). With \(a=1-k/2\), expansion gives the exact criterion
\[
 E_t(x)=(a+t)(1+t)+k(a+t)x+\tfrac{k^2}{2}x^2
             -\tfrac{k}{2}x(1-x)t'(x).
\]
The derivative term comes from \(xF-(1-x)G=xf-(1-x)g=-kx(1-x)/2\). In particular the decreasing height supplies a nonnegative slope contribution. At \(x=0\), \(X=(1+t(0))\partial_\theta\) and \(E_t(0)=(a+t(0))(1+t(0))\). At \(x=1\), \(X=(1+t(1))\partial_\phi\) and \(E_t(1)=(1+k/2+t(1))(1+t(1))\). These endpoint signs use the actual smooth extensions rather than angular coordinates at a collapsed circle.

## Exact sign test

For the proposed \(t_0(x)=1/32+3(1-x)^8/8\), direct substitution at \(x=1/4\) gives
\[
 E_{t_0}(1/4)=-\frac{4881772215}{274877906944}<0 .
\]
The graph characteristic stays on this torus and is a constant angular vector there, so the normalized invariant angular area measure has this negative mean. The mean is unchanged by adding an exact one-form to the primitive. On \(S^3\) all primitives of the same graph two-form differ by such a form. Thus the proposed graph has no positive contact primitive for its boundary two-form.

For \(t_1(x)=3/64+3(1-x)^8/8\), set \(y=1-x\). Then direct expansion yields
\[
 4096E_{t_1}(1-y)=P(y)
   =9849-23520y+12800y^2+20496y^8-19200y^9+576y^{16}.
\]
For an exact interval certificate, write \(p_r\) for the monomial coefficients of \(P\). On quarter interval \(y=(j+u)/4\), \(0\le u\le1\), write
\[
 c_m=\sum_{r=m}^{16}\frac{p_r\binom{r}{m} j^{r-m}}{4^r},\qquad
 B_i=\sum_{m=0}^i c_m\frac{\binom{i}{m}}{\binom{16}{m}}.
\]
The \(B_i\) are the degree-\(16\) Bernstein coefficients of \(P((j+u)/4)\), since \(u^m\) has Bernstein coefficients \(\binom{i}{m}/\binom{16}{m}\) for \(i\ge m\) and zero otherwise. The basis is nonnegative on the entire closed interval and sums to one. Exact rational substitution in these finite sums gives the following minima.

| Quarter \(j\) | Minimizing Bernstein index | Minimum coefficient |
| --- | --- | --- |
| 0 | 16 | \(320058245129/67108864\) |
| 1 | 16 | \(1363529/1024\) |
| 2 | 15 | \(636063171/33554432\) |
| 3 | 0 | \(1681838409/67108864\) |

All four lower bounds exceed \(18\). Consequently \(E_{t_1}\ge18/4096=9/2048\) on the whole sphere, with endpoint evaluations \(1001/4096\) at \(x=0\) and \(9849/4096\) at \(x=1\). This uses exact rational coefficients throughout. Every invariant probability for the graph field has mean at least \(9/2048\) in the chosen volume and time convention.

## Available width and geometric scope

The ceiling is \(w(x)=1/16+3(1-x)^8/8\). The alternate satisfies \(w(x)-t_1(x)=1/64\) everywhere and \(3/64\le t_1\le27/64\). It is a smooth embedded graph in the actual toric annulus. A constant graph admissible under this ceiling has \(t\le\min w=1/16\). Its axial orbit at \(x=0\) has action \(2\pi(-1/4+t)<0\). The same sign holds at the maximum allowable constant height. Thus the variable graph produces positive contact within a width that precludes any positive constant level.

The exact certificate applies to the specified normalized collar and yields a contact endpoint on its outward embedded graph. A transfer to an actual capped preparation would require a marked collar identification and a controlled pullback error on the graph, with the given cap and exterior retained. A path removing the original zero would require additional interior data.

[request]: ../research-progress/handoffs/REQUEST_E45_E46_VARIABLE_GRAPH_20261129.md
[round]: ../research-progress/REGISTER.md
[toric]: E44_TORIC_ENTRY_CHALLENGE_20261129.md
