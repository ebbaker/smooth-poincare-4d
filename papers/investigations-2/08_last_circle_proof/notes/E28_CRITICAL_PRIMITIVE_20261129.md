# LCP-E28 · The radial primitive on the critical Gerig sphere

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E28 request][request] specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Input checkout `7d7a0b949290` with the subsequent [B20 decision][register]. The orientation and residue are those of the [marked Gerig control][marking]. The computation uses Taubes's birth polynomial in Gerig's Example 1.7 and the boundary convention of [E10][symmetric].

**Result.** On the centered critical sphere \(|Z|^2+|W|^2=2\), for \(\lambda\ge100\), the radial primitive evaluates nonnegatively on the positive Euclidean characteristic. Equality occurs precisely on the planar circle \(W=0\), where the primitive vanishes as a full ambient covector. On the raw polynomial extension the same primitive is strictly positive on the characteristic for squared radii \(2<Q\le9/4\). The genuine first matching shell has its own expression and also has strict positivity on these spheres.

## Exact normalized evaluation

Use the complex orientation and \(Z=z/\sqrt\epsilon\), \(W=w/\sqrt\epsilon\), \(\lambda=R_G/\sqrt\epsilon\). Let \(E\) denote the ambient Euler field, \(J\) the standard complex structure, and \(\sigma=dA_Z+dA_W\). Removing the physical pullback factor \(\kappa\epsilon^2\) on the unchanged core, the normalized raw form is
\[
 \omega=(-1+|Z|^2-|W|^2)\sigma+
 \operatorname{Re}\!\bigl(i(\lambda W-\bar Z\bar W)\,dZ\wedge dW\bigr).
\]
Its coefficient pieces of degrees zero, one and two are individually closed and Euclidean self-dual. The radial primitive is the Euler contraction of these pieces with weights \(1/2,1/3,1/4\), since the Lie derivative of a two-form of coefficient degree \(j\) under \(E\) is multiplication by \(j+2\). [Gerig, Example 1.7, arXiv v3, p. 3][gerig] · [Taubes, §2, (2.2) and (2.5)][taubes]

On \(H_Q=\{|Z|^2+|W|^2=Q\}\), let \(v=|W|^2\) and set
\[
 a=Q-1-2v,\qquad A=(Q-2-2v)/4,\qquad
 M=\lambda W-\bar Z\bar W,\qquad N=\frac{\lambda W}{3}-\frac{\bar Z\bar W}{4}.
\]
Then the radial primitive is the restriction of
\[
 \alpha=\iota_E\bigl(A\sigma+\operatorname{Re}(iN\,dZ\wedge dW)\bigr),
\]
where the coefficient formula for \(A\) extends to the ambient space by replacing \(Q\) with \(|Z|^2+|W|^2\). Orient \(H_Q\) by the outward unit normal \(n=E/\sqrt Q\), with Euclidean surface volume \(\nu_Q=\iota_n dV|_{TH_Q}\). Define \(X\) by \(\iota_X\nu_Q=\omega|_{TH_Q}\). Self-duality gives \(X=(\iota_n\omega)^\sharp\). For two self-dual forms the inner product of their contractions with a unit vector is one half of their two-form inner product. This follows by writing a self-dual form uniquely as \(n^\flat\wedge\gamma+\star_{H_Q}\gamma\) for its tangential contraction \(\gamma\). In the standard basis each coefficient has squared norm weight two. Consequently the exact evaluation is
\[
 \boxed{\displaystyle
 \frac{\alpha(X)}{\sqrt Q}=aA+\operatorname{Re}(N\overline M).}
\]
The first term is the pure plane contribution and the second is the mixed contribution. The outward convention gives \(X=JE/\sqrt2\) on the planar circle at \(Q=2\), because \(a=1\), \(M=0\) there. In particular this is one simple positively oriented characteristic. [Boundary characteristic convention][symmetric]

## Bounds, equality, and the polynomial extension

The pure contribution expands as
\[
 aA=\frac{(Q-1)(Q-2)}4-\frac{2Q-3}{2}v+v^2
 \ge\frac{(Q-1)(Q-2)}4-\frac34v+v^2
\]
for \(2\le Q\le9/4\). The exact mixed contraction and its bound are
\[
 \begin{split}
 \operatorname{Re}(N\overline M)
 &=\left(\frac{\lambda^2}{3}+\frac{|Z|^2}{4}\right)v
    -\frac{7\lambda}{12}\operatorname{Re}(ZW^2)\\
 &\ge\left(\frac{\lambda^2}{3}-\frac{7\lambda}{8}\right)v
 \ge\frac{\lambda^2}{4}v,
 \end{split}
\]
using \(|Z|\le3/2\) and \(\lambda\ge100\). These give the uniform inequality
\[
 \frac{\alpha(X)}{\sqrt Q}\ge\frac{(Q-1)(Q-2)}4+
 \left(\frac{\lambda^2}{4}-\frac34\right)v+v^2.
\]
At \(Q=2\) the right side is strictly positive off \(W=0\). On that circle \(A=N=0\), so the ambient one-form \(\alpha\) itself vanishes there, and the normalized evaluation is zero. The normalized flow is nonzero on the entire sphere. Thus the primitive has precisely this zero set both as an evaluation and as a tangential covector. Its simple closed planar orbit has zero action. At \(Q>2\) the constant term is strictly positive, establishing strict outward contact for the raw polynomial extension and the indicated primitive.

In the physical unshifted core, the primitive restores a factor \(\kappa\epsilon^2\) under pullback by the dilation \(D_\epsilon(Z,W)=(\sqrt\epsilon Z,\sqrt\epsilon W)\). The positive physical characteristic pulled back to \(H_Q\) has factor \(\kappa\sqrt\epsilon\), since the surface-volume factor is \(\epsilon^{3/2}\). The physical evaluation has the positive overall factor \(\kappa^2\epsilon^{5/2}\). The statements at \(Q=2\) concern the exact critical rim of the matched form, where the first-shell cutoff is flat at zero. [Marking and positive scale][marking]

## Genuine first matching shell

The actual matched continuation has the extra term \(\epsilon^{-1}d(\beta(q/2)\alpha_{\rm std})\) in normalized variables \(q=|Z|^2+|W|^2\), where \(\alpha_{\rm std}=\frac12\iota_E\sigma\) here is the normalized standard primitive. On \(H_Q\) set \(b=\epsilon^{-1}\beta(Q/2)\ge0\). Its boundary form is the restriction of \(\omega+b\sigma\), since the derivative of the cutoff wedges trivially on tangent pairs. A collar primitive restricts to \(\alpha+b\alpha_{\rm std}\); the normalized characteristic is \((\iota_n(\omega+b\sigma))^\sharp\) by its tangential defining equation. Therefore the actual evaluation, divided by \(\sqrt Q\) in normalized units, is
\[
 (a+b)(A+b/2)+\operatorname{Re}(N\overline M).
\]
The difference of its pure contribution from that of the raw extension is
\[
 b\left(\frac{3Q-4}{4}-\frac32v\right)+\frac{b^2}{2}
 \ge-\frac98v^2,
\]
by completing the square and using \(Q\ge2\). Combining with the raw bounds and \(v\le9/4\), the genuine shell evaluation divided by \(\sqrt Q\) is at least
\[
 \frac{(Q-1)(Q-2)}4+\left(\frac{\lambda^2}{4}-\frac{33}{32}\right)v.
\]
This is strictly positive at each actual outer level \(2<Q\le9/4\) in the unchanged first shell and has the same equality circle at \(Q=2\). The same compactifying marking and distant cap apply throughout. The check gives a concrete actual outward collar satisfying the positive boundary criterion, using the original matched exterior. [Taubes, (2.6) and (2.7)][taubes] · [Boundary action and replacement][criterion]

[request]: ../research-progress/handoffs/REQUEST_E28_E29_SIGN_AND_OUTWARD_REPAIR_20261129.md
[register]: ../research-progress/REGISTER.md
[marking]: E01_MARKED_SCALE_20261129.md
[symmetric]: E10_GERIG_BALLS_20261129.md
[criterion]: ENCLOSING_BALL_AND_ACTION_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf
