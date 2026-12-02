# TAM-E22 · Relative removal under subcubic curvature growth

2 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Independent E reader within the session, with exact serving variant and effort unavailable. Checkout `44c0369197dd90aa55b7dd208a9f2394049eaf0e`. Inputs are the second [R06 freeze](../research-progress/REGISTER.md#r06--2-december-2026--fixed-smooth-structure-at-critical-primitive-size) (SHA-256 prefix `49e0b8a8da5a2c06`) and [E13](E13_RELATIVE_ACTION_20261202.md) (SHA-256 prefix `d6a647c31b188e14`). Evidence is a paper proof at the frozen local scope. The relative separation and quadratic mass estimate are shared E13 inputs.

**Verdict.** Let $J$ be a smooth positive almost complex structure on a real coordinate four-ball about $0$. Let $F$ be a smooth real closed two-form off $0$ that strictly tames $J$ and satisfies $|x|^3|F(x)|\to0$ uniformly at $0$. Then on each sufficiently small ball there is a smooth closed replacement taming this same $J$ and agreeing with $F$ on a two-sided wall collar and outside the ball. If a primitive $A$ is prescribed off $0$, the replacement has a smooth primitive equal to $A$ there. There is no derivative or primitive-size hypothesis. The cubic bound with a nonvanishing scaled envelope only bounds the absolute commutator loss by a constant. [R07](../research-progress/REGISTER.md#r07--2-december-2026--pre-execution-endpoint-contest) owns the separate endpoint test.

## Closed extension as a distribution

Use positive linear coordinates with $J(0)=J_0$ Euclidean Hermitian, so $\omega_*(v,w)=\langle J_0v,w\rangle$ tames $J$ on a sufficiently small closed ball $K=\bar B_R$ and slightly beyond it. Use Euclidean norms. Set $\eta(s)=\sup_{0<|x|\le s}|x|^3|F(x)|$, which tends to zero. By radial integration in real dimension four,

\[
 \int_{B_s}|F|\,dx\le C s\eta(s).
\]

Thus the coefficients extend as $L^1_{\rm loc}$ across the point. For a smooth cutoff $\chi_s$ equal to zero on $B_s$ and one outside $B_{2s}$, with $|d\chi_s|\le C/s$, the smooth extension of $\chi_s F$ satisfies $d(\chi_s F)=d\chi_s\wedge F$. The coefficient $L^1$ norm of this derivative is at most $C\eta(2s)\to0$. The forms $\chi_s F$ converge in $L^1_{\rm loc}$ to the extension, so $dF=0$ in distributions across zero.

## Smooth closed competitors with the fixed wall

Let $\rho\ge0$ be a smooth probability kernel supported in $B_1$, put $\rho_\epsilon(y)=\epsilon^{-4}\rho(y/\epsilon)$, and set $H_\epsilon=\rho_\epsilon*F$ by coordinate coefficient convolution. For sufficiently small $\epsilon$, this is smooth and closed on a neighborhood of $K$. For any fixed $a>0$ with $a<R$, define on the annulus $|x|>a/2$ near $K$

\[
 b_\epsilon(x)=\int\rho_\epsilon(y)\int_0^1
                    \tau_{-ty}^{*}(\iota_{-y}F)(x)\,dt\,dy,
 \qquad\tau_{-ty}(x)=x-ty.
\]

Each segment in this formula avoids zero for $\epsilon<a/4$. Differentiating $\tau_{-ty}^{*}F$ in $t$ and using the formula for its Lie derivative gives $db_\epsilon=H_\epsilon-F$. On every fixed compact band in this annulus, $b_\epsilon\to0$ in every smooth norm by the factor $|y|\le\epsilon$ and smoothness of $F$ there. Choose a fixed smooth radial $\gamma$ equal to zero on $B_a$ and to one on an outer collar of $K$. Then

\[
 G_\epsilon=H_\epsilon-d(\gamma b_\epsilon)
\]

is a smooth closed form, equal to $H_\epsilon$ near zero and to $F$ on the outer collar. Extend the product by zero in $B_a$. On every compact subset of $K\setminus\{0\}$, $G_\epsilon$ converges smoothly to $F$.

Let $A_b$ be a smooth extension of the primitive germ $A$ at the wall, made by a cutoff. If the original data give only $F$, a primitive exists on the punctured coordinate ball because $H^2(S^3;\mathbb R)=0$. For each $\epsilon$, the smooth closed difference $G_\epsilon-dA_b$ vanishes on the wall collar. Take a smooth primitive on a ball slightly larger than $K$. On the collar it is closed and therefore exact by $H^1(S^3;\mathbb R)=0$. Subtract the differential of a cutoff of its collar potential, with cutoff one on a smaller two-sided collar. The resulting one-form $\beta_\epsilon$ vanishes on that smaller collar and restricts to a compact interior variation on $K$. For every E13 test current $T$,

\[
 T(G_\epsilon)=T(dA_b+d\beta_\epsilon)=T(dA_b).
\]

This uses only interior closedness. In particular, wall plane masses are allowed and evaluate $F$ on the exact matching neighborhood.

## Integrated loss of positivity

For a Euclidean unit vector $v$ at $x$, identify it with the same coordinate vector at $x-y$. At almost every $y$ in the convolution, $F(x-y)(v,J(x-y)v)>0$. Smoothness of the extending $J$ gives $|J(x)-J(x-y)|\le C\epsilon$ for $|y|\le\epsilon$. Therefore

\[
 H_\epsilon(x)(v,J(x)v)\ge -C\epsilon(\rho_\epsilon*|F|)(x).
\]

Every oriented $J(x)$-plane can be evaluated using $v\wedge J(x)v$ for a unit $v$ in that plane. Its normalization divides by $\omega_*(v,J(x)v)$, bounded uniformly below on $K$. The same lower bound with a changed constant therefore applies to the normalized plane evaluation used in E13. Let $\mu(E)=T(1_E\omega_*)$ be the probability basepoint marginal. E13 gives $\mu(\bar B_s)\le C_Ks^2$ for all sufficiently small $s$, uniformly over normalized tests. This estimate also applies to singular radial measures and implies $\mu(\{0\})=0$.

Choose $\delta>0$ small enough that $\bar B_\delta\subset B_a$ and the mass estimate applies through radius $2\delta$. For $|x|\le2\epsilon$, use

\[
 (\rho_\epsilon*|F|)(x)\le C\epsilon^{-4}\int_{B_{3\epsilon}}|F|
 \le C\epsilon^{-3}\eta(3\epsilon).
\]

The integrated negative bound on $\bar B_{2\epsilon}$ is thus at most $C\eta(3\epsilon)$. On the shell $2^k\epsilon<|x|\le\min(2^{k+1}\epsilon,\delta)$ for $k\ge1$, convolution samples radii between $|x|/2$ and $2|x|$. The integrated bound is at most

\[
 C\epsilon(2^k\epsilon)^{-3}\,\eta(2^{k+2}\epsilon)\,(2^{k+1}\epsilon)^2
 \le C2^{-k}\eta(2^{k+2}\epsilon).
\]

Only nonempty shells are included, so their envelope arguments are at most $4\delta$ and the mass bound is used only through $2\delta$. For each fixed $k$ this summand tends to zero. The summable majorant $C2^{-k}\eta(4\delta)$ proves that the entire loss tends to zero. Equivalently, first bound the tail by the geometric series and then let $\epsilon$ tend to zero in the finitely many inner shells. The estimate integrates over the entire positive plane measure and requires no density with respect to ambient or radial volume.

## Strict action and relative replacement

Shrink $\delta$ if necessary so $C_K\delta^2<1/2$. Every normalized test then has basepoint mass at least $1/2$ on the compact region $\delta\le |x|\le R$. The normalized plane evaluation of $F$ has a strictly positive minimum $c_\delta$ there because $F$ tames $J$. For small enough $\epsilon$, smooth convergence and exact wall agreement give a lower bound $c_\delta/2$ for $G_\epsilon$ on the same region. The preceding inner bound is uniform over the tests and tends to zero. In particular $T(dA_b)=T(G_\epsilon)\ge c_\delta/4-o(1)>0$ for every normalized test.

The relative separation in E13 gives a smooth correction $\beta$ compactly supported in $\operatorname{int}K$ for which $d(A_b+\beta)$ strictly tames $J$ on $K$. The $G_\epsilon$ were used to evaluate the fixed action. The strictly tame representative comes from separation. Its primitive agrees with $A$ on the wall collar, so it pastes to $A$ outside $K$. This works with $K$ chosen inside any prescribed sufficiently small neighborhood. The cone antecedent is Sullivan, Part I, Theorem I.7, checked in the IHÉS manuscript. The wall version, with only compactly supported interior exact variations, is the separately proved E13 input. [Sullivan primary text](https://repo-archives.ihes.fr/FONDS_IHES/I_Prepublications/SULLIVAN/1974-1995/M_76_136/M_76_136.pdf#page=13) · [E13 separation and mass](E13_RELATIVE_ACTION_20261202.md)

## Endpoint and controls

At $|F|=O(|x|^{-3})$ the displayed cutoff residue estimate is bounded and the absolute integrated loss is $O(1)$, including at $|x|\lesssim\epsilon$. These bounds alone yield no vanishing and do not imply a residue or an obstructing test at the endpoint. The strict rate $|x|^3|F(x)|\to0$ is the scope of this replay.

Apply the same proof in a positive local chart on each control, the spin of the Poincaré homology sphere and the integral homology four-sphere with Higman's group. On either, a globally marked twice-punctured member with a smooth extending positive $J$ and the frozen subcubic germ would give a one-punctured exact tame filling with identical marking. The inherited marked recognition implication would then force standardness, contrary to the nontrivial fundamental group of either control. The failed input on both is global existence of a marked member with the controlled germ. The estimate supplies a local implication and leaves that existence premise open on the unknown simply connected type. The control step uses the project relative consequence of Gromov's equal-area splitting rel product germ in §2.4.A, pp. 336–337, and the hypotheses and pasting given in QAF §1. [Control groups and recognition input](E09_REMOVAL_20261202.md#relative-and-global-consequences) · [QAF §1](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_annular_fillings.tex) · [Gromov primary text](https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/945.pdf#page=31)
