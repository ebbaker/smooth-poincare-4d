# M2F-01-B02 · Smooth representatives of original Fourier rows

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet based on `a3373c7d93f02f1e8f0157eb3654b6a0911ea83a`. The request records GPT-6.2 Astra/ultra for the lead and GPT-6.2 Sol/ultra for the bounded helper. Actual serving model and effort are unavailable. [Frozen request](REQUEST_M2F_01_FOURIER_REPRESENTATIVE_20261130.md)

## Checked result

Let $u:\mathbb R^4\to\mathbb C$ be integrable for Euclidean volume on `PoleModel` and let $\widehat u$ be the Fourier transform with kernel $e^{-2\pi i\langle x,v\rangle}$. Suppose that for every $n:\mathbb N$ there is a real bound $B_n$ for $\|v\|^n\|\widehat u(v)\|$ at every $v$. Then every polynomial norm moment of $\widehat u$ is integrable. Its inverse Fourier transform is $C^\infty$ and agrees with the same $u$ almost everywhere. The original $L^1$ class as a tempered distribution belongs to $\mathrm{MemSobolev}(s,2)$ at every real $s$, with Bessel multiplier $(1+\|v\|^2)^{s/2}$. [Lean module](../../../../SmoothPoincare/MasterTwo/CompactHodgeFourierRepresentative.lean) · [Checked Fourier entry and Bessel realization](RETURN_M2F_01_FOURIER_ENTRY_20261130.md)

| Public declaration under `SmoothPoincare.MasterTwo` | Checked conclusion |
| --- | --- |
| `compactHodge_fourier_one_add_norm_moment` | Integrability of $(1+\|v\|)^n\|\widehat u(v)\|$ for each $n:\mathbb N$. |
| `compactHodge_fourier_polynomial_moment` | Integrability of $\|v\|^n\|\widehat u(v)\|$ for each $n:\mathbb N$. |
| `compactHodge_fourierInv_eq_ae_of_integrable` | $L^1$ inversion almost everywhere, under integrability of $u$ and $\widehat u$. |
| `compactHodge_smooth_fourier_representative` | Smoothness and almost-everywhere equality of the inverse transform, under rapid decay. |
| `compactHodge_memSobolev_of_rapid_fourier` | The original `Integrable.toL1` class belongs to the Bessel Sobolev space at every real order. |

## Proof and pinned predecessors

For $m:\mathbb N$, use the decay estimates in orders $0$ and $m$ to bound $(1+\|v\|)^m\|\widehat u(v)\|$ by $2^m\max(B_0,B_m)$. Splitting at $\|v\|=1$ justifies the factor $2^m$. Taking $m=n+5$ gives the integrable dominating weight $(1+\|v\|)^{-5}$ in dimension four for the weight $(1+\|v\|)^n$. The polynomial norm moments follow by domination, and Mathlib's derivative theorem gives smoothness for the Fourier transform of $\widehat u$. The inverse has the same smoothness by reflection in the evaluation variable. [Pinned integrable weight](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/SpecialFunctions/JapaneseBracket.lean) · [Pinned transform derivative](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Fourier/FourierTransformDeriv.lean)

For any real compactly supported smooth test, take its complexification as a Schwartz function $\varphi$. Fubini with the inverse sign moves the inverse transform from $\widehat u$ to $\varphi$. Fubini with the forward sign and Schwartz inversion then gives the integral of $\varphi u$. The inverse transform of $\widehat u$ is continuous and locally integrable, so equality against all these tests gives almost-everywhere equality using the fundamental lemma. The argument applies with only the two $L^1$ inputs. [Pinned Fourier Fubini](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Fourier/FourierTransform.lean) · [Pinned Schwartz inversion](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Distribution/SchwartzSpace/Fourier.lean) · [Pinned fundamental lemma](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Distribution/AEEqOfIntegralContDiff.lean)

For real $s$, choose a natural $n\ge s$. Then $(1+\|v\|^2)^s\le (1+\|v\|)^{2n}$. One factor of $\|\widehat u(v)\|$ is bounded by $B_0$, so the squared Bessel-weighted Fourier energy is integrable by the one-add-norm moment of order $2n$. The existing `compactHodge_memSobolev_of_fourierEnergy` turns this energy into the actual Bessel Sobolev membership of the original row. [Checked Bessel realization](../../../../SmoothPoincare/MasterTwo/CompactHodgeFourierEntry.lean)

## Pinned replay

From `formalization/`, `lake build +SmoothPoincare.MasterTwo.CompactHodgeFourierRepresentative` passed without warnings with 3,233 jobs. A separate `lake env lean` import checked the public types and ran `#print axioms` on the five declarations. Each check reported `propext`, `Classical.choice` and `Quot.sound`. The same import used the a.e. identity to infer integrability of the smooth representative and checked Sobolev membership at orders $-3/2$ and $7/3$ for the original $L^1$ class. The pins were Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. [Lake manifest](../../../../lake-manifest.json)

The hypotheses put the rapid bounds on the actual transform of each supplied row. The interior problem still needs the corresponding frequency estimates for rows obtained from the original physical equation.
