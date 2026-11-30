# M2F-01 · Negative Sobolev multiplier · Checked return

30 November 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra and bounded E routing GPT-6.2 Sol/ultra. Actual serving configuration unavailable. Input checkout `a3373c7d93f02f1e8f0157eb3654b6a0911ea83a`. [Frozen request, blob `ed198b203ccc822c85d4256d2abd82dfed4b296a`](REQUEST_M2F_01_NEGATIVE_MULTIPLIER_20261130.md) · [Compiled module, blob `422076f629f45e4a00c86a4e01c7d58a6eb66924`](../../../../SmoothPoincare/MasterTwo/CompactHodgeNegativeMultiplier.lean)

## The multiplier estimate

Use the actual complex tempered distributions on `PoleModel`, with
Lebesgue volume and the pinned library Fourier convention. Write
$W_s(\xi)=(1+|\xi|^2)^{s/2}$. For each real $s\geq 0$, Schwartz
coefficient $a$, tempered distribution $u$ and $L^2$ representative $v$
of $W_{-s}\widehat u$, the distribution $W_{-s}\widehat{a u}$ has an
$L^2$ representative $w$ satisfying
```math
\|w\|_2\leq C_s(a)\|v\|_2,\qquad
C_s(a)=2^{s/2}\int W_s(\eta)|\widehat a(\eta)|\,d\eta .
```
Multiplication is the actual transpose of multiplication by $a$ on
Schwartz tests. The coefficient seminorm is finite by Schwartz decay.
Every smooth compactly supported complex coefficient is Schwartz.
`compactHodgeNegativeMultiplier_memSobolev` applies the quantitative
theorem through the checked Fourier membership characterization of
`TemperedDistribution.MemSobolev`. This covers orders −3, −2 and −1
with the same physical product and allows any tempered input in the
specified Sobolev space.

The proof bounds $W_{-s}(\xi)$ by
$2^{s/2}W_s(\eta)W_{-s}(\xi-\eta)$. It uses the Schwartz Fourier
product identity and estimates the squared output norm by integrating
against the output modulus. Fubini and Cauchy–Schwarz for each
translation bound this integral by the product of the weighted
coefficient $L^1$ norm and the two $L^2$ norms. An $L^2$ completion of
the conjugated operator extends this estimate from Schwartz input to
arbitrary $L^2$ input. The extended operator agrees with the original
tempered distribution operator, since both maps into the tempered
space are continuous and coincide on the dense Schwartz range.
[Pinned Fourier convolution source](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Fourier/Convolution.lean) · [Pinned Sobolev source](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Distribution/Sobolev.lean)

## Scaling and scope

`compactHodgeNegativeMultiplierConstant_dilate` proves that a physical
coefficient $b(x)=c\,a(x/r)$, $0<r\leq1$, has
$C_s(b)\leq |c|r^{-s}C_s(a)$. The Fourier transform contributes
$r^4$ and the frequency substitution cancels it. The remaining bound
is the inhomogeneous frequency weight. For a cutoff frozen difference
$b_r(x)=\chi(x/r)(A(x)-A(0))$, the profile
$a_r(y)=\chi(y)(A(ry)-A(0))/r$ and $c=r$ give the bound
$r^{1-s}C_s(a_r)$ in the fixed physical coordinates. Thus this fixed-coordinate
bound alone gives no general small absorption factor at orders −1,
−2 and −3. A useful next estimate is uniform weighted Fourier control
of $a_r$ on the unit ball, together with the corresponding rescaled
equation or a lower-order commutator decomposition. Neither that
uniform profile estimate nor the variable-coefficient Hodge gain is
proved by this packet.

## Pinned package and public type checks

`lake build +SmoothPoincare.MasterTwo.CompactHodgeNegativeMultiplier`
passed with 3234 jobs using Lean `4.35.0-rc3` at
`470d5ce1400764999581fd26d5d72b00d990b0f4`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.

The temporary direct-import audit ran `#check` and `#print axioms` on
all four declarations. The coefficient constant has type
`ℝ → SchwartzMap PoleModel ℂ → ℝ`. The quantitative theorem takes
an actual weighted Fourier `Lp ℂ 2 volume` witness and returns a
witness in the same space and the norm inequality. The membership
specialization requires `0 ≤ s`, `ContDiff ℝ ∞ a` and
`HasCompactSupport a`, and preserves `MemSobolev (-s) 2`.
The dilation theorem takes `0 < r`, `r ≤ 1` and the exact pointwise
profile relation. Each declaration uses only `propext`,
`Classical.choice` and `Quot.sound`.
