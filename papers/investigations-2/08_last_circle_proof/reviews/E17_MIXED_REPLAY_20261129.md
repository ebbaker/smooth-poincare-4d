# LCP-E17 · Independent replay of the mixed correction bound

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E17 request][request] specifies bounded `gpt-6.2-sol` at ultra effort. Actual serving model and effort are unavailable. Request base `fe5ddadc2805` plus [E12][e12], checkout `7d7a0b949290`, request SHA-256 prefix `98f8e5eb2adc4`. Reconstructed independently of E16 from the primary birth and matching formulas.

**Verdict.** A smooth closed correction supported in the interior of the radius-\(\sqrt{2}\) raw core, of uniformly bounded normalized \(C^1\) size, cannot give positive endpoints over an unbounded sequence of finite matching parameters. The result allows arbitrary mixed and diagonal components of the correction. Here is a sufficient obstruction at each finite parameter.

## Input and coefficient conventions

For the genuine Gerig form the closed radius-\(\sqrt{2\epsilon}\) ball carries \(\kappa>0\) times Taubes's birth form. Set \((z,w)=\sqrt\epsilon(Z,W)\), let \(R=\sqrt 2\), and let \(\lambda=R_G/\sqrt\epsilon\), where \(R_G\) is the primary source's large parameter. The pullback multiplies the diagonal and mixed terms by the same \(\kappa\epsilon^2\) after this substitution. Dividing by that factor gives, on \(B=\{|Z|^2+|W|^2\le R^2\}\),
\[
\omega_\lambda=(|Z|^2-|W|^2-1)(dx\wedge dy+du\wedge dv)
 -\operatorname{Im}\big((\lambda W-\overline Z\,\overline W)dZ\wedge dW\big),
\qquad Z=x+iy,\quad W=u+iv.
\]
The factor \(-1\) before the imaginary part follows from \((i/2)(Q-\overline Q)=-\operatorname{Im}Q\). Use complex orientation with \(\mathrm{vol}=dx\wedge dy\wedge du\wedge dv\). Taubes fixes small positive \(\epsilon\) and takes \(R_G\sqrt\epsilon\) large with \(\kappa=T^{-1}\) for a sufficiently large matching constant \(T\). This permits unbounded finite \(\lambda\) within the matching regime. Each trial keeps its own marked chart and exterior fixed, and the bound is on the normalized correction in that trial. [Gerig, Example 1.7][gerig] · [Taubes, §2, (2.2), (2.5), (2.16)][taubes]

Let \(\eta\) be any smooth closed two-form with compact support in \(\operatorname{int}B\), and write \(\Theta=\omega_\lambda+\eta\) on \(B\). Take the ordered self-dual mixed basis
\[
 e_2=dx\wedge du-dy\wedge dv,\qquad e_3=dx\wedge dv+dy\wedge du.
\]
Then \(dZ\wedge dW=e_2+i e_3\). If \(\eta_2,\eta_3\) are the coefficients of the Euclidean self-dual projection of \(\eta\) in this basis, put \(F=\eta_3+i\eta_2\) and \(h=\eta(\partial_x,\partial_y)\). Extend \(\eta\) by zero and introduce the bounds
\[
 P=\|F\|_\infty,\qquad Q=\|D_W F\|_\infty,\qquad N=\|D_W h\|_\infty,
 \qquad L=2R+\|D_Z h\|_\infty.
\]
The derivatives are real Euclidean operators and the suprema can be taken over \(B\) or the zero extension. A sufficient obstruction is
\[
 \boxed{\quad \lambda-R>Q,\qquad \lambda-R\ge 4RLNP .\quad} \tag{1}
\]

## Mixed cancellation at every point of the planar disk

For \(|Z|\le R\), simultaneous cancellation of the two mixed self-dual coefficients is the real equation
\[
 T_Z W=F(Z,W),\qquad T_Z W=\lambda W-\overline Z\,\overline W.
\]
In fact the two coefficients of the raw mixed term are \(-\operatorname{Im}(T_Z W)\) and \(-\operatorname{Re}(T_Z W)\), in that order. For positive \(\lambda>|Z|\) the singular values of \(T_Z\) are \(\lambda-|Z|\) and \(\lambda+|Z|\). They follow by writing \(Z=re^{i\theta}\) and \(W=e^{-i\theta/2}(p+iq)\), so \(T_Z W=e^{-i\theta/2}((\lambda-r)p+i(\lambda+r)q)\), with \(r=0\) immediate. In particular, \(T_Z^{-1}F(Z,\cdot)\) contracts the complete \(W\)-plane with constant at most \(Q/(\lambda-R)<1\). It has a unique fixed point \(W=w(Z)\) with
\[
 |w(Z)|\le \frac{P}{\lambda-R} . \tag{2}
\]
At the root the normal linearization \(T_Z-D_WF\) has least singular value at least \(\lambda-R-Q>0\). The implicit function theorem gives a smooth graph up to the rim. The strict bound also allows the contraction for \(|Z|\) slightly beyond \(R\), if a genuine open graph domain is used. This construction only extends the polynomial algebra and the zero correction. A root over \(|Z|\le R\) lying outside \(B\) would have \(F=0\) and then \(w(Z)=0\), which puts it back in \(B\). At each rim point the pair \((Z,0)\) is already a root since the correction is zero, hence \(w(Z)=0\) there. The same holds wherever the planar pair lies in the unchanged collar.

Write \(a=\Theta(\partial_x,\partial_y)\), \(b=\Theta(\partial_u,\partial_v)\), and let \(M\) be the mixed coefficient matrix with rows ordered \((x,y)\) and columns \((u,v)\). Direct expansion gives \(\Theta^2/(2\mathrm{vol})=ab-\det M\). On the graph, vanishing of the two mixed self-dual coefficients makes \(M\) of the form \(\left(\begin{smallmatrix}p&q\\-q&p\end{smallmatrix}\right)\), so \(\det M=p^2+q^2\ge 0\). If the endpoint is positive on \(B\), then \(ab>0\) on this entire connected graph. Its rim has \(a=b=1\), and continuity gives \(a(Z,w(Z))>0\) everywhere. This step uses the strict sign alone, even for a sequence of forms with no uniform spectral gap or volume lower bound. No positivity of the auxiliary polynomial extension enters.

## Signed estimate from the fixed plane

On the flat disk \(D=\{|Z|\le R,\ W=0\}\), let \(a_0(Z)=|Z|^2-1+h(Z,0)\). Its integral in the \(dx\wedge dy\) orientation vanishes. The raw integral is \(\pi R^2(R^2/2-1)=0\). The zero extension of \(\eta\) is closed, and the global Poincaré lemma on \(\mathbb R^4\) gives a primitive that restricts to a closed one-form on \(\partial B\). Since \(H^1(S^3;\mathbb R)=0\), its integral on \(\partial D\) vanishes, hence so does \(\int_D\eta\). This uses the seam flux on the full radius-\(\sqrt 2\) disk from [E12][e12].

The coefficient \(a_0\) is \(1\) on the rim and its Lipschitz bound is \(L\). In the annulus of width \(s=1/(2L)\), it is at least \(1/2\). Here \(s<R\), and the annulus area fraction is \(2s/R-(s/R)^2\ge s/R\). The zero average therefore gives a point \(Z_0\) with
\[
 a_0(Z_0)\le-\frac{1}{4RL} . \tag{3}
\]
The width here follows from the derivative bound and is independent of the support collar. The planar coefficient on the graph satisfies
\[
 a(Z,w(Z))-a_0(Z)=-|w(Z)|^2+h(Z,w(Z))-h(Z,0)
 \le N\frac{P}{\lambda-R} .
\]
All points on the normal segment from \((Z,0)\) to \((Z,w(Z))\) lie in the ball. Substituting (3) and then (1) yields \(a(Z_0,w(Z_0))\le 0\), contradicting its strict positivity. If \(PN=0\) the same argument gives a contradiction whenever \(\lambda-R>Q\).

For example, use the Euclidean norm on \(\Lambda^2\) and operator norm for the derivative, and impose \(\max(\|\eta\|_\infty,\|D\eta\|_\infty)\le K\). The mixed basis has length \(\sqrt 2\), so \(P,Q\le K/\sqrt 2\), \(N\le K\), and \(L\le 2\sqrt 2+K\). The explicit common bound is
\[
 \lambda>\sqrt 2+K/\sqrt 2,\qquad
 \lambda\ge\sqrt 2+4(2\sqrt 2+K)K^2 .
\]
Every finite \(K\) is covered. Along any family of positive endpoints at unbounded \(\lambda\), the normalized \(C^1\) size must grow at least on the order of \(\lambda^{1/3}\) for sufficiently large \(\lambda\). This is a sufficient obstruction based on separate coefficient estimates. Rapid transitions or large amplitudes outside its bounds still require an existence test, as do replacements with support extending into the actual matching annulus.

[request]: ../research-progress/handoffs/REQUEST_E16_E17_MIXED_ENDPOINT_20261129.md
[e12]: E12_ENDPOINT_REPLAY_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://doi.org/10.4310/MRL.2006.V13.N4.A6
