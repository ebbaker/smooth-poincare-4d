# Frequency of products in either slot and distance between restored powers

2 December 2026, New York. Prepared for Edward B. Baker III with OpenAI Codex. Lead selected gpt-6.2-astra/ultra, actual independent service metadata unavailable. Checkout fd274ac32958007de87788c1a8a3aaa609b6adc0 and working E01/B05. [Frozen claims and replay](../research-progress/handoffs/B06_E13_E14_CHANGE_COUNTS_20261202.md)

Write \(f(k)=\phi(V_k)\), \(D=D(\phi)\in[2,4]\). Consider either a path from \((H,x)\) to \((H,V_k)\) or one from \((y,V_k)\) to \((H,V_k)\). For the first use \(\eta=\phi\), for the second use \(\eta=\phi-f(k)\mathrm{exp}_x\). The source has both values zero, and one terminal slot has absolute value \(|f(k)|\).

**Frequency bound.** Let a specified slot be multiplied exactly \(t\) times along a path with \(m\) products. Then
\[
 1+|f(k)|/D\ \le\
 2^t\left(\frac{m+1}{t+1}\right)^{t+1}.
\]
For the current pair maintain the positive upper coordinates \(1+|\eta(r_i)|/D\). Under a product the updated coordinate is at most the sum of the two old coordinates. Free moves preserve both. Split the path into \(t+1\) intervals of consecutive changes in the other slot, separated by the specified \(t\) individual products. Zero lengths are allowed. An interval of length \(\ell\) multiplies the maximum by at most \(1+\ell\), because its unchanged coordinate is fixed. Each separator multiplies it by at most two. The source maximum is one. The sum of the interval lengths is \(m-t\). The arithmetic–geometric mean inequality proves the display, including \(m=0\), \(t=0\), and \(t=m\).

In particular a family with a fixed cap \(t_0\) on changes of either specified slot requires \(m=\Omega((1+|k|)^{1/(t_0+1)})\) as \(|k|\to\infty\), by \(2^t(m+1)^{t+1}\le 2^{t_0}(m+1)^{t_0+1}\). If \(m\le A\log(1+|k|)+B\), then each slot is multiplied \(\Omega_{A,B}(\log(1+|k|))\) times. Indeed a sequence with \(t=o(\log |k|)\) would give
\[
 \frac{t\log 2+(t+1)\log((m+1)/(t+1))}{\log |k|}\longrightarrow0 ,
\]
by \(s\log(1/s)\to0\) as \(s\downarrow0\); the left side of the logged frequency bound, divided by \(\log |k|\), tends to one. This forbids such a sequence for either slot. It permits logarithmic growth with a positive proportion of products in each slot.

**A restored exponent cannot be doubled at bounded cost.** More generally, for integer \(i,j\), let \(s(i,j)\) be the distance from \((H,V_i)\) to \((H,V_j)\). Subtract the homomorphism \(f(i)(\mathrm{exp}_x+\mathrm{exp}_y)\) from \(\phi\). Both initial values vanish, since the exponent sum is zero on \(H\) and one on every \(V_i\). The terminal second slot has value \(f(j)-f(i)\). Apply the [maximum recurrence](E01_COUNT.md) to get
\[
  |f(j)-f(i)|\le (2^{s(i,j)}-1)D .
\]
The based path appending the two factors of \(W^{\pm1}\), with inverse, gives \(s(i,j)\le2|j-i|\). Thus a bounded-cost instruction sending the literal tuple at \(i\) to the literal tuple at \(2i\) fails even if it chooses different words and conjugators for every \(i\). Here \(f(2i)-f(i)=i\) for \(i>0\) and for \(i\le-2\). This conclusion permits an efficient path which retains different intermediate words over several stages. In fact a path required to visit *every* restored exponent \(1,2,4,\ldots,2^n\) in order costs \(\Omega(n^2)\) on summing the separate lower bounds \(\log_2(1+2^j/D)\). The same holds on the negative dyadic sequence beyond \(-2\).

For the original small-control paths all \(m=2|k|\) multiplications may be in slot two. For \(t=0\) the right side of the frequency bound is \(m+1\), and for \(t=m\) it is \(2^m\). Both exceed or equal \(1+|f(k)|/D\) at \(0,\pm1,\pm2,\pm3\) and at the newly certified \(+4\). The spacing inequality with \(i=0\) gives \(|f(k)|\le(2^{2|k|}-1)D\) at the same values, including equality at zero. These are compatibility tests. Exact minimality at \(+4\) comes from the [ACS owner handoff](../../02_six_product_paths/research-progress/handoffs/TO_ACP_FOURTH_POWER_20261202.md).
